# Multiply by a comb function, teeth at 0, jump, somewhere..
# <in.H Comb n2=2 > out.H
#% 
integer esize, n1,n2
from either:	integer esize, n1, n2=1
call putch( 'n2','i',n2)
if( esize != 4) call erexit('Comb: esize')
allocate:	real xx(n1), yy(n1)

subroutine goodie( n1,n2, xx, yy)
integer i1,n1, i2,n2, jump
real xx(n1), yy(n1)
call hclose()
call sreed( 'in', xx, 4*n1)
do i2=1,n2 {
	jump = 2**(i2-1)
	jump = 2**(n2-i2)
	do i1=1,n1
		yy(i1) = xx(i1) * jump
	do i1=1,n1
		if( jump*((i1-1)/jump)  != i1-1 )
			yy(i1) = 0.
	call srite('out', yy, 4*n1)
	}
return; end
