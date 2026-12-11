# Kai Stewart

[View resume](https://kseuro.github.io/resume/)

## Summary

Machine Learning Research Scientist with 6+ years in computational biology and ML for drug discovery, turning ambiguous problems into tractable systems. Most recently built an omics ML research function from the ground up. Seeks research-first roles that balance engineering and research.

## Build

The resume is written in LaTeX and compiled with XeLaTeX. You need Docker; no local TeX install is required.

```bash
make pull    # download or update the texlive/texlive:latest-full image (about 4 GB, first time only)
make pdf     # compile resume.tex to resume.pdf in that image
make clean   # remove LaTeX build files (keeps resume.pdf)
```

Commit the new `resume.pdf` and push to `main`. GitHub Pages serves it through `index.html`.

## Layout

| Path | Contents |
|---|---|
| `resume.tex` | Document settings, header, and section order |
| `resume/*.tex` | One file for each section |
| `awesome-cv.cls` | Document class, with layout fixes for current TeX Live |
| `fonts/` | Roboto and FontAwesome fonts |
| `Makefile` | Docker targets to pull the image and compile the PDF |
| `index.html` | GitHub Pages page that embeds `resume.pdf` |

## Credit

Based on the [Awesome CV](https://github.com/posquit0/Awesome-CV) template by Claud D. Park, licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).
