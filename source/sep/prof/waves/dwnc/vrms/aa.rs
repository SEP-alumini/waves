#	Generate a vplot file that draws figure for derivation of
#	Vrms for stratified earth
#	Author: Jim Black
#	vrms.x par=parafile.p out=file.v 
#
# FILES:
#	INPUT:	
#	OUTPUT:
#		stdout:	vplot file
#		
# PARAMETERS:
#	FROM INPUT:
#	FROM PAR:
#		xll,yll,xur,yur the true coordinates of the vplot
#		plotcol=6 	color of plot
#		plotfat=1	fat of plot
#		pad=1		=0 no pad; =1 pad
#		polarity=1	1 or -1
#		wantframe=1	=0 no frame; =1 frame
#
# NOTE:
#% end of self doc
#
#-------------
# keyword: vrms geometry
#-------------

integer narray

from par:	integer narray=3

allocate:	real sn(narray),cs(narray),vv(narray),dz(narray)

subroutine submain(narray,sn,cs,vv,dz)

integer narray
integer plotcol,plotfat,polarity,pad,fat
integer wantframe
integer outfd, output
integer ilay
real xll,yll,xur,yur
real xmin,zmin,xmax,zmax
real xcenter,zcenter,xscale,zscale
real v1,v2,v3,dz1,dz2,dz3
real zbottom,theta3
real h,t,x,z,x1,z1,xtxt,ztxt
real sn(narray),cs(narray),vv(narray),dz(narray)
character*50 out
character*80 title

# PARAMETERS
#    INPUT 
	from par:	integer plotcol=6,plotfat=1,polarity=1,pad=1
	from par:	integer wantframe=0
	from par:	real xll=1.705,yll=1.37,xur=11.945,yur=8.87
	from par:	real theta3=20.,dz1=1.0,dz2=2.0,dz3=1.5
	from par:	real v1=1.5,v2=2.0,v3=2.5

#    OUTPUT

# CHECK

# FILES
#   INPUT

#   OUTPUT
	outfd = output()
	if(getch('out','s',out) == 0)
	   call vpfilep(outfd)
	else
	   call vpfile(out)

	call hclose()

# CALCULATION 
	#set parameters
	vv(1)=v1; vv(2)=v2; vv(3)=v3
	dz(1)=dz1; dz(2)=dz2; dz(3)=dz3
	zbottom = 0.
# precompute quantities related to vplot scales
	do ilay = 1,3 {
	  zbottom = zbottom + dz(ilay)
	}
	theta3 = theta3*4.*atan(1.)/180.
	sn(3)=sin(theta3)
	h=0; t=0
	do ilay=3,1,-1 {
	  if(ilay != 3)  sn(ilay) = sn(ilay+1)*vv(ilay)/vv(ilay+1)
	  cs(ilay) = sqrt(1 - sn(ilay)*sn(ilay))
	  h = h + dz(ilay)*sn(ilay)/cs(ilay)
	  t = t + 2*dz(ilay)/cs(ilay)/vv(ilay)
	}

	xmin = amin1(-2.,-h - 0.1*zbottom)
	zmin = -0.1 * zbottom
	xmax = amax1(2.,h + 0.1*zbottom)
	zmax = amax1(3.,1.1*zbottom)
	xcenter=0.5*(xmin+xmax)
	zcenter=0.5*(zmin+zmax)

# set vplot scales
	call vporig(xll,yur)
	call vpuorig(xmin,zmin)
        xscale = (xur-xll)/(xmax-xmin)
        zscale = -(yur-yll)/(zmax-zmin)
	call vpscale(xscale,zscale)

# draw flat reflectors
	call vpcolor(plotcol)
	call vpfat(plotfat)
	z=0.
	do ilay=1,3 {
	  x = xmin
	  z = z + dz(ilay)
	  call vpumove(x,z)
	  x = xmax
	  call vpudraw(x,z)
	}
# draw vertical zero-offset ray
	call vpcolor(7)
	x=0.
	z=0.
	call vpumove(x,z)
	z=zbottom
	call vpudraw(x,z)

# draw ray paths from bottom reflector to geophone
	call vpcolor(2)
	x=0; z=zbottom
	do ilay=3,1,-1 {
	  if(ilay != 1) {
	    call vpumove(x,z)
	    x = x + dz(ilay)*sn(ilay)/cs(ilay)
	    z = z - dz(ilay)
	    call vpudraw(x,z)
	  }
	  else  {
	    x1 = x 
	    z1 = z 
	    x = x + dz(ilay)*sn(ilay)/cs(ilay)
	    z = z - dz(ilay)
	    call vpuarrow(x1,z1,x,z,0.02*zbottom)
	  }  
	}
