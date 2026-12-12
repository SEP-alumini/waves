program Sag
  ! Output a model of points along a dipping layer in a v(z) model.
  !
  ! Sag nt=128 nx=128 tmax=4. xmax=4. delx=.5  dxdz=1. v0=1.5 alpha=0 > out.H
  !	delx is the horizontal separation of blips
  !	dxdz is the slope of the boundary with the blips on it.
  !	v(z) = v0 + alpha*z
  !
  ! keyword model dip
  !%
  use sep

  implicit none
  integer                            :: nt, nx, i1,i2, it,ix,iz
  real                               :: t,t0,dt, x,x0,dx, z,z0,dz,zmax, tmax,xmax,delx, dxdz,v0,alpha
  real, dimension (:,:), allocatable :: datr

  call sep_init ()
  call from_par ("nt", nt, 200)
  call from_par ("nx", nx, 200) 
  call to_history ("esize", 4)

  call from_par ("tmax", tmax, 4.)
  call from_par ("xmax", xmax, 4.)
  call from_par ("delx", delx, .5)
  call from_par ("dxdz", dxdz, 1.)
  call from_par ("v0", v0, 1.5)
  call from_par ("alpha", alpha, 0.)

  t0 = 0;		x0 = 0.
  dt = tmax / nt
  dx = xmax / nx

  call to_history ("n1",nt) ; call to_history ("o1",t0) ; call to_history ("d1",dt)
  call to_history ("n2",nx) ; call to_history ("o2",x0) ; call to_history ("d2",dx)
  call to_history ("label1","travel-time depth, sec")
  call to_history ("label2","kilometers")
  call sep_close ()

  allocate (datr(nt,nx)) ; datr = 0.

  x = delx/2
  do while (x <= xmax)
     z = x / dxdz
     if( alpha /= 0.) then
        t = 2. * alog( 1. + alpha * z / v0) / alpha
     else		 
        t = 2. * z / v0
     end if
     it = 1.5 + t/dt
     ix = 1.5 + x/dx
     if(ix < nx .and. it < nt) datr(it,ix) = datr(it,ix) + 1.
     x = x + delx
  end do

  call sep_write (datr) 
  call exit (0)
end program Sag

!	Notes about theory
!	v = v0 + alpha * z
!	t = 2 * \int_0^z dz/(v0+alpha*z)
!	t = 2 * log( 1 + alpha*z/v0 ) / alpha
!	exp(alpha*tmax/2.) = 1 + alpha * zmax/ v0
!	v0 * (exp( alpha * tmax/2.) - 1) /alpha =  zmax = dz * (nz+1)


