# test fourier transform programs
integer ix, nx
complex cy(8)
nx = 8
do ix= 1, nx
	cy(ix) = 0
cy(1) = 2.
cy(2) = 1.

call fftu(  1., nx, cy)
call fftu( -1., nx, cy)
write(6,100) cy
100 format('fftu: You should see 2+Z',/(2f12.6))

call exit(0)
end
