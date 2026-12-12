include ${SEPINC}/SEP.top
UF77LIBS = ${BEILIB}
RESULTSER = sagmod sagdat sagres wgphase

inter = ../../Inter
dmo = ../../dpmv/krchdmo

ta2vplot = Ta2vplot title=" " > /dev/null
rasplot = Byte pclip=100 > junk.H; <junk.H ${ta2vplot}
rasplot98 = Byte pclip=98 > junk.H; <junk.H ${ta2vplot}

default: view

sagmod.H :  Sag.x     sag.p
	    Sag.x par=sag.p > sagmod.H

${RESDIR}/sagmod.v:  sagmod.H
		<  sagmod.H ${rasplot}  out=${RESDIR}/sagmod.v

${RESDIR}/sagdat.v:  sagmod.H  Gazadj.x            sag.p
		< sagmod.H  Gazadj.x adj=0 par=sag.p > sagdat.H
		<  sagdat.H ${rasplot}  out=${RESDIR}/sagdat.v

test:
	   Sag.x  par=sag.p  alpha=0.|Smooth rect1=3 > mod.H
	<  mod.H  Gazadj.x adj=0 par=sag.p alpha=0.|Tpow tpow=.5   > dat.H

${RESDIR}/sagres.v:  Sag.x  Gazadj.x   sag.p
	   Sag.x          par=sag.p        alpha=0.|Smooth rect1=3 > mod.H
	<  mod.H  Gazadj.x adj=0 par=sag.p alpha=0.|Tpow tpow=.5   > dat.H
	<  dat.H  Gazadj.x adj=1 par=sag.p alpha=0. > con.H
	   Sag.x          par=sag.p                |Smooth rect1=3 > mod.H
	<  mod.H  Gazadj.x adj=0 par=sag.p         |Tpow tpow=.5   > dat.H
	<  dat.H  Gazadj.x adj=1 par=sag.p          > res.H
	<  con.H ${rasplot}  out=con.v
	<  res.H ${rasplot}  out=res.v
	vp_SideBySideAniso con.v res.v > junk.v
	<junk.v  vppen vpstyle=n txscale=1.5 > ${RESDIR}/sagres.v

wgphase.H :${inter}/agcstack.H Gazadj.x         ${inter}/bestslow.H
	<  ${inter}/agcstack.H Gazadj.x slowfit=${inter}/bestslow.H > wgphase.H

wgphasedmo.H :${dmo}/stack.H Gazadj.x         ${inter}/bestslow.H
	<  ${dmo}/stack.H Gazadj.x slowfit=${inter}/bestslow.H > wgphasedmo.H

${RESDIR}/wgphase.v ${RESDIR}/wgphase.v3:  wgphase.H
	< wgphase.H ${rasplot98}  out=${RESDIR}/wgphase.v title="Phase-shift migration"
	vp_Movie ../../../krch/Fig/wgkrch.v ${RESDIR}/wgphase.v > ${RESDIR}/wgphase.v3

${RESDIR}/wgphasedmo.v :  wgphasedmo.H
	< wgphasedmo.H ${rasplot98} out=${RESDIR}/wgphasedmo.v title="Phase-shift migration of DMO stack"

dot_test : dottest.x
	dottest.x noselfdoc

clean: jclean

include ${SEPINC}/SEP.bottom
