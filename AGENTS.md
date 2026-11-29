# Repository layout

- Each problem lives under `problems/<number>-<short-name>/` with a `README.md` for the result and commands, a `RESEARCH.md` for proofs and notes, and any scripts and certificates.
- `problems/677-equal-lcm/` is the active equal-LCM project. `problems/45-divisor-sum/` contains the completed divisor-sum minimum.
- The root `README.md` indexes the projects. `CANDIDATES.md` tracks their status.

Run scripts from the relevant problem folder with Python 3.9 or later. Keep sibling imports and certificate paths working when moving files.

## Erdős Problem 677 research

On the first request to work on #677, use the role the user specified. If the role is unclear, ask once whether to generate research directions, execute queued research, or do both. Wait for the answer before proposing or claiming work.

Before choosing an approach, running a search, or developing a proof for Erdős Problem 677, read the [prior-work survey](problems/677-equal-lcm/RESEARCH.md#prior-work-and-open-cases). Compare the proposed work with the documented results and search ranges, and check the cited public sources for updates relevant to that approach.

Use the [research queue](problems/677-equal-lcm/RESEARCH-QUEUE.md) to coordinate parallel #677 work. Generation agents check for overlap before proposing directions. Research agents claim one direction before starting, then record the result, evidence, and any remaining work in the queue.

If nothing is ready to claim, a research-only agent reports that to the user and waits for direction. In combined mode, use ready work first. When nothing is ready, check for overlap, propose one distinct and testable direction, claim it, and continue within the requested scope. If no such direction is available, report what is blocking progress.
