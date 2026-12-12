include ${SEPINC}/SEP.top
UF77LIBS = ${BEILIB}
RESULTSER = undersample

DATA = ../../Data/barents.H

default: view
	

${RESDIR}/undersample.v : comb.v spec.v
	vp_SideBySideIso comb.v spec.v > ${RESDIR}/undersample.v

DOTARGS = dots=0 labelsz=14
LABELS = labels=32ms:16ms:8ms:4ms
comb.H comb.V: Comb.x ${DATA}
	< ${DATA} Window f2=47 n2=1 n3=1 f1=20 n1=128 > direct.H
	<direct.H Smooth rect1=4 | Smooth rect1=3 | Smooth rect1=2 > smooth.H
	<smooth.H Comb.x n2=4 > comb.H
	<comb.H Dots ${DOTARGS} connect=0 ${LABELS} title="Direct wave" > comb.V

spec.H spec.V: comb.H
	<comb.H Spectra > spec.H
	<spec.H Dots ${DOTARGS} connect=1 overlap=.85 label1=Hz > spec.V
	
clean: jclean

%.v : %.V
	Cp $*.V junk.V out=$*.v

include ${SEPINC}/SEP.bottom
