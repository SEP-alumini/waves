include ${SEPINC}/SEP.top
UF77LIBS = ${PVILIB}
RESULTSER = triv1 triv2 triv3

default : view

${RESDIR}/triv%.v  : in%.HH
	< in$*.HH Dd esize=4 | Dots > triv$*.H  out=${RESDIR}/triv$*.v

clean: jclean

include ${SEPINC}/SEP.bottom
