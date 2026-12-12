include ${SEPINC}/SEP.top
UF77LIBS = ${PVILIB}
RESULTSER = match

default: view

WIG = Dots pclip=100 gaineach=1 overlap=.95 labels="input:wavelet:cross" labelsz=20 yyscale=.92 yreverse=1

${RESDIR}/match.v :  indata.H Contrunc.x
	<indata.H Window min1=.6 max1=1. >wind.H
#	<wind.H Pad `<indata.H Get n1` > pad.H
	grep n1      indata.H > junk.par
	<wind.H Pad         par=junk.par > pad.H
	<indata.H Contrunc.x conj=1 lag=10 filter=wind.H > corr.H
	Cat indata.H pad.H corr.H > all.H
	echo o1=0 n2=3 n3=1 label1="time,sec" >> all.H
	< all.H ${WIG} title=Signals overlap=1.3 > time.V  out=time.v
	< all.H Spectra j2=1 > spec.H
	echo label1="frequency,Hz" >> spec.H
	< spec.H ${WIG} title="Amplitude spectra" overlap=.9 > freq.V out=freq.v
	vp_OverUnderAniso time.v freq.v > junk.v
	<junk.v vppen vpstyle=n yscale=.65 > ${RESDIR}/match.v

indata.H : ../../Data/hard.H
	<  ../../Data/hard.H Reverse which=2 | Scale dscale=-1 >junk9.H
	<junk9.H Window n2=1 n1=1024| Tpow tpow=2  >indata.H

clean: jclean

include ${SEPINC}/SEP.bottom
