# Paper template

A LaTeX template for mathematics papers: the editable [manuscript starter](paper.tex) and its sibling [style file](erdos-paper.sty). The starter has bracketed prompts for every part of the paper.

## Writing a paper

1. Copy both files together into the manuscript directory and edit the copy of `paper.tex`. Set the title and the byline with the authors' full names. Separate several authors with `\and`, and put funding or acknowledgements in `\thanks`, which prints as a first-page footnote.
   - Give each author one `\authorinfo{Name}{ORCID iD}` line. The closing author block after the references lists each name with a link to the ORCID record. Leave the second argument empty for an author without an ORCID iD. The starter already has Thomas Julsgaard's ORCID iD, 0009-0002-2074-6320.
   - `\paperlicense{...}` prints the copyright and licence statement as an unmarked first-page footnote. The default is CC BY 4.0 for papers. Set the year and add any co-authors to the copyright holders.
2. Take the mathematical claims from the project's own research notes. State the exact hypotheses and proved ranges, say which cases remain open, and check authorship and citations before circulating the paper.
3. Put the main theorem near the start of the introduction. Follow it with unnumbered headings for earlier work and proof strategy where useful. Name later sections for their mathematical content and use sentence case. Use numbered subsections where the argument needs them.
4. Use the provided theorem and proof environments, `\label`, `\ref`, `\eqref` and `\cite`. If the proof relies on computations, add a verification appendix with the exact commands, bounds, certificates and expected outcomes for the claims used.
5. Replace all bracketed prompts and remove unused sections. Build the PDF and check the first-page title and byline, equation and theorem numbering, links and references.

## Optional first-page line and running heads

Pages carry only a centered page number by default. Two optional preamble commands add more:

- `\papercontext{...}` prints a short centered line above the title on the first page, such as a problem number or series name.
- `\runningtitle{...}` turns on running heads. With the class option `twoside`, even pages show the authors' full names and odd pages show this short title. Use `\runningauthor{...}` only to shorten an author list that would not fit on one line. Keep both heads to one line.

## Style decisions

- **Title block.** A bold centered title and a centered “By” line with small-caps author names, after Ernest S. Croot III’s *On a coloring conjecture about unit fractions*.
- **Body.** A single text column on US Letter with roughly one-inch margins, left-aligned bold numbered headings, and a smaller bold style for subsections and unnumbered headings. An inset abstract, section-based theorem and equation numbers, right-aligned equation tags, numeric citations, and centered page numbers at the foot, after OpenAI’s *A Capacity Criterion for Four-State Potts Reconstruction on Trees*. Use that paper to resolve other style choices.

## Build

From the directory containing both files, run either command with a standard LaTeX distribution.

~~~sh
latexmk -pdf -interaction=nonstopmode -halt-on-error paper.tex
~~~

~~~sh
tectonic paper.tex
~~~
