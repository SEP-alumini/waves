include ${SEPINC}/SEP.top
UF77LIBS = ${PVILIB}
RESULTSNR = cosines

default: ${patsubst %,%.idoc,${RESULTSNR}}

%.action : 
	ed1D init.H=${RESDIR}/$*.ed1D in=${RESDIR}/$*.F out=/dev/null

clean: jclean

include ${SEPINC}/SEP.bottom
