IMAGE := texlive/texlive:latest-full
DOCKER_RUN := docker run --rm --user "$$(id -u):$$(id -g)" -e HOME=/tmp -v "$(CURDIR)":/work -w /work $(IMAGE)

.PHONY: pull pdf clean

pull:
	docker pull $(IMAGE)

pdf:
	$(DOCKER_RUN) latexmk -xelatex -interaction=nonstopmode -halt-on-error resume.tex

clean:
	$(DOCKER_RUN) latexmk -c resume.tex
