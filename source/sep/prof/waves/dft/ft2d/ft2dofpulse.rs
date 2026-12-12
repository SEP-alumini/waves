#%  Test case for two-dimensional Fourier Transformation
integer esize, it,nt,ix,nx;	complex cp(64,64)
nx = 64;	nt = 64;	esize = 8
to history:	integer esize, n1:nt, n2:nx
call putch('label1','s','time') 
call putch('label2','s','space')
call hclose()
do it=1,nt {  do ix=1,nx {  cp(it,ix)=0.}}
cp(16,3)=1.;  cp(16,4)=4.;  cp(16,5)=6.;  cp(16,6)=4.;  cp(16,7)=1.
cp(17,3)=1.;  cp(17,4)=4.;  cp(17,5)=6.;  cp(17,6)=4.;  cp(17,7)=1.
call srite( 'out', cp, nt*nx*esize)
call exit(0);	end
