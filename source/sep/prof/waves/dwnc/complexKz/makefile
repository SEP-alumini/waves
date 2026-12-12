include ${SEPINC}/SEP.top

ifeq (${RATF90}, no)
UF77LIBS = ${VPLOTLIBF}  ${SEPLIB}
else
UF77LIBS = ${VPLOTLIBF90}  ${SEPLIB}
endif

RESULTSER = francis 
LATOPTS =                   style=html
# class={seg97,geophysics} breaks the html publications.

RESDIR = ../Fig
HTMLDIR = /sepwww/pub/sep/jon/trash/eikz

default: paper.ps
	/bin/rm -rf ${HTMLDIR}/*
	gmake html
	cp paper.ps      ${HTMLDIR}/paper.ps
	<paper.ps gzip > ${HTMLDIR}/paper.ps.gz

clean: jclean

${RESDIR}/francis.v : francis.x
	francis.x > junk.V
	Cp junk.V /dev/null out=${RESDIR}/francis.v

include ${SEPINC}/SEP.bottom
