# Kai Stewart

[View resume](https://kseuro.github.io/resume/)

## Summary

Machine Learning Research Scientist with 6+ years in computational biology and ML for drug discovery, turning ambiguous problems into tractable systems. Most recently built an omics ML research function from the ground up. Seeks research-first roles that balance engineering and research.

## Build

The resume is written in LaTeX and compiled with XeLaTeX. You need Docker; no local TeX install is required.

```bash
make pull    # download the pinned TeX Live image (about 4 GB, first time only)
make pdf     # compile resume.tex to resume.pdf in that image, then update the version in index.html
make clean   # remove LaTeX build files (keeps resume.pdf)
```

`make pdf` sets the PDF link in `index.html` to `resume.pdf?v=<hash>`, where the hash comes from the PDF's contents. Each new PDF gets a new URL, so browsers do not show a cached copy. Commit both `resume.pdf` and `index.html`, then push to `main`. GitHub Pages serves the PDF through `index.html`.

### TeX Live version

The `Makefile` pins the TeX Live image by digest (TeX Live 2026). A newer TeX Live can move text, and the page is full to the bottom, so a small change can push text to a second page. To update on purpose:

1. Run `docker pull texlive/texlive:latest-full`.
2. Get the new digest with `docker image inspect texlive/texlive:latest-full --format '{{index .RepoDigests 0}}'`.
3. Put the new digest in `IMAGE` in the `Makefile`.
4. Run `make pdf`. Check that the PDF is still one page, with no overlapping text, before you commit.

## Layout

| Path | Contents |
|---|---|
| `resume.tex` | Document settings, header, and section order |
| `resume/*.tex` | One file for each section |
| `awesome-cv.cls` | Document class, with layout fixes for current TeX Live |
| `fonts/` | Roboto and FontAwesome fonts |
| `Makefile` | Docker targets to pull the image and compile the PDF |
| `index.html` | GitHub Pages page that embeds `resume.pdf`, with a version string |

## Credit

Based on the [Awesome CV](https://github.com/posquit0/Awesome-CV) template by Claud D. Park, licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).
