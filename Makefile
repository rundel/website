all: public/index.html static/CV/Rundel-CV.pdf

public/index.html:
	hugo

static/CV/Rundel-CV.pdf: static/CV/Rundel-CV.tex static/CV/settings.tex
	cd static/CV && xelatex Rundel-CV.tex

open: all
	open public/index.html

cv: static/CV/Rundel-CV.pdf
