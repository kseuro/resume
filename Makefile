# Pinned by digest (TeX Live 2026, built 2026-12-06): a newer image can change the layout.
IMAGE := texlive/texlive:latest-full@sha256:eab4fd9417b9cbbdf2bc4e74cba339b8430c74efe35232ec95eb648119ca5064
DOCKER_RUN := docker run --rm --user "$$(id -u):$$(id -g)" -e HOME=/tmp -v "$(CURDIR)":/work -w /work $(IMAGE)

.PHONY: pull pdf clean

pull:
	docker pull $(IMAGE)

pdf:
	$(DOCKER_RUN) latexmk -xelatex -interaction=nonstopmode -halt-on-error resume.tex
	@# A new query string per PDF stops browsers from showing a cached copy.
	@v=$$(shasum -a 256 resume.pdf | cut -c1-12); \
	sed -i.bak -E "s/resume\.pdf(\?v=[0-9a-f]+)?\"/resume.pdf?v=$$v\"/" index.html && rm index.html.bak; \
	echo "index.html now links resume.pdf?v=$$v"

clean:
	$(DOCKER_RUN) latexmk -c resume.tex
