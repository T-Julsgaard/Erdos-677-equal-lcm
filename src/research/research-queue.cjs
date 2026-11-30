const fs = require('node:fs');
const path = require('node:path');
const os = require('node:os');
const { createHash } = require('node:crypto');
const { execFileSync } = require('node:child_process');
const { parseArgs } = require('node:util');
const { setTimeout: delay } = require('node:timers/promises');

const prefix = 'globalThis.erdos677Queue = ';
const priorities = ['high', 'normal', 'later'];
const states = ['ready', 'active', 'blocked', 'closed'];
const outcomes = ['progress', 'excluded', 'proved', 'dead-end', 'blocked', 'released'];
const idPattern = /^[a-z0-9][a-z0-9-]{0,47}$/;
const usage = [
  'node research-queue.cjs <command>',
  '',
  'next                             Show the first ready direction.',
  'list [--state STATE|all]          List directions. Defaults to open work.',
  'search WORDS [--limit N]          Find matching scopes and earlier attempts.',
  'show ID                          Read a direction and its attempt history.',
  'propose ID --title TEXT --scope TEXT --next TEXT --check TEXT --ref LINK',
  '           [--priority high|normal|later]',
  'claim AGENT [ID]                  Claim a particular direction or the first ready one.',
  'finish AGENT ID --outcome OUTCOME --result TEXT --ref LINK [--next TEXT] [--check TEXT]',
  '           OUTCOME is progress, excluded, proved, dead-end, or blocked.',
  'record-public ID --by NAME --outcome OUTCOME --result TEXT --ref URL [--close]',
  'release AGENT ID --result TEXT    Record the interruption and return the direction to ready.',
  'resume ID --next TEXT [--check TEXT]',
  'priority ID --priority high|normal|later',
  'check                            Validate the queue file.',
  '',
  'Repeat --ref for more links. --file PATH selects a shared queue explicitly.',
].join('\n');

const commands = {
  next: { args: 0 },
  list: { args: 0, options: ['state'] },
  search: { args: 1, options: ['limit'] },
  show: { args: 1 },
  propose: { args: 1, options: ['title', 'scope', 'next', 'check', 'ref', 'priority'] },
  claim: { args: [1, 2] },
  finish: { args: 2, options: ['outcome', 'result', 'ref', 'next', 'check'] },
  'record-public': { args: 1, options: ['by', 'outcome', 'result', 'ref', 'close'] },
  release: { args: 2, options: ['result'] },
  resume: { args: 1, options: ['next', 'check'] },
  priority: { args: 1, options: ['priority'] },
  check: { args: 0 },
};

function requireCondition(condition, message) {
  if (!condition) throw new Error(message);
}

function shortText(value, label, maximum = 320) {
  requireCondition(typeof value === 'string' && value.trim() && !/[\r\n]/.test(value)
    && value.length <= maximum, label + ' must be one line (up to ' + maximum + ' characters).');
  return value.trim();
}

