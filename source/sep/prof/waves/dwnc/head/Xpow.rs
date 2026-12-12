# <in.H  Xpow  pow=1 > out.H
#
# JFC
#%
integer n1, n2, n3, esize
from history:	integer n1, n2, n3, esize
if (esize !=4)	call erexit('esize != 4')
allocate:	real data(n1,n2)

subroutine dumb( n1,n2, data)
integer	i1,i2, n1,n2
real	data(n1,n2), o2,d2, x, pow, xpow
from history:	real o2,d2
from par:	real pow=1
call hclose()	# no more putch
call sreed(  'in', data, 4*n1*n2)
do i2=1,n2 { x = abs( o2+d2*(i2-1) )
	xpow = x ** pow
	do i1=1,n1
		data(i1,i2) = data(i1,i2) * xpow
	}
call srite( 'out', data, 4*n1*n2) 
return;	end