# draw ray paths from source to bottom reflector
	call vpcolor(2)
	x=0; z=zbottom
	do ilay=3,1,-1 {
	  if(ilay != 3) {
	    call vpumove(x,z)
	    x = x - dz(ilay)*sn(ilay)/cs(ilay)
	    z = z - dz(ilay)
	    call vpudraw(x,z)
	  }
	  else {
	    x1 = x
	    z1 = z
	    x = x - dz(ilay)*sn(ilay)/cs(ilay)
	    z = z - dz(ilay)
	    call vpuarrow(x,z,x1,z1,0.02*zbottom)
	  }
	}
# draw surface
	call vpcolor(7)
	call vpfat(2*plotfat)
	x = xmin
	z = 0.
	call vpumove(x,z)
	x = xmax
	z = 0.
	call vpudraw(x,z)
# draw text
        call vpcolor(5)
        call vpfat(plotfat)
        call vptjust(2,3)
#							"R"
        x = 0.
        z = zbottom * 1.05
        call vputext(x,z,8,0,'R')
#							"S"
        x = -h
        z = 0.- zbottom *.05
        call vputext(x,z,8,0,'S')
#							"G"
        x = h
        z = 0. - zbottom *.05
        call vputext(x,z,8,0,'G')
#							"v_1"
        x = -h
        z = 0. + dz(1)/2.
        call vputext(x,z,8,0,'v\\s60 \\_1')
#							"v_2"
        z = z +  dz(1)/2. + dz(2)/2.
        call vputext(x,z,8,0,'v\\s60 \\_2')
#							"v_3"
        z = z +  dz(2)/2. + dz(3)/2.
        call vputext(x,z,8,0,'v\\s60 \\_3')
#							"2h"
	x = 0.
        z = 0. - zbottom *.05
        call vputext(x,z,8,0,'2h')
	x = 0. + 0.05*zbottom
	call vpumove(x,z)
	x1 = h - 0.05 * zbottom
	call vpuarrow(x,z,x1,z,-0.02*zbottom)
	x = 0. - 0.05*zbottom
	call vpumove(x,z)
	x1 = -h + 0.05 * zbottom
	call vpuarrow(x,z,x1,z,-0.02*zbottom)
	

#						Highlight the trigonometry
	call vpcolor(7)
	call vpfat(plotfat)
#						bottom of triangle
	z=zbottom-dz(3)
	x=dz(3)*sn(3)/cs(3)
	call vpumove(x,z)
	x1 = x + dz(2)*sn(2)/cs(2)
	z1 = z
	call vpudraw(x1,z1)
	xtxt = (x+x1)/2.
	ztxt = z + 0.05 * zbottom
	call vputext(xtxt,ztxt,8,0,'\\F9 D\\F3 x\\_\\s60 i')

#						vertical side of triangle
	x = x1
	z = z1 - dz(2)
	call vpumove(x1,z1)
	call vpudraw(x,z)
	xtxt = x + 0.05 * zbottom
	ztxt = (z+z1)/2.
	call vputext(xtxt,ztxt,8,0,'\\F9 D\\F3 z\\_\\s60 i')
	xtxt = x - sn(2)/cs(2)*dz(2)/8.
	ztxt = z + dz(2)/4.
	call vputext(xtxt,ztxt,8,0,'\\F9 q\\F3 \\s60 \\_i')

#						vertical side in tau space
	xtxt = 0. - 0.05*zbottom
	ztxt = z + dz(2)/2.
	title="\\F9 Dt\\F3 \\s60 \\_i\\^\\s100 v\\s60 \\_i\\^\\s100 \/2"
 	call vputext(xtxt,ztxt,8,90,title)


#						hypotenuse of triangle
	z1=zbottom-dz(3)
	x1=dz(3)*sn(3)/cs(3)
	call vpumove(x,z)
	call vpudraw(x1,z1)
	xtxt = (x+x1)/2. - 0.05 *zbottom
	ztxt = (z+z1)/2.
#	call vputext(xtxt,ztxt,8,60,'\\F9 D\\F3 z\\_\\s60 i')
	title="\\F9 D\\F3 t\\s60 \\_i\\^\\s100 v\\s60 \\_i\\^\\s100 \/2"
 	call vputext(xtxt,ztxt,8,60,title)

# draw a frame

	if(wantframe != 0.)
	{
	   call vpcolor(7)
	   call vpfat(1)
 	   call vpumove(xmin,zmin)
 	   call vpudraw(xmin,zmax)
 	   call vpudraw(xmax,zmax)
 	   call vpudraw(xmax,zmin)
 	   call vpudraw(xmin,zmin)
	}
	   
stop
end
