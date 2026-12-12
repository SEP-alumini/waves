include ${SEPINC}/SEP.top
UF77LIBS = ${PVILIB}
RESULTSNR = comb even box2triangle
XRESULTSER = comb even box2triangle

default:    ${patsubst %,%.idoc,${RESULTSNR}}

%.action : 
	ed1D init.H=${RESDIR}/$*.ed1D in=${RESDIR}/$*.F out=/dev/null

clean: jclean

include ${SEPINC}/SEP.bottom
