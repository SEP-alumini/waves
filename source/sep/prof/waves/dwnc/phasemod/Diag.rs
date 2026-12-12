# New n1=100 n2=4  > out.H
#
#%
integer n1, n2, n3, esize
from par:	integer n1=200, n2=200, n3=1, esize=4
if (esize !=4)	call erexit('esize != 4')
allocate:	real data(n1,n2)

subroutine dumb( n1,n2, data)
integer	i1,i2, n1,n2
real	data(n1,n2), d1,d2,o1,o2
from par:	real d1=.004, d2=.008, o1=0., o2=0.
call hclose()	# no more putch
call null( data, n1*n2)
do i1= 10, n1, 20
	if( i1 < n2 )
		data(i1, i1) = 1
call srite( 'out', data, 4*n1*n2) 
return
end
