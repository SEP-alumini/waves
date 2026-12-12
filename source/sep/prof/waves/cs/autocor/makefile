include ${SEPINC}/SEP.top
UF77LIBS = ${PVILIB}
RESULTSER = autocor spectra randspec randauto

default : view

PAR = dots=0 connect=0 overlap=.75 yreverse=1 labelsz=12
LABELS = labels="cos:sinc:w box:n box:twin:2 box:comb:cmb2:cmb3:cmb4:cmb5:exp:gauss:rand:s ran"
${RESDIR}/autocor.v : signals.x auto.x
	       signals.x hi   > sig.H
	<sig.H auto.x sides=1 > auto.H
	<sig.H  Dots ${PAR} ${LABELS} title=Signals> junk.wig out=sig.v
	<auto.H Dots ${PAR} title=Autocorrelations labels="  ">junk9 out=auto.v
	vp_SideBySideAniso sig.v auto.v > junk.v
	<junk.v vppen vpstyle=n yscale=.85 > ${RESDIR}/autocor.v

${RESDIR}/spectra.v: signals.x auto.x
	       signals.x hi   > sig.H
	<sig.H auto.x sides=1 > auto.H
	<auto.H Dots ${PAR} ${LABELS} title=Autocorrelations   > junk9 out=auto.v
	<sig.H  auto.x sides=2 > auto.H
	<auto.H Spectra      > spec.H
	<spec.H Dots ${PAR} labels="  " label1=" " title="Spectra">junk8 out=spec.v
	vp_SideBySideAniso auto.v spec.v > junk.v
	<junk.v vppen vpstyle=n yscale=.85 > ${RESDIR}/spectra.v

${RESDIR}/randspec.v : signals.x auto.x randomizer.x
	       signals.x hi   > sig.H
	<sig.H auto.x sides=1 > auto.H
	<auto.H Dots ${PAR} ${LABELS} title=Autocorrelations   > junk9 out=auto.v
	<sig.H  auto.x sides=2 > auto.H
	<auto.H Spectra      > spec.H
	< spec.H randomizer.x seed=19981999 > rand.H
	<rand.H Dots ${PAR} labels="  " label1=" " title="Reordered Spectra">junk8 out=rand.v
	vp_SideBySideAniso auto.v rand.v > junk.v
	<junk.v vppen vpstyle=n yscale=.85 > ${RESDIR}/randspec.v

${RESDIR}/randauto.v : signals.x auto.x randomizer.x
	       signals.x hi   > sig.H
	<sig.H auto.x sides=1 > auto.H
	<auto.H randomizer.x seed=19991999 > rauto.H
	<sig.H   Dots ${PAR} ${LABELS} title=Signals> junk.wig out=sig.v
	<rauto.H Dots ${PAR} labels="  " label1=" "          title="Reordered autocors" > junk9 out=rand.v
	vp_SideBySideAniso sig.v rand.v > junk.v
	<junk.v vppen vpstyle=n yscale=.85 > ${RESDIR}/randauto.v

clean: jclean

include ${SEPINC}/SEP.bottom
