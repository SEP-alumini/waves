include ${SEPINC}/SEP.top
UF77LIBS = ${BEILIB}
##define UTUBEFLAGS -geometry 700x700
##define UTUBEFLAGS want_text=no buttons=no labels=no -geometry 500x300+0+0 pause=-1
RESULTSER = wzl.34 wzl.32 wzl.20 wglmo wzl.20quiz
COLOR = n

dotvel = gaineach=0 dots=0 seemean=1 strings=1 constsep=1 overlap=6. transp=1 title=" " label1=" "
ta2vplot = Ta2vplot title=" " > /dev/null
rasplot = Byte > junk.H; <junk.H ${ta2vplot}

default: view

${RESDIR}/wzl.%.v:  ../../Data/wz.%.H Lmo.x      wzl.%.p  Xpow.x %.overlay
	<../../Data/wz.$*.H Lmo.x | Window par=wzl.$*.p | Xpow.x pow=1 > wzlmo.H
	<../../Data/wz.$*.H         Window par=wzl.$*.p | Xpow.x pow=1 > raw.H
	<   raw.H ${rasplot} out=left.v
	< wzlmo.H ${rasplot} out=rite.v
	vp_SideBySideAniso left.v rite.v > junk.v
	<junk.v  vppen vpstyle=n txscale=1.5 >junk2.v
	<junk2.v vp_annotate text=$*.overlay batch=y > ${RESDIR}/wzl.$*.v

${RESDIR}/wzl.%quiz.v:  ../../Data/wz.%.H Lmo.x      wzl.%.p  Xpow.x %.overlay
	<../../Data/wz.$*.H Lmo.x | Window n1=600 j1=1 | Xpow.x pow=1 > wzlmo.H
	<../../Data/wz.$*.H         Window n1=600 j1=1 | Xpow.x pow=1 > raw.H
	<   raw.H ${rasplot} out=left.v
	< wzlmo.H ${rasplot} out=rite.v
	vp_SideBySideAniso left.v rite.v > junk.v
	<junk.v  vppen vpstyle=n txscale=1.5 >${RESDIR}/wzl.$*quiz.v


${RESDIR}/wzair.v:  ../../Data/wz.25.H            wzair.p
	<         ../../Data/wz.25.H Window par=wzair.p | Tpow tpow=2.5 > raw.H
	<   raw.H ${rasplot} out=${RESDIR}/wzair.v

wiggle = Wiggle pclip=100 zplot=1. transp=1 yreverse=1>/dev/null

${RESDIR}/wglmo.v ${RESDIR}/wglmo.v3 : ../../Data/midpts.HH  Lmo.x     wglmo.p
	< ../../Data/midpts.HH Window n3=1 n1=300 j1=2> cdp.H
	<   cdp.H Lmo.x par=wglmo.p > wglmo.H
	<   cdp.H ${wiggle} out=left.v title=" "
	< wglmo.H ${wiggle} out=rite.v title=LMO
	vp_SideBySideAniso left.v rite.v > junk.v
	<junk.v  vppen vpstyle=n txscale=1.5  > ${RESDIR}/wglmo.v
	< ../../Data/midpts.HH Window n3=25 j3=2 n1=300 j1=2 > junk.H
	<    junk.H  Lmo.x par=wglmo.p        | Window n1=150   > junk1.H
	<   junk1.H ${wiggle} out=${RESDIR}/wglmo.v3 title=LMO

clean: jclean

include ${SEPINC}/SEP.bottom
