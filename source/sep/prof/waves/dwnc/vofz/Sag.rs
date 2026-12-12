# Output a model of points along a dipping layer in a v(z) model.
#
# Sag nt=128 nx=128 tmax=4. xmax=4. delx=.5  dxdz=1. v0=1.5 alpha=0 > out.H
#	delx is the horizontal separation of blips
#	dxdz is the slope of the boundary with the blips on it.
#	v(z) = v0 + alpha*z
#
# keyword model dip
#%
integer nt, nx, n3, esize
from par:	integer nt=200, nx=200, n3=1, esize=4
if (esize !=4)	call erexit('esize != 4')
allocate:	real datr(nt,nx)

subroutine dumb( nt,nx, datr)
integer	i1,i2, it,ix,iz, nt,nx
real	datr(nt,nx), t,t0,dt,  x,x0,dx,       z,z0,dz,zmax
real			tmax,   xmax,   delx,    dxdz,    v0,     alpha
from par:	real	tmax=4, xmax=4, delx=.5, dxdz=1., v0=1.5, alpha=0.
call null( datr, nt*nx)
t0 = 0;		x0 = 0.
dt = tmax / nt
dx = xmax / nx

do x=delx/2,xmax,delx{
		z = x / dxdz
		if( alpha != 0.) t = 2. * alog( 1. + alpha * z / v0) / alpha
		else		 t = 2. * z / v0
		it = 1.5 + t/dt
		ix = 1.5 + x/dx
		if(	ix < nx &&
			it < nt )
				datr(it,ix) = datr(it,ix) + 1.
		}
to history: integer n1:nt,n2:nx
to history: real o1:t0,d1:dt,o2:x0,d2:dx
call putch('label1','s','travel-time depth, sec')
call putch('label2','s','kilometers')
call hclose()	# no more putch
call srite( 'out', datr, 4*nt*nx) 
return
end

#	Notes about theory
#	v = v0 + alpha * z
#	t = 2 * \int_0^z dz/(v0+alpha*z)
#	t = 2 * log( 1 + alpha*z/v0 ) / alpha
#	exp(alpha*tmax/2.) = 1 + alpha * zmax/ v0
#	v0 * (exp( alpha * tmax/2.) - 1) /alpha =  zmax = dz * (nz+1)
