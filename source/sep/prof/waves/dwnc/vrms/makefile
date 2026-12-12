include ${SEPINC}/SEP.top
UF77LIBS = ${VPLOTLIBF}
UF90LIBS = ${VPLOTLIBF90}
RESULTSER = stratrms
default : view

myview: ${RESDIR}/stratrms.v
	tube ${RESDIR}/stratrms.v

#stratrms.v ${RESDIR}/stratrms.v: stratrms.p vrms.x
#	vrms.x par=stratrms.p out=${RESDIR}/stratrms.v > junk

# find out if Jim really needed that par file.
stratrms.v ${RESDIR}/stratrms.v: vrms.x
	vrms.x out=${RESDIR}/stratrms.v > junk

%.A %.V %.v : %.H  if cando %.H
	<$*.H Byte > $*.A
	<$*.A Ta2vplot title=$* labelsz=12 > $*.V out=$*.v

clean: jclean

include ${SEPINC}/SEP.bottom
