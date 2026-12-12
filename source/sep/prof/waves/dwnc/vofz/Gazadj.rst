# Gazadj -- Gazdag modeling and migration
#
# <in.H  Gazadj  adj=1 v0=1.5 alpha=.5 [slowfit=slowfit.H] n3=1 > out.H
#
#	adj=1	    	migration, i.e. data processing.
#
#	v0=1.5		velocity at surface.
#	alpha 		vinterval(z) = v0 + alpha *z
#       slowfit.H =   	slowness(n1)  or  slowness(n1,n3)
#	
# keyword Phase Gazdag
# JFC
#%
integer n1, n2, n3, esize, pad2, m1,m2
from history:	integer n1, n2, n3=1, esize
if (esize !=4)	call erexit('esize != 4')
m1= pad2( n1)
m2= pad2( n2)
allocate:	real	data(n1,n2), modl(n1,n2), slow(n1), vrms(n1), vint(n1)
allocate:	complex datc(m1,m2), modc(m1,m2)

subroutine dumb( n1,n2,n3, data, modl, m1,m2, datc, modc,slow, vrms, vint)
integer	adj, i1,i2,i3, n1,n2,n3, m1,m2
integer isvelfile, n2vel,auxpar
complex datc(m1,m2), modc(m1,m2)
real	data(n1,n2), modl(n1,n2), o1,d1,o2,d2, v0, alpha, t
real	slow(n1), vrms(n1), vint(n1)
character*80 filename
from par:	integer adj=1
from history:	real	o1,d1, o2,d2

isvelfile = getch('slowfit','s',filename)
if( isvelfile > 0 ) {
	i1=  auxpar('n2'   ,'i', n2vel, 'slowfit')
	call putch( 'n2vel','i', n2vel)
	if     ( n2vel == n3 )  call putlin('one velocity for each offset?')
	else if( n2vel == n2 )  call putlin('one velocity for each midpoint')
	else if( n2vel == 1  )  call putlin('one velocity for whole line')
	else                    call erexit('velocity_n2 != data_n[23]')
	if(     n2vel == n2 ) 	call erexit('I cannot do v(x).')
	}
else {
	call putlin('Analytical v(z)')
	from par:	real 	v0=1.5, alpha=.5
	do i1= 1, n1  { t = o1+(i1-1)*d1 + d1/2.
		if( alpha*t != 0. )
		      slow(i1) = 1./( v0 * sqrt( (exp(alpha*t)-1.)/(alpha*t) ) )
		else
		      slow(i1) = 1./ v0
		}
	}

call hclose()

if( isvelfile>0  )
	if( n2vel != n3 )
		call sreed( 'slowfit', slow, 4*n1)

do i3= 1, n3 {					# Loop over offsets?
	if( isvelfile>0  )
		if( n2vel == n3 )
			call sreed( 'slowfit', slow, 4*n1)

	do i1= 1, n1
		vrms(i1) = 1./ amin1( 1./1.5, amax1(1./7.0, slow(i1)))
	call vint2rms(  1, 1.4, d1, vint, n1,  vrms )

	if( adj == 0) {
		call sreed( 'in', modl, 4*n1*n2)
		do i1= 1, n1
		do i2= 1, n2
			modc(i1,i2) = modl(i1,i2)
		}
	else	{
		call sreed( 'in', data, 4*n1*n2)
		do i1= 1, n1
		do i2= 1, n2
			datc(i1,i2) = data(i1,i2)
		}

	call gazadj( adj, d1,d2, vint,m1,m2, modc, datc )

	if( adj == 0) {
		do i1= 1, n1
		do i2= 1, n2
			data(i1,i2) = datc(i1,i2)
		call srite('out', data, 4*n1*n2) 
		}
	else	{
		do i1= 1, n1
		do i2= 1, n2
			modl(i1,i2) = modc(i1,i2)
		call srite('out', modl, 4*n1*n2) 
		}
	}
return;	end

