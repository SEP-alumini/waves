include ${SEPINC}/SEP.top
UF77LIBS = -lvplot -lvplotf  ${PVILIB}
UF77LIBS = ${VPLOTLIBF} ${PVILIB}
UF90LIBS = ${VPLOTLIBF90} ${PVILIB}
RESULTSER = circles circeval

default : view

${RESDIR}/%.v : %.V
	Cp $*.V junk.V out=${RESDIR}/$*.v

circles.V : circles.x
	circles.x noselfdoc > circles.V

circeval.V : circles.x
	circles.x eval=1 > circeval.V

clean: jclean

include ${SEPINC}/SEP.bottom
