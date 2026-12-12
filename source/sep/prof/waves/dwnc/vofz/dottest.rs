#
#%
integer n1,n2
from par:	integer n1=32, n2=16
allocate:	complex data(n1,n2),modl(n1,n2)
allocate:	complex dcop(n1,n2),mcop(n1,n2)
allocate:	complex dhat(n1,n2),mhat(n1,n2)
allocate:	real      vv(n1)

subroutine doit( n1,n2,vv,data,modl,dcop,mcop,dhat,mhat)
integer n1,n2,i1,i2, iseed, nn
real rand01, vv(n1)
complex data(n1,n2),modl(n1,n2)
complex dcop(n1,n2),mcop(n1,n2)
complex dhat(n1,n2),mhat(n1,n2)
complex dotd, dotm
real	vv(n1)
do i1= 1, n1
	vv(i1) = 1. + (3.*(i1-1))/n1
iseed = 1992
nn = n1 * n2 * 2
do i1=1,n1
do i2=1,n2 {
	data(i1,i2) = rand01(iseed)
	modl(i1,i2) = rand01(iseed)
	data(i1,i2) = cmplx( rand01(iseed), rand01(iseed) )
	modl(i1,i2) = cmplx( rand01(iseed), rand01(iseed) )
	dcop(i1,i2) = data(i1,i2)
	mcop(i1,i2) = modl(i1,i2)
	}
call gazconj(  0, 1.,1.,vv, n1,n2, modl, dhat ); call copy( nn, mcop,modl)
call gazconj(  1, 1.,1.,vv, n1,n2, mhat, data ); call copy( nn, dcop,data)
dotd = 0
dotm = 0
do i1=1,n1
do i2=1,n2 {
	dotd = dotd + conjg( dhat(i1,i2)) * data(i1,i2)
	dotm = dotm + conjg( modl(i1,i2)) * mhat(i1,i2)
	}
write(0, 10) real(dotd),aimag(dotd)
write(0, 10) real(dotm),aimag(dotm)
10 format( 2f20.8)
return; end
