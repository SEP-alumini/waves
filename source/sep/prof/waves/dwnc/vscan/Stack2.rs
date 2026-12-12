# Stack2 -- nearest neighbor Stack with weighting function
#
# <in.H  Stack  slowfit=slowfit.H  n3=1 > out.H
#
#	slowfit.H  =	slowness(n1)  or  slowness(n1,n3)
#			
#	conjugate not coded yet.
#
#	NEVER TESTED
#
# keyword Stack
# JFC
#%
integer n1, n2, n3, esize
from history:	integer n1, n2, n3=1, esize
if (esize !=4)	call erexit('esize != 4')
allocate:	real data(n1,n2), modl(n1), slow(n1)
allocate:	real wtx(n1,n2), wz(n1)

subroutine dumb( n1,n2,n3, data, modl, slow, wtx,wz)
integer	i1,i2,i3, n1,n2,n3
real	data(n1,n2), modl(n1), slow(n1), o1,d1,o2,d2,o3,d3, x, x0
real	 wtx(n1,n2),   wz(n1)
real	tp, slope0, slopep
integer CDPtype, n2vel
from history:	real o1,d1, o2,d2, o3,d3
from history:	integer CDPtype=1
call putch( 'n3','i', 1)
call putch( 'n2','i',n3)
call putch( 'o2','f',o3)
call putch( 'd2','f',d3)
call putch('label2','s','midpoint,km')
i1 = auxpar('n2','i', n2vel, 'slowfit')
if     ( n2vel == n3 )  call putlin('one velocity for each midpoint')
else if( n2vel == 1  )  call putlin('one velocity for whole line')
else			call erexit('velocity_n2 != data_n3')
from par:	real	tp=.150, slope0=1./1.45, slopep=slope0
call hclose()

if(         n2vel != n3 )	call sreed( 'slowfit', slow, 4*n1)

do i3= 1, n3 {
	if( n2vel == n3 )	call sreed( 'slowfit', slow, 4*n1)
	call sreed( 'in', data, 4*n1*n2)
	x0 = o2 + (d2/CDPtype)*((i3-1)-((i3-1)/CDPtype)*CDPtype)

	call waiter( tp, slope0,slopep, o1,d1, x0,d2,slow, wtx,n1,n2, wz)

	call stack2(  1,  0, slow,      o1,d1, x0,d2,wtx,n1,n2, wz, modl, data)

	call srite('out', modl, 4*n1) 
	}
return;	end

