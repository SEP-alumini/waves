# test fourier transform programs
implicit character(a-z)
implicit complex(c)
integer i, n1, nyq
real	t0,dt,f0,df, lag
complex	cx(9),cy(9),cw(9), ctt(9), cff(9), cdd(9)

# test fft
write( 6,100)
do n1=4,5 {
	call zero( 2*n1, cy);	cy(1) = 2.;   cy(2) = 1.
	do nyq=0,1 {
		call slowft( 0, 0, nyq, 0., 1., n1, cy, f0, df, n1, cff)
		call slowft( 1, 0, nyq, 0., 1., n1, cy, f0, df, n1, cff)
		write(6,101) nyq, (real(cy(i)), i=1,n1)
		#write(6,101) nyq, (aimag(cy(i)), i=1,n1)
		}
	}
100 format(/'inversion: You should see (2,1,0,0)')
101 format('nyq=',i1, 10f7.2)

# try convolution theorem
write(6,400)
do n1=5,6 {
	do nyq=0,1 {
		call zero( 2*n1, cx);	cx(1)=2.;  cx(2)=1.
		call zero( 2*n1, cw);	           cw(2)=1.;  cw(3)=-1.
		call slowft( 0, 0, nyq, 0., 1., n1, cx, f0, df, n1, cff)
		call slowft( 0, 0, nyq, 0., 1., n1, cw, f0, df, n1, ctt)
						do i = 1,n1
							cy(i) = cff(i) * ctt(i)
		call slowft( 1, 0, nyq, 0., 1., n1, cx, f0, df, n1, cy)
		write(6,401) nyq, (real(cx(i)),i = 1,n1)
		#write(6,401) nyq, (aimag(cx(i)),i = 1,n1)
		}
	}
400 format(/'Convolution theorem: Proportional to (0,2,-1,-1,0,0,0,0)')
401 format('nyq=',i1, 10f7.2)

# Try shift by frequency domain multiplication.
n1 = 7;	lag = 2.; t0 = 0.; dt = 1.
do i= 1, n1 {
	cx (i) = 10 + i
	}
write(6,500)(real(cx(i)),i=1,n1)
#write(6,500)(aimag(cx(i)),i=1,n1)
do n1 = 7, 6, -1 {
do nyq = 0, 1 {
		call copy( 2*n1, cx, ctt)
		call ftlagslow( nyq, lag, t0,dt, n1, ctt)
		write(6,501) n1, nyq,(real(ctt(i)),i = 1,n1)
#		write(6,501) n1, nyq,(aimag(ctt(i)),i = 1,n1)
	} }
500 format(/'Delay tests:'/'In            ',         10f7.1)
501 format( 'Out  n=',i1,' nyq=',i1, 10f7.1)

# Try time derivative by frequency domain multiplication.
n1= 9;	t0=0.;	dt=1.
#do i= 1, 1+n1/2
#	cx(i) = -1.
#do i=  1+n1/2, n1
#	cx(i) = 1.
do i= 1, n1
	cx(i) = 10.
cx( 1+ n1/2) =  12.
write(6,600)(real(cx(i)), i = 1,n1)
#write(6,600)(aimag(cx(i)), i = 1,n1)
do n1 = 9, 8, -1 {
do nyq = 0, 1 {
		call copy( 2*n1, cx, ctt)
		call ftderivslow( nyq, t0, dt, n1,   ctt, cdd)
		write(6,601) n1,nyq,(real (cdd (i)), i = 1,n1)
#		write(6,601) n1,nyq,(aimag(cdd (i)), i = 1,n1)
	} }
600 format(/'Derivative tests:',/'In            ',(10f6.1))
601 format( 'Out  n=',i1,' nyq=',i1,               10f6.1)
call exit(0)
end

