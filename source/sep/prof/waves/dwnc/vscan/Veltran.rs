# Velocity transform
#
# < in.H Veltran conj=1 vmin=1.4 vmax=infinity n3=1 > out.H
#
#	BUG  requires ds=dg, i.e. augments o2 by d2/2 on alternate gathers.
#
#	conj=1  is velocity analysis
#	conj=0  is modeling.
#	mute=1
#	if( mute > 0)
#	  Data is weighted by sine squared inside a mute zone.
#	  The weight is zero above the line	t <       x * slope0
#	  The weight is one after the line      t >  tp + x * slopep
#	  Defaults:
#	  	slope0 = 1./1.45 = .69	sec/km
#	  	slopep = slope0
#	  	tp     = .150		sec
#%
integer nt, nx, ns, conj, n2, n3
from history:	integer n1 : nt
from history:	integer n2, n3=1
from either:	integer nx=n2, ns=2*nx
from par:	integer conj=1
allocate:	real data(nt,nx), model(nt,ns)

subroutine doit( conj, n3, nt,nx, ns, model, data)
integer nt, nx, is, ns, n2, conj, ix, i3,n3
real data(nt,nx), model(nt,ns)
real  o1,d1, o2,d2, x0,dx, s0,ds, vmin, vmax, x0p, x
real	tp,tm, slope0, slopep, slopem
integer CDPtype, mute
from history:	real o1,d1
from history:	integer CDPtype=1
from par:	integer mute=1
if( mute > 0) {
	from par: real tp=.150, tm=.150, slope0=1./1.45, slopep=slope0, slopem=0
	}
if( conj == 0) {
	from either:	real x0, dx
	from history:	real s0, ds
	call putch('label2','s','distance(km)')
	n2 = nx;	o2 = x0;	d2 = dx
	}
else	{
	from either:	real vmin=1.4, vmax=0.
	if( vmax == 0.) s0=  0.
	else            s0= 1/vmax
	ds= (1./vmin - s0)/(ns-.9999)
	from history:	real o2:x0, d2:dx
	call putch('x0','f',x0)
	call putch('dx','f',dx)
	call putch('label2','s','slowness(sec/km)')
	n2 = ns;	o2 = s0;	d2 = ds
	}
to history:	real o2, d2
to history:	integer n2
call hclose(0)

do i3= 1, n3 {  x0p= x0 + (dx/CDPtype)*((i3-1)-((i3-1)/CDPtype)*CDPtype)
	if( conj == 0)	
		call sreed( 'in', model, nt*ns*4)
	else	{
		call sreed( 'in',  data, nt*nx*4)
		if( mute != 0 )
		  do ix= 1, nx {   x = x0p +(ix-1)*dx
		    call mutter1( tp,slope0,slopep, o1,d1,x, data(1,ix),nt)
		    }
		}

	call velsimp( conj, 0, o1,d1,x0p,dx,s0,ds, nt,nx,ns, model, data)

	if( conj == 0) {
		if( mute != 0 )
		  do ix= 1, nx {   x = x0p +(ix-1)*dx
		    call mutter1( tp,slope0,slopep, o1,d1,x, data(1,ix),nt)
		    }
		call srite( 'out',  data, nt*nx*4)
		}
	else
		call srite( 'out', model, nt*ns*4)
	}
return; end
