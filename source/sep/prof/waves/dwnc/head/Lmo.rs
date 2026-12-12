#	Linear moveout
#
# <in.H  Lmo.x delay=1 vel=1.47 [n3=] > out.H
#
# n3 warning: This program does not know about CDPtype=2.
#
# JFC
# keyword lmo linear moveout
#%
integer n1, n2, n3, esize
from history:	integer n1, n2, n3, esize
if (esize !=4)	call erexit('esize != 4')
allocate:	real data(n1,n2), modl(n1,n2)

subroutine dumb( n1,n2,n3, data, modl)
		integer	i3, n1,n2,n3, n1out, iz
		real	data(n1,n2), modl(n1,n2), delay, vel, px, tau, slow
		real	o1,d1, o2,d2
from par:	real	delay=1, vel=1.47
from par:	integer	n1out=n1
from history:	real o1,d1,o2,d2
if( n1out >n1)	call erexit(' n1out>n1  \n')
if( vel > 0 )	slow = 1/vel
else		slow = 0.
call putch( 'n1', 'i', n1out   )
call putch( 'o1', 'f', o1-delay)
call putch('label1','s','t-t_water, sec')
call hclose()	# no more putch
do i3= 1, n3 {
	call sreed( 'in', data, 4*n2* n1)

	call lmo( 1, 0, slow, -delay, o1,d1, o2,d2, modl,n1,n2, data)

	call srite('out', modl, 4*n2* n1out)
	}
return;	end
