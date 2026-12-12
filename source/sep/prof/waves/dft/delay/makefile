include ${SEPINC}/SEP.top
UF77LIBS = ${PVILIB}
RESULTSER = delay

default : view

PAR = dots=0 connect=1 overlap=.85 yreverse=1 gaineach=0

${RESDIR}/delay.v : Signals.x delay.p
	Signals.x par=delay.p   > delay.H
	<delay.H  Dots ${PAR} > junk7   out=${RESDIR}/delay.v
	grep imaginary delay.H

delay.action: delay.panel Signals.x
	xtpanel -file delay.panel

clean: jclean 

include ${SEPINC}/SEP.bottom
