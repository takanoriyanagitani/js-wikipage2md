#!/bin/sh

npx jsdoc \
	--configure ./conf.json \
	--destination ./out.d \
	--verbose \
	./index.mjs
