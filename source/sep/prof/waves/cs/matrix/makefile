include ${SEPINC}/SEP.top
UF77LIBS = ${PVILIB}
UF77LIBS = ${BEILIB}
RESULTSER = matrix
A = real1.v imag1.v real2.v imag2.v
W = Wiggle > /dev/null yreverse=y

default : view

${RESDIR}/matrix.v foo: real.x imag.x
	real.x n=32 > real.H
	imag.x n=32 > imag.H
	<real.H Grey title="Real part of F.T. matrix"> /dev/null out=real1.v
	<imag.H Grey title="Imag part of F.T. matrix"> /dev/null out=imag1.v
	<real.H $W title="Real part of F.T. matrix"  out=real2.v
	<imag.H $W title="Imag part of F.T. matrix"  out=imag2.v
	vppen ${A}  size=r vpstyle=n gridnum=2,2 > ${RESDIR}/matrix.v

#	vp_SideBySideAniso real.v imag.v > ${RESDIR}/matrix.v
#	vp_Movie real.v imag.v > ${RESDIR}/matrix.v3
#	vp_Movie ${A}                               > ${R}/locfil90.v3

clean: jclean

include ${SEPINC}/SEP.bottom
