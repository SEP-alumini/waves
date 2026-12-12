include ${SEPINC}/SEP.top

default: view




revert.for: 
	cp forward.rs.orig forward.rs

revert.inv: 
	cp inverse.rs.orig inverse.rs

results.inv: out.H 
	Graph <out.H >/dev/null out=temp0.v transp=1 yreverse=1 title="Reflection Coefficient Series"
	tube temp0.v

results.for:	in2.H 
	Graph <in2.H >/dev/null out=temp1.v transp=1 yreverse=1 title="R(Z)"
	Graph <aout >/dev/null out=temp2.v transp=1 yreverse=1 title="A(Z)"
	tube temp1.v
	tube temp2.v


include.for:
	pstexpen temp1.v Output.Az.ps
	pstexpen temp2.v Reflect.ps
	${RM} temp1.v temp2.v


include.inv:
	pstexpen temp0.v coef.ps
	${RM} temp0.v

out.H: in.H inverse.x
	inverse.x <in.H >out.H 

in2.H: out.H forward.x
	forward.x <out.H >in2.H 

clean:
	${RM} *.x 

include ${SEPINC}/SEP.bottom
