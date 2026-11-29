// Refresh build/, the staging folder for the standalone public repository.
// Run from this folder: node make_build.mjs
// It copies the paper, verifiers, certificate and Lean project into build/.
// build/README.md, build/.gitignore and build/.github/ are maintained by hand
// there and are left untouched.
import { cpSync, mkdirSync, rmSync } from 'fs';

const here = new URL('.', import.meta.url);
const out = new URL('build/', here);

const files = [
  '332640-proof.tree.gz',
  'verify_minimum.py',
  'verify_divisors.py',
  'paper/paper.pdf',
  'paper/paper.tex',
  'paper/erdos-paper.sty',
  'lean/lakefile.toml',
  'lean/lean-toolchain',
  'lean/.gitignore',
  'lean/gen_certificate.mjs',
  'lean/CheckAxioms.lean',
  'lean/Erdos45.lean',
];
const leanModules = ['Basic', 'Sums', 'Lower', 'LowerCheck', 'Certificate', 'Upper',
  'UpperCheck', 'Main'];

for (const dir of ['paper', 'lean']) rmSync(new URL(dir, out), { recursive: true, force: true });
mkdirSync(new URL('lean/Erdos45/', out), { recursive: true });
mkdirSync(new URL('paper/', out), { recursive: true });
for (const f of files) cpSync(new URL(f, here), new URL(f, out));
for (const m of leanModules) {
  cpSync(new URL(`lean/Erdos45/${m}.lean`, here), new URL(`lean/Erdos45/${m}.lean`, out));
}
console.log(`Copied ${files.length + leanModules.length} files into build/.`);
