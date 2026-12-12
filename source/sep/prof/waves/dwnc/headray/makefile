include ${SEPINC}/SEP.top
UF77LIBS = ${VPLOTLIBF} ${BEILIB}
UF90LIBS = ${VPLOTLIBF90} ${BEILIB}
RESULTSER = headray

default : view

${RESDIR}/headray.v : headray.x
	headray.x - > junk.V out=${RESDIR}/headray.v

clean: jclean


include ${SEPINC}/SEP.bottom
