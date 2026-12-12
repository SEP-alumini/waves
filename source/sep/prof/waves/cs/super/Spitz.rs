#%
integer n1, n2, esize
from par:	integer n1=94, n2=19, esize=4
allocate:	real data(n1,n2)

subroutine doit( n1,n2, data)
integer n1,n2, i1,i2, j1,j2,putch,ierr
real data( n1,n2)
ierr= putch('label1','s', 'time')
ierr= putch('label2','s', 'space')
call null( data, n1*n2)
do i2=1,n2 {
	i1 = 65 + 2 * i2 - 35
	data(i1,i2) = data(i1,i2) + 1.
	i1 = 105 - 3 * i2 - 35
	data(i1,i2) = data(i1,i2) - 1.
	}
call hclose()
call srite('out', data, 4*n1*n2 )
return; end
