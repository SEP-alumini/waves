# make some signals
#%
integer n, n1, n2
from par: integer n=32
n1=n; n2=n
call goodie( n1, n2)

subroutine goodie(n1, n2)
real xx(n1,n2), pi, arg
integer i1,i2,n1,n2
pi2 = 3.14159265*2

do i1=1,n1 {
do i2=1,n2 {
	xx(i1,i2) = cos( ((i1-1)*(i2-1)*pi2) / n1)
	}}

call putch('esize','i',4)
call putch( 'n1', 'i', n1)
call putch( 'n2', 'i', n2)
call putch( 'n3', 'i', 1)
call hclose()
call srite( 'out', xx, 4*n1*n2)
call exit(0)
end

