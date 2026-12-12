########################################################################
#
# 	Testing program for 2-D fft
#%
integer n1

subroutine blah()
integer nt,nx,it,ix
real t0,dt,x0,dx
real w0,dw,k0,dk
real sig1,sig2
real rp(128,64)
complex cp(128,64)

sig1=0.;	call fetch('sig1','f',sig1)
sig2=0.;	call fetch('sig2','f',sig2)
nt = 128;	call fetch('n1','i',nt);	call putch('n1','i',nt);
nx = 64;	call fetch('n2','i',nx);	call putch('n2','i',nx);
dt = 0.008;	call fetch('d1','f',dt)
t0 = 0.5;	call fetch('o1','f',t0)
dx = 0.05;	call fetch('d2','f',dx)
x0 = 3.0;	call fetch('o2','f',x0)

sig1=0.;	call fetch('sig1','f',sig1)
sig2=0.;	call fetch('sig2','f',sig2)

if(sig1 == 0.) {
	call putch('d1','f',dt);	
	call putch('o1','f',t0);
	}
else {
	dw = 1./(nt*dt);	call putch('d1','f',dw);	
	w0 = -1./(2.*dt);	call putch('o1','f',w0);
	}
if(sig2 == 0.) {
	call putch('d2','f',dx);
	call putch('o2','f',x0);
	}
else {
	dk = 1./(nx*dx);	call putch('d2','f',dk);
	k0 = -1./(2.*dx);	call putch('o2','f',k0);
	}

call sreed( 'in', rp, nt*nx*4 )			#read in data

call hclose()

do ix=1,nx
        do it=1,nt
                cp(it,ix)=cmplx(rp(it,ix),0.)	#copy to complex array

#modify following lines to generate new data

if(sig1 != 0.)
	call ft1axis(0,sig1,nt,nx,cp)		#FFT along time axis
if(sig2 != 0.)
	call ft2axis(0,sig2,nt,nx,cp)		#FFT along spatial axis

do ix=1,nx
        do it=1,nt
                rp(it,ix)=real(cp(it,ix))
call srite( 'out', rp, nt*nx*4 )			#write out data

call exit(0);         end
