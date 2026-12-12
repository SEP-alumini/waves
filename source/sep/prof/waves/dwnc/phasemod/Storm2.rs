# New n1=100 n2=4  > out.H
#
#%
integer n1, n2, n3, esize
from par:	integer n1=150, n2=200, n3=1, esize=4
if (esize !=4)	call erexit('esize != 4')
allocate:	real data(n1,n2)

subroutine dumb( n1,n2, data)
integer	i1,i2, n1,n2, left, rite
integer k1
real	data(n1,n2), d1,d2, ramp, tower
from par:	integer left=1, rite=n2
#from par:	integer left=.25*n2, rite=.75*n2
from par:	real d1=.004, d2=.01
call hclose()	# no more putch
k1 = 1+n1/2
call null( data, n1*n2)
do i2=1, left
		 data( k1, i2) = 0.
do i2= rite, n2
		 data( k1, i2) = 1.
tower = .5 
do i2= left, rite {
	ramp =( i2-left)/(rite-left+.5)
	tower = tower + ramp
	if( tower > 1.) {
		data( k1, i2) = 1.
		tower = tower - 1.
		}
	else
		data( k1, i2) = 0.
	}

call srite( 'out', data, 4*n1*n2) 
return
end
