# test fourier transform programs
implicit complex(c)
dimension x(10),cx(8),cy(8),cw(8)
data cx/8*(0.,0.)/
data cw/8*(0.,0.)/
data cy/8*(0.,0.)/

cy(1) = 2.
cy(2) = 1.

# test fft
lx = 8
call fft( lx, cy,  1., 1.)
call fft( lx, cy, -1., 1./lx)
write(6,100)cy
100 format('fft: You should see 2+Z',/(2f12.6))

# try convolution theorem
cx(1) = 2.
cx(2) = 1.
cw(2) = 1.
cw(3) = -1.

call fft( lx, cx, 1., 1.)
call fft( lx, cw, 1., 1.)
do i = 1,lx
	cx(i) = cx(i)*cw(i)
call fft( lx, cx, -1., 1./lx)
do i=1,lx
	x(i) = cx(i)
write(6,400)(x(i),i = 1,8)
400 format('Conv theorem: See (0,2,-1,-1,0,0,0,0)',/(8f8.3))
call exit(0)
end
