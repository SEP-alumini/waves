# delay an impulse.
#%
subroutine goodie()
real	pp(128), qq(128), time, sum, timedelay
complex cx(4096)
integer i1,i2, n1,n2
n1=32
#n2 = 5
from par:	integer n2=5
from par:	real timedelay=1.
call putch('esize','i',4)
call putch( 'n1', 'i', n1)
call putch( 'n2', 'i', n2)
call putch( 'n3', 'i', 1)
do i1= 1, n1
	pp(i1) = 0.
pp( n1/4) = 1.
do i2= 1, n2 {
	time = timedelay*(i2-1.) / (n2-1.)
	do i1= 1, n1
		cx(i1) = pp(i1)
	call ftlagslow( 1, time, 0., 1., n1, cx)
	do i1= 1, n1
		qq(i1) = cx(i1)
	sum = 0
	do i1= 1, n1
		sum = sum + abs( aimag( cx(i1)))
	call putch('imaginary','f',sum)
	call srite( 'out', qq, 4*n1)
	}
call hclose()		# no pipes allowed!
return
end
