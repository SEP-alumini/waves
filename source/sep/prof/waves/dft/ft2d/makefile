include ${SEPINC}/SEP.top
UF77LIBS = ${PVILIB}
RESULTSER = ft2dofpulse airwave

plot = Byte pclip=100 | Ta2vplot title=" "

default : view

${RESDIR}/ft2dofpulse.v:	ft2dofpulse.x
	ft2dofpulse.x ->junk.H
	< junk.H Real  > left.H
	ft2dofpulse.x ->junk.H
	< junk.H Ft3d center1=1 center2=1 sign1=1 sign2=-1| Real> rite.H
	<left.H ${plot}  > junk.H out=left.v
	<rite.H ${plot}  > junk.H out=rite.v
	vp_SideBySideIso left.v rite.v > junk2.v
	<junk2.v vppen vpstyle=n yscale=1.25 > ${RESDIR}/ft2dofpulse.v

${RESDIR}/airwave.v : airwave.x 
	airwave.x -                                             >junk.H
	< junk.H Real > tx.H
	airwave.x - >junk.H
	< junk.H Ft3d center1=1 center2=1 sign1=1 sign2=-1 | Cabs > fk.H
	<tx.H ${plot}  > junk.H out=tx.v
	<fk.H ${plot}  > junk.H out=fk.v
	vp_SideBySideIso tx.v fk.v > junk3.v
	<junk3.v vppen vpstyle=n yscale=1.25 > ${RESDIR}/airwave.v

clean: jclean


include ${SEPINC}/SEP.bottom
