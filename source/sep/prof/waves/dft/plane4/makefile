include ${SEPINC}/SEP.top
UF77LIBS = ${PVILIB}
RESULTSER = plane4
RASTER = Byte pclip=100| Ta2vplot wheretitle=t wherexlabel=b titlesz=18 Xtitlefat=4 labelsz=12 Xlabelfat=2
DATA = ../../Data/alaska.H

default : view

${RESDIR}/plane4.v : twoDfttest.x
	<${DATA} Smooth rect1=2 > smo.H
	twoDfttest.x sig1=0 sig2=0 < smo.H >junk.H
	<junk.H ${RASTER} title="p(t,x)" label1="sec" label2="km" out=tx.v > tx.V
	twoDfttest.x sig1=0 sig2=-1 < smo.H >junk.H
	<junk.H ${RASTER} title="P(t,k\\s60 \\_x\\^\\s100 )" label1="sec" label2="1/[km]" out=tk.v > tk.V
	twoDfttest.x sig1=1 sig2=0 < smo.H >junk.H
	<junk.H ${RASTER} title="P(\\F10 w\\F3 ,x)" label1="1/[sec]" label2="km" out=fx.v > fx.V
	twoDfttest.x sig1=1 sig2=-1 < smo.H >junk.H
	<junk.H ${RASTER} title="P(\\F10 w\\F3 ,k\\s60 \\_x\\^\\s100 )" label1="1/[sec]" label2="1/[km]" out=fk.v > fk.V
	vp_OverUnderAniso tx.v fx.v > left.v
	vp_OverUnderAniso tk.v fk.v > rite.v
	vp_SideBySideAniso left.v rite.v > ${RESDIR}/plane4.v

clean : jclean

include ${SEPINC}/SEP.bottom
