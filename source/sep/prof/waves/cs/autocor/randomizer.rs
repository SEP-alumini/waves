# randomizes signal order. (n2 axis shuffled).
#
# < plane.H randomize seed=1990*12 > randplane.H
#
#%
integer n1,n2

from history:	integer n1,n2
allocate:	real xx(n1,n2), yy(n1,n2), full(n2)

subroutine doit( n1, n2, xx, yy, full)
integer i1,i2, n1,n2, j2, seed
real xx(n1,n2), yy(n1,n2), full(n2), rand01
call sreed('in', xx, 4*n1*n2)
from par:	integer seed=1990*12
#seed = 1990 * 12
seed = 1998 * 12
seed = 1998.8 * 12
seed = 1999.1 * 12
do i2=1,n2
	full(i2) = 0.
do i2=1,n2 {
	j2 = 1 + rand01(seed) * n2
	while ( full(j2) >0 )
		j2 = 1 + rand01(seed) * n2
	full(j2) = 1.
	do i1=1,n1
		yy(i1,j2) = xx(i1,i2)
	}
call srite('out', yy, 4*n1*n2)
return; end

