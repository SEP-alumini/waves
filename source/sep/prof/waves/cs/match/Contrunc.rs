# <in.H Contrunc filter=  [conj=0 lag=0] > out.H
#%
integer n1,n2,n3
from history:	integer n1, n2, n3
allocate:	real xx(n1), filter(n1), yy(n1)

subroutine doit( n1, n2, n3, xx,filter,yy)
integer i1,n1,i2,n2,i3,n3, nf, conj, lag
real xx(n1), yy(n1), filter(n1)
from aux: filter integer n1:nf
from par:	integer conj=0, lag=1
call sreed( 'filter', filter, 4*nf)
call hclose()
do i3=1,n3 {
do i2=1,n2 {
	if( conj == 0 ) {
		call sreed('in', xx,4*n1)
		call contrunc( conj, 0, lag, nf,filter, n1,xx,   n1,yy)
		call srite('out', yy, 4*n1)
		}
	else {
		call sreed('in', yy,4*n1)
		call contrunc( conj, 0, lag, nf,filter, n1,xx,  n1,yy)
		call srite('out', xx, 4*n1)
		}
	}}
return; end
