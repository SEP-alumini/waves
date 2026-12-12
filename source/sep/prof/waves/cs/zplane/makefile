include ${SEPINC}/SEP.top
RESULTSNR = ddt ddt2 gauss ricker reRE even comb

default:    ${patsubst %,%.idoc,${RESULTSNR}}

%.action : 
	  <../../Data/short.H Zplane par=${RESDIR}/$*.zplane vplot=/dev/null>/dev/null out=/dev/null &

clean: jclean

include ${SEPINC}/SEP.bottom
