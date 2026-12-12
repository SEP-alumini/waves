include ${SEPINC}/SEP.top
UF77LIBS = ${VPLOTLIBF}   ${BEILIB}
UF90LIBS = ${VPLOTLIBF90} ${BEILIB}

#                nolabel is used in a quiz
##define FIGLIST nolabel
RESULTSER = dc dcretard dcretardq

default: view

${RESDIR}/%.v: %.x
	$*.x
	mv junk.v  ${RESDIR}/$*.v

clean: jclean

include ${SEPINC}/SEP.bottom
