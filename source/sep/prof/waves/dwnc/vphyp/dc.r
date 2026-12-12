integer j
real dx,width,dt
wide=1.4
call initpar()
call vpfile ('junk.v')

#call vpuclip ( -wide-dx/2 ,H-tmax-dt/2+.5, wide+dx/2, H+.05)

do j=0,3 {
	call vpuorig ( -.5-wide - 2.3*wide * j, 0.)
	call doit( wide,j)
	}

call vpendplot (); call exit(0); end


subroutine doit(wide, panel)
real v,t,z,sqrt,x,H,dt, tmax, wide,dx,dy
integer	labelsize, iz, panel
labelsize = 7
H=7.			# height of top of frame
v=1.;	dx=.04;	dt=.4;	tmax=8.; dy=.3
tmax=4.
v= 1.3 * wide/tmax
call vpfat ( 6)
call vpumove (-wide,H-0.); 	call vpudraw (wide,H-0)
call vpumove (0,H-0.);		call vpudraw (0.,H-tmax)
call vpfat ( 3)
call vputext( wide-.3, H-       0.4, labelsize, 0, 'x')	
call vputext(     0.15,H- tmax+.03 , labelsize, 0, 't')	
if( panel == 0)
call vputext( -wide+.1, H+       0.4, labelsize, 0, 'at z0 (beach)')	
if( panel == 1)
call vputext( -wide+.1, H+       0.4, labelsize, 0, 'at z1')	
if( panel == 2)
call vputext( -wide+.1, H+       0.4, labelsize, 0, 'at z2')	
if( panel == 3)
call vputext( -wide+.1, H+       0.4, labelsize, 0, 'at z3 (barrier)')	

	iz = 3 - panel
	z    = .22 * iz * tmax
	call vppenup ()
	#for( x=-wide+dx/2.; x<wide; x=x+dx) {
	x=-wide+dx/2.
	while( x<wide ) {
		t = sqrt(z**2+ (x/v)**2 )
		if( t< sqrt(2.)*z)
			if( t< tmax)
				call vpupendn (x, H-t)
		x=x+dx
		}
return; end

