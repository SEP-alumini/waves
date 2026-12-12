implicit character (a-z)
integer outfd, output, fetch, getch
character out(30)
call initpar()
outfd = output()
call vpfilep( outfd)
call hclose()
#call vpuorig (-2.,-2.)
call vpuorig ( -.1, -.1)
call mkplan(.9)
call vpendplot ();  call exit(0);  end

subroutine mkplan( rho)
integer i, n
real sqrt, xmin,xmax, ymin, ymax, top, d,rho
top= 10
xmin=0
ymin=0
xmax = 13
ymax = 3
d = 2

call vpcolor (4)
#axes
call vpfat(7)
call vpumove( xmin, top-  0.);  call vpudraw( xmax, top-  0.)
call vpumove( 0.,   top-ymin);  call vpudraw( 0.,   top-ymax)
call vpfat(3)


# rays
call vpcolor (7)
call vpumove( xmin,           top-ymin)
call vpudraw( xmin+d,         top-( ymin+d ))	# diagonal down
call vpudraw( xmin+d+d+d+d+d, top-( ymin+d ))	# along bed

call arrow(
	xmin+d+d+d  , top-(ymin+d) , _
	xmin+d+d+d+d, top-(ymin  ) )

call arrow(
	xmin+d+d+d+d  , top-(ymin+d) , _
	xmin+d+d+d+d+d, top-(ymin  ) )

call arrow(
	xmin+d+d+d+d+d  , top-(ymin+d) , _
	xmin+d+d+d+d+d+d, top-(ymin  ) )

#call vppenup()
#call vpupendn( 1.+re, im)
return; end



subroutine arrow( x1, y1, x2, y2)
real x1, y1, x2, y2;
real dx, dy, r, backx, backy, perpx, perpy, tipx, tipy, noise;
integer i, n
n=200
dx = x2 - x1;
dy = y2 - y1;
r = sqrt( dx*dx + dy*dy );
#if( r < 20)  r = 20;
if( r < .5)  r = .5;

backx = -.40 * dx / r;
backy = -.40 * dy / r;
perpx =  .14 * dy / r;
perpy = -.14 * dx / r;

call vpumove( x1, y1 )
noise = 1/600.
do i=1, n {
	call vpudraw( x1 + (i*(x2-x1))/n+ noise, y1 + (i*(y2-y1))/n + noise)
	noise = -noise
	}

tipx = x2 + backx + perpx;
tipy = y2 + backy + perpy;
call vpumove( x2, y2 );		call vpudraw( tipx, tipy);
tipx = x2 + backx - perpx;
tipy = y2 + backy - perpy;
call vpumove( x2, y2 );		call vpudraw( tipx, tipy);
return;	end
