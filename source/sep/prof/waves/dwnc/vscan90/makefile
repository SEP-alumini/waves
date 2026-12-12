include ${SEPINC}/SEP.top
include ${SEPINC}/GEM90

#UF90LIBS = -lnmo -lcompops -llinops -lseplib 
UF90LIBS = -lbeiops -lgemops -lsep2df90
UTUBEFLAGS = -geometry 700x700
RESULTSER = mutter90 nmogath90

ta2vplot = Ta2vplot title=" " > /dev/null

default: view

${RESDIR}/nmogath90.v :  nmomut.H nmocdp.H
	<nmomut.H Byte > junk.A; <junk.A ${ta2vplot}  out=mut.v
	<nmocdp.H Byte > junk.A; <junk.A ${ta2vplot}  out=cdp.v
	vp_SideBySideAniso cdp.v mut.v > junk.v
	<junk.v  vppen vpstyle=n txscale=1.5 > ${RESDIR}/nmogath90.v 

${RESDIR}/mutter90.v: cdp.H mutter.H
	<cdp.H		Window n1=300 >junk.H; <junk.H Byte  > cdp.A
	<mutter.H	Window n1=300 >junk.H; <junk.H Byte  > mutter.A
	<cdp.A		${ta2vplot} out=cdp.v
	<mutter.A	${ta2vplot} out=mut.v
	vp_SideBySideAniso  cdp.v mut.v > junk.v
	<junk.v  vppen vpstyle=n txscale=1.5 > ${RESDIR}/mutter90.v 

cdp.H :   ../../Data/midpts.HH 
#	< ../../Data/midpts.HH Window n3=1      > cdp.H
	< ../../Data/midpts.HH Window n3=1 j1=2 > cdp.H

mutter.H : cdp.H Mutter.x
	<  cdp.H Mutter.x tp=.150 > mutter.H

nmomut.H nmocdp.H: mutter.H Nmo1.x         slowfit.H      cdp.H
	<          mutter.H Nmo1.x slowfit=slowfit.H > nmomut.H
	<             cdp.H Nmo1.x slowfit=slowfit.H > nmocdp.H

veltran.H: mutter.H Veltran.x     veltran.p
	<  mutter.H Veltran.x par=veltran.p conj=1 >  veltran.H

slowfit.H regional.H : veltran.H              Slowfit.x
	Zero regional.H
	<veltran.H Smooth rect1=20 absval=1 | Slowfit.x > slowfit.H

clean: jclean


include ${SEPINC}/SEP.bottom
