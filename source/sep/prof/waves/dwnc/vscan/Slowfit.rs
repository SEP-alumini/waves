# <in.H  Slowfit [velfit=myvel.H] n3=1 > slowfile.H
#
# in.H		is scan( t, slowness) after absolute value and smooth
# slowfile.H	is a slowness(t)
# velfit	is a pointer to an optional velocity file, myvel.H
# equation.H	is a snapped output file of the initial guess.
# keyword velocity
# JFC
#%
integer n1, n2, n3, esize
from history:	integer n1, n2, n3, esize
if (esize !=4)	call erexit('esize != 4')
allocate:	real scan(n1,n2), slow(n1), vel(n1), reg(n1)

subroutine dumb( n1,n2,n3, scan, slow, vel, reg)
integer	i1,i3,   n1,n2,n3,			nt,ns
real	scan(n1,n2), o1,d1,o2,d2, slow(n1), vel(n1), reg(n1), vsurface, alpha
real	t0,dt, s0,ds
character*80 filename
from history:	real o1,d1, o2,d2
from par:	real vsurface=1.5, alpha=0.5
call putch( 'n2','i',1)
call putch('title', 's', 'Slowness=1/Vrms')
if( getch('velfit','s',filename) != 0){
	call auxputch( 'n3','i',1,  'velfit')
	call auxputch( 'n2','i',n3, 'velfit')
	call auxputch( 'n1','i',n1, 'velfit')
	}
call hclose()	# no more putch
t0 = o1;	dt = d1;	nt = n1
s0 = o2;	ds = d2;	ns = n2
do i3= 1, n3 {
	call sreed( 'in', scan, 4*n1*n2)
	call slowfit( vsurface, alpha,  t0,dt, s0,ds, scan,nt,ns, reg, slow)
	do i1= 1, n1
		vel(i1) = 1.0 / slow(i1)
	if( getch('velfit','s',filename) != 0)
	        call srite( 'velfit', vel,  4*n1)
	call         srite( 'out'   , slow, 4*n1)
	}
call snap( "equation.H", n1,1, reg)	# regional model
return;	end
