# Erdős 677 research queue

Run the queue commands from the repository root with Node.js 20 or later, as `node src/research/research-queue.cjs`. Reference paths in the queue are relative to `src/research`. Open [research-progress.html](research-progress.html) directly and refresh it after an agent reports an update. The dashboard reads the same local queue file as the CLI.

## Roles

Use the role named in the launch prompt. If it leaves the role unclear, ask the user once which role to use and wait for their answer before proposing or claiming work.

**Generation agent prompt**

> Generate research directions for Erdős Problem 677. Read the prior-work survey and search the shared queue. For each candidate, check the closest public result and the repo's existing proof or search range. Queue only a distinct, testable direction. Give its exact scope, first action, acceptance check, and the most relevant source. Record public findings against the matching scope and leave execution to research agents.

**Research agent prompt**

> Work on Erdős Problem 677 using the shared queue. Read the prior-work survey, claim one direction with a unique agent ID, and read the cited material for that direction. Work through its acceptance check. Put the proof, run details, or certificate in the research files. Record one concise result with evidence and an exact next action if the scope remains open. Include the failed condition or tested range so another session can resume without repeating it.

**Combined agent prompt**

> Generate directions and execute queued research for Erdős Problem 677. Read the prior-work survey and use ready work first. If nothing is ready, check the queue history and the closest public results, propose one distinct, testable direction, then claim it and carry out the acceptance check. Record the result and evidence in the shared queue.

If claiming returns `No ready directions.`, a research-only agent tells the user and waits for direction. Mention any active or blocked work shown by `list` if relevant. A combined agent can generate and claim a new direction without asking again, within the scope of the request. Report the blocker if there is no distinct, testable direction to add.

The [survey](RESEARCH.md#prior-work-and-open-cases) holds the baseline. The queue tracks narrowly scoped attempts, including partial results and failed approaches. Read the linked section or certificate for your item before loading the full proof notes or rerunning a large search.

## Commands

```powershell
node src/research/research-queue.cjs next
node src/research/research-queue.cjs list
node src/research/research-queue.cjs search "ratio 12"
node src/research/research-queue.cjs show k5-r12
node src/research/research-queue.cjs claim researcher-1
```

`next` previews a direction. `claim AGENT` assigns the first ready direction in priority order and prints its scope, acceptance check, and latest attempt. Use `claim AGENT ID` to choose a specific ready direction. Ties follow proposal order.

```powershell
node src/research/research-queue.cjs propose ID --title "Short title" --scope "Case and method" --next "First action" --check "What would count as progress" --ref "RESEARCH.md#section" --priority normal
node src/research/research-queue.cjs finish researcher-1 ID --outcome progress --result "Exact result and tested range" --ref "RESEARCH.md#section" --next "Concrete remaining step"
node src/research/research-queue.cjs record-public ID --by "Author or project" --outcome progress --result "Exact scope and result" --ref "https://example.org/result"
```

- `progress` returns a direction to Ready with the next action. `proved` and `excluded` close the recorded scope. `dead-end` closes the attempted route with the obstruction and evidence. `blocked` records an unmet dependency. Use `resume ID --next "What changed and what to do"` when it can proceed.
- For an interrupted run with no mathematical result, use `release AGENT ID --result "Checkpoint or interruption"`. The history keeps the release, and the attempt count omits it. If a session ended unexpectedly, release its claim using the recorded handle once you verify the session has ended.
- Cite a section, verifier, or public result with `--ref`. Repeat the flag for additional evidence. Local references are relative to the problem folder. A finite search record needs its bounds, any unrestricted variables, and its exact outcome. Use `record-public ... --close` only when the public evidence covers the full scope of an unclaimed direction.
- Linked Git worktrees use the primary checkout's queue by default. Independent clones or sessions on the same machine can share that file by passing `--file PATH` to every command. Use the primary checkout's dashboard to see live coordination state. Queue writes are serialized on that machine. Commit the mathematical work by path and keep shared queue changes out of unrelated worktree commits.

Keep execution details under the relevant [research notes](RESEARCH.md) heading and record only the short result and link in the queue. The dashboard counts recorded attempts and findings from this repo and surveyed public sources. Its totals reflect the records curated so far.
