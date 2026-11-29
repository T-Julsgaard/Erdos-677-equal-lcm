# Erdős paper template

Give the next agent this folder. It contains the editable [manuscript starter](paper.tex) and its sibling [LaTeX style](erdos-paper.sty). The starter uses Erdős Problem #677 as its example and includes bracketed fields for the paper's content and authorship.

## Instructions for the writing agent

1. Copy both LaTeX files together into the manuscript directory and edit the copy of `paper.tex`. Set the title, byline with full author names, first-page context line, and short running title in the preamble. The author running head repeats the full byline automatically. Set `\runningauthor` only when the author list would not fit on one line. Separate several authors with `\and`, and put affiliations or funding in `\thanks`, which prints as a first-page footnote.
2. Use the relevant problem folder's research notes and overview for the mathematical claims. For #677, see the [research notes](../problems/677-equal-lcm/RESEARCH.md) and [problem overview](../problems/677-equal-lcm/README.md). State the exact hypotheses and proved ranges, distinguish open cases, and verify authorship and citations before circulation.
3. Put the main theorem near the start of the introduction. Follow it with unnumbered headings for earlier work and proof strategy where useful. Name later sections for their mathematical content and use sentence case. Use numbered subsections where the argument needs them.
4. Use the provided theorem and proof environments, `\label`, `\ref`, `\eqref`, and `\cite`. Add a verification appendix if the proof relies on computations. Record the exact commands, bounds, certificates, and expected outcomes for the claims used.
5. Replace all bracketed prompts and remove unused sections. Build the PDF and check the first-page title and byline, running heads, equation and theorem numbering, links, and references.

## Style decisions

- **Header from Croot.** Use a short centered context line, a bold centered title, and a centered “By” line with small-caps author names. Later pages alternate a small-caps head with the authors' full names on even pages and a short-title head on odd pages. The opening line identifies the Erdős problem.
- **Section headings and body from OpenAI.** Use a single text column on US Letter with roughly one-inch margins, left-aligned bold numbered headings, and a smaller bold style for subsections and unnumbered headings. Use an inset abstract, section-based theorem and equation numbers, right-aligned equation tags, numeric citations, and centered page numbers at the foot.
- The layout references are Ernest S. Croot III’s *On a coloring conjecture about unit fractions* and OpenAI’s *A Capacity Criterion for Four-State Potts Reconstruction on Trees*. Use the OpenAI paper to resolve other style choices.

## Build

From the directory containing both files, run either command with a standard LaTeX distribution.

~~~sh
latexmk -pdf -interaction=nonstopmode -halt-on-error paper.tex
~~~

~~~sh
tectonic paper.tex
~~~
