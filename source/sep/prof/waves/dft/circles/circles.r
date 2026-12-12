integer outfd, output, fetch, getch
real x1,x2, y1,y2, x3, y3
integer eval, junk
#character out(30)
call initpar()
outfd = output()
call vpfilep( outfd)
call hclose()
	x1=1.;	x2= 6.;	  x3=11
y1=9.4
y2=7.
y3=3.

call vpcolor(5)
call vptext( x1,    y2, 12, 0, 'even' )
call vptext( x1,    y3, 12, 0, 'odd'  )
call vptext( x2-.6, y1, 12, 0, 'nyq=1')
call vptext( x3-.6, y1, 12, 0, 'nyq=0')

eval = 0
junk =  fetch('eval','i',eval)

call circles( eval, x2,y2, 0, 8 )
call circles( eval, x3,y2, 1, 8 )
call circles( eval, x2,y3, 0, 7 )
call circles( eval, x3,y3, 1, 7 )

if( eval == 1 ) {
	call vpcolor(5)
	call vptext( x2-1.0, y2, 10, 0, 'standard' )
	call vptext( x2-.8 , y3, 10, 0, 'risky o'  )
	call vptext( x3-.8 , y2, 10, 0, 'risky e')
	call vptext( x3-.5 , y3, 10, 0, 'best')
	}

call vpendplot ();  call exit(0);  end

subroutine circles( eval, x0, y0, nyq, n)
#implicit character (a-z)
real radius, theta, x,y, radian, x0,y0, dx, dy
integer nyq, n, iang, eval
if( eval == 0 )
	radius = 1.5
else
	radius = 1.7
dx=.1; dy=.1
call vpcolor(6)
call vppenup ()
#for( theta=0; theta <=360.; theta = theta + 1.) {
theta=0
while( theta <=360.) {
	radian = 2.* 3.14159265 * theta/360.
	x = x0+ radius * cos( radian)
	y = y0+ radius * sin( radian)
	call vppendn( x,y)
	theta = theta + 1.
	}

call vpcolor(7)
#for( iang=0; iang < n; iang = iang + 1 ) {
iang=0
while( iang < n) {
	radian = -3.14159265 + (2.* 3.14159265 * (iang + .5*nyq) )/ n
	x = x0+ radius * cos( radian)
	y = y0+ radius * sin( radian)
	call vpmove(x-dx,y-dy)
	call vpdraw(x+dx,y-dy)
	call vpdraw(x+dx,y+dy)
	call vpdraw(x-dx,y+dy)
	call vpdraw(x-dx,y-dy)
	iang = iang + 1
	}
if( eval == 0 ) {
	call vpcolor(7)
	call vpmove(x0,            y0+1.2*radius)
	call vpdraw(x0,            y0-1.2*radius)
	call vpmove(x0+1.2*radius, y0)
	call vpdraw(x0-1.2*radius, y0)
	}
return; end

