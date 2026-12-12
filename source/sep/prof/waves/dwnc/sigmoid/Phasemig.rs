# <in.H  Phasemig  > out.H
#
# JFC
#%
integer n1, n2, n3, esize, m1,m2, pad2
from history:	integer n1, n2, n3, esize
m1 = pad2(n1)
m2 = pad2(n2)
if (esize !=4)	call erexit('esize != 4')
allocate:	real     modl(n1,n2),  data(n1,n2)
allocate:	complex cmodl(m1,m2), cdata(m1,m2)

subroutine dumb( n1,n2, m1,m2, modl, data, cmodl, cdata)
integer	i1,i2, n1,n2, m1,m2
real	 modl(n1,n2),  data(n1,n2), o1,d1,o2,d2, v0
complex cmodl(m1,m2), cdata(m1,m2)
from history:	real o1=0., d1, o2=0., d2
from par:	real v0=1.5
call hclose()	# no more putch
call null( cdata, 2*m1*m2)
call sreed(  'in', data, 4*n1*n2)
do i1= 1, n1
do i2= 1, n2
	cdata(i1,i2) = data(i1,i2)

call phasemig( cdata, m1,m2, d1,d2, cmodl, m1,d1, v0)

do i1= 1, n1
do i2= 1, n2
	modl(i1,i2) = cmodl(i1,i2)

call srite( 'out', modl, 4*n1*n2) 
return;	end
