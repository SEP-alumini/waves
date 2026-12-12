include ${SEPINC}/SEP.top
include ${SEPINC}/GEM90

#UF90LIBS = -lnmo -lcompops -llinops -lseplib 
UF90LIBS = -lbeiops -lgemops -lsep2df90

RESULTSER = stormhole90 diag90

INVRAS = y

ta2vplot = Ta2vplot title=" " > /dev/null
rasplot = Byte pclip=100 > junk.H; <junk.H ${ta2vplot}

default: view

${RESDIR}/stormhole90.v:  Storm2.x Phasemod.x 
	Storm2.x n1=64 n2=128 > top.H
	<top.H Phasemod.x vel=6. > bot.H
	<top.H Byte  pclip=100  > junk.H; <junk.H ${ta2vplot} out=top.v
	<bot.H Byte  pclip=99. > junk.H; <junk.H ${ta2vplot} out=bot.v
	vp_OverUnderAniso top.v bot.v > junk.v
	<junk.v  vppen vpstyle=n txscale=1.5 > ${RESDIR}/stormhole90.v

labin =  label1="time, seconds"  label2="space, kilometers"
labout = ${labin}
${RESDIR}/diag90.v:  Diag.x     diag.p  Phasemod.x
	         Diag.x par=diag.p > diag.H
	< diag.H Phasemod.x > modl.H
	<diag.H Byte  pclip=100  > junk.H; <junk.H ${ta2vplot} out=diag.v ${labin}
	<modl.H Byte  pclip=99.8 > junk.H; <junk.H ${ta2vplot} out=modl.v ${labout}
	vp_SideBySideAniso diag.v modl.v > junk.v
	<junk.v  vppen vpstyle=n txscale=1.5 > ${RESDIR}/diag90.v

clean: jclean

include ${SEPINC}/SEP.bottom
