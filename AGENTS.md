# Repository layout

- This repository holds the research on Erdős Problem #677 (equal least common multiples). It has the same layout as a published paper repository: `README.md`, `LICENSE`, `CITATION.cff` and `.gitignore` at the root, and everything else under `src/`.
- `src/paper` holds the paper. Build it with Tectonic from that folder and commit the PDF together with the source.
- `src/verification` holds the paper's verifiers, one folder per claim. The shared search modules and PARI/GP helpers sit directly in `src/verification`. `src/verification/supplementary` holds certificates cited in the research notes but not in the paper.
- `src/lean` holds the Lean reductions for Left to Solve.
- `src/research` holds the research notes (`RESEARCH.md`), the queue (`RESEARCH-QUEUE.md`, `research-queue.cjs`, `research-queue-data.js`), the dashboard (`research-progress.html`) and agent handoffs in `handoffs/`.
- Scratch files live in the untracked `tmp/` folder at the root, for example `tmp/erdos-677-queue`.

Run verifiers from `src/verification` with Python 3.9 or later. GP scripts read the shared helpers by name from there. Scripts in subfolders put `src/verification` on the module path. When you add a verifier, put it in the folder for its claim, or in `supplementary` if the paper does not use it. Link it from `RESEARCH.md` with a path relative to `src/research`, and keep sibling imports and certificate paths working.

Run the queue tool from the root as `node src/research/research-queue.cjs`. Queue reference paths are relative to `src/research`.

Keep the git history intact. Never rewrite or force-push it: the commit dates are the record of when each result was found.

This repository was the combined Erdos repository (T-Julsgaard/Erdos), so its earliest commits concern Erdős #45. The divisor-sum minimum (related to Erdős #45) now lives in its own repository, and the paper template in its own `paper-template` repository.

## Erdős Problem 677 research

On the first request to work on #677, use the role the user specified. If the role is unclear, ask once whether to generate research directions, execute queued research, or do both. Wait for the answer before proposing or claiming work.

Before choosing an approach, running a search, or developing a proof for Erdős Problem 677, read the [prior-work survey](src/research/RESEARCH.md#prior-work-and-open-cases). Compare the proposed work with the documented results and search ranges, and check the cited public sources for updates relevant to that approach.

Use the [research queue](src/research/RESEARCH-QUEUE.md) to coordinate parallel #677 work. Generation agents check for overlap before proposing directions. Research agents claim one direction before starting, then record the result, evidence, and any remaining work in the queue.

If nothing is ready to claim, a research-only agent reports that to the user and waits for direction. In combined mode, use ready work first. When nothing is ready, check for overlap, propose one distinct and testable direction, claim it, and continue within the requested scope. If no such direction is available, report what is blocking progress.
