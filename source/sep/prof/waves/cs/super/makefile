include ${SEPINC}/SEP.top
UF77LIBS = ${PVILIB}
RESULTSER = super

default : view

PLOTARGS = transp=0 yreverse=0 title=" " zplot=.6 pclip=100
${RESDIR}/super.v: f.HH Spitz.x Conv.x
	<f.HH Dd esize=4 > f.H
	Spitz.x  nodoc > junk.H
	<junk.H Conv.x filtin=f.H > super.H
	<super.H Taplot pclip=100 > super.A 
	<super.A Ta2vplot  ${PLOTARGS} > junk.V out=ta.v
	<super.H Wiggle    ${PLOTARGS} > junk.V out=wig.v
	vp_SideBySideAniso  wig.v ta.v > ${RESDIR}/super.v

clean: jclean

include ${SEPINC}/SEP.bottom
