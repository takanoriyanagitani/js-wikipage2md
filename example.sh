#!/bin/bash

bzname=~/Downloads/enwiki-20250801-pages-articles-multistream.xml.bz2

title=Alien

ofst=569
size=704019
tfst=$(( 1 + ${ofst} ))

tail --bytes=+${tfst} "${bzname}" |
	head --bytes=${size} |
	bzcat |
	cat \
		<(printf '<container>\n') \
		- \
		<(printf '</container>\n') |
	xsltproc \
		--stringparam pageTitle "${title}" \
		./page2text.xsl \
		/dev/stdin |
	dd if=/dev/stdin of=/dev/stdout bs=1048576 count=1 status=none |
	node index.mjs
