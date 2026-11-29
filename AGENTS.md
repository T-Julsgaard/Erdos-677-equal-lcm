# Repository layout

- This repository holds the research on Erdős Problem #677 (equal least common multiples). `README.md` has the results and commands, `RESEARCH.md` the proofs and notes, and the scripts and certificates sit beside them at the root.
- `RESEARCH-QUEUE.md`, `research-queue.cjs` and `research-queue-data.js` coordinate parallel work. `research-progress.html` is the local progress dashboard.
- Scratch files live in the untracked `tmp/` folder, for example `tmp/erdos-677-queue`.

Run scripts from the repository root with Python 3.9 or later. Keep sibling imports and certificate paths working when moving files.

This repository was the combined Erdos repository (T-Julsgaard/Erdos). The completed divisor-sum minimum (related to Erdős #45) now lives in its own repository, and the paper template in its own `paper-template` repository.

## Erdős Problem 677 research

On the first request to work on #677, use the role the user specified. If the role is unclear, ask once whether to generate research directions, execute queued research, or do both. Wait for the answer before proposing or claiming work.

Before choosing an approach, running a search, or developing a proof for Erdős Problem 677, read the [prior-work survey](RESEARCH.md#prior-work-and-open-cases). Compare the proposed work with the documented results and search ranges, and check the cited public sources for updates relevant to that approach.

Use the [research queue](RESEARCH-QUEUE.md) to coordinate parallel #677 work. Generation agents check for overlap before proposing directions. Research agents claim one direction before starting, then record the result, evidence, and any remaining work in the queue.

If nothing is ready to claim, a research-only agent reports that to the user and waits for direction. In combined mode, use ready work first. When nothing is ready, check for overlap, propose one distinct and testable direction, claim it, and continue within the requested scope. If no such direction is available, report what is blocking progress.
