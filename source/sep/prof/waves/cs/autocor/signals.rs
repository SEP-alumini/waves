# make some signals
#%
subroutine goodie()
real xx(128,40), rand01, pi, arg
integer i1,i2, n1,n2, iseed, isep
pi = 3.14159265
n1=128
isep = (3*n1)/16
do i1=1,n1 {
do i2=1,40 {
		xx(i1,i2) = 0.
		}}
i2 = 0

i2= i2+1		# cosine
do i1=1,n1 {
	xx(i1,i2) = cos( 2*pi* 6 *(i1-1.)/n1)
	}

i2= i2+1		# sinc
do i1=1,n1
	xx(i1,i2) = sin( 12*pi *(i1-.001-n1/2)/n1) /( 12*pi *(i1-.001-n1/2)/n1)

i2= i2+1		# wide box
do i1= n1/8+1, n1/8+isep
	xx(i1,i2) = 1.

i2= i2+1		# narrow box
do i1= n1/8+1, n1/8+n1/16
	xx(i1,i2) = 1.

i2= i2+1		# twin
	xx(1     ,i2) = 1.
	xx(1+isep,i2) = 1.

i2= i2+1		# double box
do i1= 1, n1/16	 {
	xx(i1,     i2) = 1.
	xx(i1+isep,i2) = 1.
	}

i2= i2+1		# comb
do i1= 1, n1/2, 4
	xx(i1,i2) = 1.

i2= i2+1		# comb
do i1= 1, n1/4, 4
	xx(i1,i2) = 1.

i2= i2+1		# comb
do i1= 1, n1/2, 8
	xx(i1,i2) = 1.

i2= i2+1		# comb
do i1= 1, n1/4, 8
	xx(i1,i2) = 1.

i2= i2+1		# comb
do i1= 1, n1, 32
	xx(i1,i2) = 1.

i2= i2+1		# exponent
do i1=n1/4,n1
	xx(i1,i2) = exp( - (8. * i1)/n1 ) 

i2= i2+1		# gaussian
do i1=1,n1
	xx(i1,i2) = exp( - (8. * (2.*i1-n1)/n1 ) * (8. * (2.*i1-n1)/n1 ) )

i2= i2+1		# white
iseed = 1990
do i1= 1, n1
	xx(i1,i2) = 2. * rand01(iseed) - 1.

i2= i2+1		# colored
do i1= 1, n1
	xx(i1,i2) = 2. * rand01(iseed) - 1.
call triangle( 3, 1, n1, xx(1,i2),xx(1,i2))


n2 = i2
call putch('esize','i',4)
call putch( 'n1', 'i', n1)
call putch( 'n2', 'i', n2)
call putch( 'n3', 'i', 1)
call hclose()
call srite( 'out', xx, 4*n1*n2)
call exit(0)
end