function refs(links, required = true) {
  requireCondition(Array.isArray(links) && (!required || links.length > 0),
    'Supply at least one --ref link to evidence or the starting point.');
  for (const link of links) {
    shortText(link, 'Reference', 500);
    requireCondition(/^https:\/\/[^\s]+$/i.test(link) || /^(?:[a-z0-9_.-]+\/)*[a-z0-9_.-]+(?:#[a-z0-9_.-]+)?$/i.test(link),
      'Reference must be an HTTPS URL or a repo-relative file path: ' + link);
  }
  return links;
}

function queueFile(explicit) {
  if (explicit) return fs.realpathSync(explicit);
  const root = path.resolve(__dirname, '..', '..');
  const gitEntry = path.join(root, '.git');
  if (fs.existsSync(gitEntry) && fs.statSync(gitEntry).isFile()) {
    const worktrees = execFileSync('git', ['-C', root, 'worktree', 'list', '--porcelain', '-z'],
      { encoding: 'utf8' });
    const first = worktrees.split('\0')[0];
    requireCondition(first.startsWith('worktree '), 'Cannot locate the shared checkout. Use --file PATH.');
    const relativeFolder = path.relative(root, __dirname);
    return fs.realpathSync(path.join(first.slice('worktree '.length), relativeFolder, 'research-queue-data.js'));
  }
  return fs.realpathSync(path.join(__dirname, 'research-queue-data.js'));
}

function validate(queue) {
  requireCondition(typeof queue.updated === 'string' && !Number.isNaN(Date.parse(queue.updated)), 'Invalid update date.');
  requireCondition(Array.isArray(queue.directions), 'Missing directions.');
  const ids = new Set();
  const scopes = new Set();
  const activeAgents = new Set();
  for (const direction of queue.directions) {
    const { id, title, scope, state, priority, next, check, claim, attempts } = direction;
    requireCondition(typeof id === 'string' && idPattern.test(id) && !ids.has(id), 'Invalid or duplicate direction ID: ' + id);
    ids.add(id);
    shortText(title, 'Title', 110);
    shortText(scope, 'Scope');
    const normalized = scope.trim().toLowerCase();
    requireCondition(!scopes.has(normalized), 'Duplicate scope: ' + scope);
    scopes.add(normalized);
    requireCondition(states.includes(state) && priorities.includes(priority), 'Invalid state or priority for ' + id);
    shortText(next, 'Next action');
    shortText(check, 'Acceptance check');
    refs(direction.refs);
    requireCondition(Array.isArray(attempts), 'Missing attempts for ' + id);
    requireCondition(state === 'active' ? claim && typeof claim.agent === 'string' && idPattern.test(claim.agent)
      && !Number.isNaN(Date.parse(claim.at))
      : claim === null, 'Invalid claim for ' + id);
    if (claim) {
      requireCondition(!activeAgents.has(claim.agent), 'Multiple claims for ' + claim.agent);
      activeAgents.add(claim.agent);
    }
    for (const attempt of attempts) {
      requireCondition(!Number.isNaN(Date.parse(attempt.at)), 'Invalid attempt date for ' + id);
      requireCondition(['internal', 'external'].includes(attempt.origin), 'Invalid attempt origin for ' + id);
      requireCondition(outcomes.includes(attempt.outcome), 'Invalid attempt outcome for ' + id);
      shortText(attempt.by, 'Attempt author', 100);
      shortText(attempt.result, 'Result', 480);
      refs(attempt.refs, attempt.outcome !== 'released');
    }
  }
}

function readQueue(filename) {
  const source = fs.readFileSync(filename, 'utf8').trim();
  requireCondition(source.startsWith(prefix) && source.endsWith(';'), 'Unexpected queue data format.');
  const queue = JSON.parse(source.slice(prefix.length, -1));
  validate(queue);
  return queue;
}

async function changeQueue(filename, operation) {
  const identity = process.platform === 'win32' ? filename.toLowerCase() : filename;
  const hash = createHash('sha256').update(identity).digest('hex').slice(0, 20);
  const lock = path.join(os.tmpdir(), 'erdos677-queue-' + hash + '.lock');
  const deadline = Date.now() + 4000;
  for (;;) {
    try {
      fs.writeFileSync(lock, String(process.pid), { flag: 'wx' });
      break;
    } catch (error) {
      if (error.code !== 'EEXIST') throw error;
      requireCondition(Date.now() < deadline, 'Queue busy. Retry. If the writer has exited, remove ' + lock + '.');
      await delay(50);
    }
  }

  const temporary = filename + '.' + process.pid + '.tmp';
  try {
    const queue = readQueue(filename);
    const message = operation(queue);
    queue.updated = new Date().toISOString();
    validate(queue);
    fs.writeFileSync(temporary, prefix + JSON.stringify(queue, null, 2) + ';\n', 'utf8');
    fs.renameSync(temporary, filename);
    return message;
  } finally {
    try {
      fs.rmSync(temporary, { force: true });
    } finally {
      fs.unlinkSync(lock);
    }
  }
}

function ordered(queue) {
  return [...queue.directions].sort((a, b) => priorities.indexOf(a.priority) - priorities.indexOf(b.priority));
}

function find(queue, id) {
  const direction = queue.directions.find(item => item.id === id);
  requireCondition(direction, 'Unknown direction: ' + id);
  return direction;
}

function oneLine(direction) {
  const { id, state, priority, title, claim } = direction;
  return [id, state + (claim ? ' (' + claim.agent + ')' : ''), priority, title].join(' | ');
}

function printDirection(direction, fullHistory = false) {
  const { scope, next, check, refs: links, attempts } = direction;
  const log = fullHistory ? attempts : attempts.slice(-1);
  return [
    oneLine(direction),
    'Scope · ' + scope,
    'Next · ' + next,
    'Check · ' + check,
    'References · ' + links.join(' · '),
    ...log.map(attempt => [
      attempt.at.slice(0, 10) + ' ' + attempt.by + ' [' + attempt.outcome + '] ' + attempt.result,
      ...attempt.refs.map(link => '  ' + link),
    ].join('\n')),
  ].join('\n');
}

function update(queue, command, args, options) {
  if (command === 'propose') {
    const [id] = args;
    requireCondition(idPattern.test(id), 'Use a lowercase, hyphenated ID up to 48 characters.');
    requireCondition(!queue.directions.some(direction => direction.id === id), 'Direction already exists: ' + id);
    const direction = {
      id, state: 'ready', priority: options.priority ?? 'normal', claim: null,
      title: shortText(options.title, 'Title', 110), scope: shortText(options.scope, 'Scope'),
      next: shortText(options.next, 'Next action'), check: shortText(options.check, 'Acceptance check'),
      refs: refs(options.ref), attempts: [],
    };
    queue.directions.push(direction);
    return 'Proposed ' + oneLine(direction);
  }
  if (command === 'claim') {
    const [agent, id] = args;
    requireCondition(idPattern.test(agent), 'Use a lowercase, distinct agent ID up to 48 characters.');
    requireCondition(!queue.directions.some(direction => direction.claim?.agent === agent),
      'Agent already holds a direction: ' + agent);
    const direction = id ? find(queue, id) : ordered(queue).find(item => item.state === 'ready');
    requireCondition(direction, 'No ready directions.');
    requireCondition(direction.state === 'ready', 'Direction is ' + direction.state + ': ' + direction.id);
    direction.claim = { agent, at: new Date().toISOString() };
    direction.state = 'active';
    return printDirection(direction);
  }
  if (command === 'priority' || command === 'resume') {
    const direction = find(queue, args[0]);
    if (command === 'priority') {
      requireCondition(direction.state !== 'closed', 'Closed directions do not enter the queue.');
      direction.priority = options.priority;
    } else {
      requireCondition(direction.state === 'blocked', 'Only blocked directions can be resumed.');
      direction.next = shortText(options.next, 'Unblocking action');
      if (options.check) direction.check = shortText(options.check, 'Acceptance check');
      direction.state = 'ready';
    }
    return oneLine(direction);
  }
  if (command === 'record-public') {
    const direction = find(queue, args[0]);
    const { outcome, close } = options;
    requireCondition(['progress', 'excluded', 'proved', 'dead-end'].includes(outcome), 'Invalid public outcome.');
    const links = refs(options.ref);
    requireCondition(links.some(link => link.startsWith('https://')), 'Supply a public source URL.');
    const by = shortText(options.by, 'Source author', 100);
    const result = shortText(options.result, 'Result', 480);
    requireCondition(!direction.attempts.some(attempt => attempt.origin === 'external'
      && attempt.by === by && attempt.result === result), 'This public finding already exists.');
    if (close) {
      requireCondition(outcome !== 'progress' && direction.state !== 'active',
        'Closing needs a conclusive result and an unclaimed direction.');
      direction.state = 'closed';
    }
    direction.attempts.push({ at: new Date().toISOString(), by, origin: 'external', outcome, result, refs: links });
    return 'Recorded public finding · ' + oneLine(direction);
  }

  const [agent, id] = args;
  const direction = find(queue, id);
  requireCondition(direction.claim?.agent === agent, 'Direction is not claimed by ' + agent + ': ' + id);
  const outcome = command === 'release' ? 'released' : options.outcome;
  requireCondition(outcomes.includes(outcome) && (command === 'release' || outcome !== 'released'), 'Invalid outcome.');
  const result = shortText(options.result, 'Result', 480);
  const links = command === 'release' ? [] : refs(options.ref);
  if (outcome === 'progress' || options.next) direction.next = shortText(options.next, 'Next action');
  if (options.check) direction.check = shortText(options.check, 'Acceptance check');
  direction.attempts.push({ at: new Date().toISOString(), by: agent, origin: 'internal', outcome, result, refs: links });
  direction.claim = null;
  direction.state = { progress: 'ready', released: 'ready', blocked: 'blocked' }[outcome] ?? 'closed';
  return 'Recorded ' + outcome + ' · ' + oneLine(direction);
}

async function main() {
  const [command = 'help', ...raw] = process.argv.slice(2);
  if (['help', '--help', '-h'].includes(command)) return console.log(usage);
  requireCondition(Object.hasOwn(commands, command), 'Unknown command: ' + command + '. See help.');
  const { args, options: allowed = [] } = commands[command];
  const options = Object.fromEntries(['file', ...allowed].map(key => [
    key, { type: key === 'close' ? 'boolean' : 'string', multiple: key === 'ref' },
  ]));
  const { values, positionals } = parseArgs({ args: raw, options, allowPositionals: true });
  const [minimum, maximum] = Array.isArray(args) ? args : [args, args];
  requireCondition(positionals.length >= minimum && positionals.length <= maximum, 'Wrong arguments. See help.');
  const filename = queueFile(values.file);
  if (!['check', 'next', 'list', 'show', 'search'].includes(command)) {
    return console.log(await changeQueue(filename, current => update(current, command, positionals, values)));
  }
  const queue = readQueue(filename);

  switch (command) {
    case 'check':
      return console.log('Valid queue: ' + queue.directions.length + ' directions.');
    case 'next': {
      const direction = ordered(queue).find(item => item.state === 'ready');
      return console.log(direction ? printDirection(direction) : 'No ready directions.');
    }
    case 'list': {
      requireCondition(!values.state || ['all', ...states].includes(values.state), 'Unknown state.');
      const matches = ordered(queue).filter(item => values.state === 'all'
        || (values.state ? item.state === values.state : item.state !== 'closed'));
      return console.log(matches.map(oneLine).join('\n') || 'No matching directions.');
    }
    case 'show':
      return console.log(printDirection(find(queue, positionals[0]), true));
    case 'search': {
      const terms = shortText(positionals[0], 'Search query').toLowerCase().split(/\s+/);
      const limit = Number(values.limit ?? 12);
      requireCondition(Number.isInteger(limit) && limit > 0 && limit <= 100, 'Limit must be 1–100.');
      const matches = ordered(queue).filter(item => terms.every(term => JSON.stringify(item).toLowerCase().includes(term)));
      return console.log(matches.slice(0, limit).map(oneLine).join('\n') || 'No matching directions.');
    }
  }
}

main().catch(error => {
  console.error(error.message);
  process.exitCode = 1;
});
