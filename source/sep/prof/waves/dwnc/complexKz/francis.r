integer outfd, output, job, nfat, ntheta
real x,y, rads, theta, real, aimag, eps, k2
complex cs, cz
		nfat= 1; ntheta= 271
call initpar()
outfd = output()
call vpfilep (outfd)
call hclose()
			eps = .1;	k2 = .05
do job= 1,5 {
	call vpuorig ( -1.75-2.20*(job-1), -1.5 )
	call vpuclip (-1.,-1.,1.3,1.1)
	call vpfat (nfat)
	call vpumove (0.,-.9);  call vpudraw (0.,.9)
	call vpumove (-.5,0.);  call vpudraw (1.2,0.)
	call vputext( .1,  .9, 4,0, 'Im')
	call vputext( 1.05, -.2, 4,0, 'Re')
	if( job == 1) {
		call vputext( .1, -.7 , 4,0, '\F10 w=+p')
		call vputext( .1,  .6 , 4,0, '\F10 w=-p')
		call vputext( .1,  .05, 4,0, '\F10 w=0')
		}
	if( job == 2) {
		call vputext( .4, -.65, 4,0, '\F10 w=p/2')
		call vputext( .4,  .55, 4,0, '\F10 w=-p/2')
		call vputext( .1,  .05, 4,0, '\F10 w=0')
		}

	call vpfat (0)
	call vppenup()

	for( theta = -180.; theta<180.1; theta=theta + 360./ntheta )  {
#	theta = -180.
#	while( theta < 180.1 ) {
		rads = 2. * 3.14159265 * theta / 360.
		cz = cexp( cmplx(0.,rads) )
		cs = (1.+eps - cz )/2.
		if      ( job == 1) cs = cmplx( .05, .8*theta/180.)
		if      ( job == 2) cs = cs
		else if ( job == 3) cs = cs * cs
		else if ( job == 4) cs = cs*cs + k2
		else if ( job == 5) cs = csqrt( cs*cs + k2 )
		x = real(  cs ); y = aimag( cs )
		call vpupendn ( x, -y)
#		theta=theta + 360./ntheta
		}
	}
call vpendplot ()
call exit(0)
end
