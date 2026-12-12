include ${SEPINC}/SEP.top
include ${SEPINC}/GEM90

#UF90LIBS = -lnmo -lcompops -llinops -lseplib
UF90LIBS = -lbeiops -lgemops -lsep2df90


RESULTSER = comrecon90 phaspec90 commod90
plot = Byte |Ta2vplot>junk.V title=" "
default : view

${RESDIR}/comrecon90.v : kir.H pha.H
	<kir.H ${plot} out=kir.v
	<pha.H ${plot} out=pha.v
	vp_SideBySideAniso	kir.v	pha.v > junk.v
	<junk.v  vppen vpstyle=n txscale=1.5 > ${RESDIR}/comrecon90.v

spec2 = Dots yreverse=1 labels="model:recon" label1=Hz dots=0
${RESDIR}/phaspec90.v:	mod3.H pha.H
	<mod3.H Spectrum     | Scale axis=123  > junk.mod
	<pha.H Spectrum      | Scale axis=123  > junk.mig
	Merge axis=2 space=n junk.mod junk.mig > junk.merge
	<junk.merge  ${spec2} > phaspec90.V out=${RESDIR}/phaspec90.v

${RESDIR}/commod90.v : dki1.v dki2.v dki3.v dph1.v dph2.v dph3.v	
	vp_SideBySideAniso	dki1.v	dph1.v	> bot.v
	vp_SideBySideAniso	dki2.v	dph2.v	> mid.v
	vp_SideBySideAniso	dki3.v	dph3.v	> top.v
	vp_OverUnderAniso	top.v mid.v bot.v > junk.v
	<junk.v  vppen vpstyle=n txscale=1.5 > ${RESDIR}/commod90.v

phmod%.v : mod%.v dph%.v
	vp_SideBySideAniso	mod$*.v	dph$*.v	> phmod$*.v

mod%.H : Sigmoid.x     kirsig.p %.p
	 Sigmoid.x par=kirsig.p par=$*.p >junk.H
	<junk.H Smooth par=kirsig.p diff1=1 | Smooth par=kirsig.p >mod$*.H

dph%.H:  mod%.H Phasemod.x
	<mod$*.H Phasemod.x   > dph$*.H

pha.H:	 dph3.H Phasemig.x
	<dph3.H Phasemig.x   > pha.H


skmod%.v : mod%.v dki%.v
	vp_SideBySideAniso	mod$*.v	dki$*.v	> skmod$*.v

dki%.H:  mod%.H Kirchhoff.x
	<mod$*.H Kirchhoff.x adj=0   > dki$*.H

kir.H:	 dki3.H Kirchhoff.x
	<dki3.H Kirchhoff.x adj=1 > kir.H

%.A %.V %.v : %.H  # if cando %.H
	<$*.H Byte > $*.A
	<$*.A Ta2vplot title=$* labelsz=12 > $*.V out=$*.v

clean: jclean

include ${SEPINC}/SEP.bottom
