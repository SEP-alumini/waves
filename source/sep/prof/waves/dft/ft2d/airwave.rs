#% Test case for two-dimensional Fourier Transformation

subroutine doit()
integer it,nt,ix,nx
complex cp(64,64), cwork(64)
real b(4)
integer nb, i
nb=4
b(1) = 1.
b(2) = 3.
b(3) = 3.
b(4) = 1.
nx = 64;	nt = 64;
to history: integer n1:nt,n2:nx,esize:8
call putch('label1','s','time')
call putch('label2','s','space')
call hclose()
do it=1,nt
	do ix=1,nx
		cp(it,ix)=0.
do ix=33,64{
	do i=1,4 {
		it = (ix-32)*2 + i-1
		if( 0 < it && it <= nt)
			cp(it,ix) = b(i)
		}}
do ix =1,32{
	do i=1,4 {
		it = (32-ix)*2 + i-1
		if( 0 < it && it <= nt)
			cp(it,ix) = b(i)
		}}
do ix=1,nx
	call srite( 'out', cp(1,ix), 8*nt )
call exit(0);	end
