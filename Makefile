# generates static/index.html from template/index.html
# and renders the icons from the svg

UPDATED := $(shell stat -c "%y" template/index.html)

all: www/index.html

www/index.html: template/index.html www/favicon-16x16.png www/favicon-32x32.png www/favicon-48x48.png
	cp template/index.html $@
	sed -i 's/{date}/$(shell date -d "$(UPDATED)" "+%F")/g' $@
	sed -i 's/{compile_date}/$(shell date "+%F")/g' $@

www/favicon-16x16.png: template/favicon.svg
	inkscape --export-filename=$@ --export-width=16 $<

www/favicon-32x32.png: template/favicon.svg
	inkscape --export-filename=$@ --export-width=32 $<

www/favicon-48x48.png: template/favicon.svg
	inkscape --export-filename=$@ --export-width=48 $<

install: all
	@echo "make install requires root"
	id
	cp -rv www/* /var/www/html/

clean:
	rm -fv www/index.html www/favicon*.png
