program Gazdag
  ! Gazadj -- Gazdag modeling and migration
  !
  ! <in.H  Gazadj  adj=1 v0=1.5 alpha=.5 [slowfit=slowfit.H] n3=1 > out.H
  !
  !	adj=1	    	migration, i.e. data processing.
  !
  !	v0=1.5		velocity at surface.
  !	alpha 		vinterval(z) = v0 + alpha *z
  !       slowfit.H =   	slowness(n1)  or  slowness(n1,n3)
  !	
  ! keyword Phase Gazdag
  ! JFC
  !%
  use sep
  use fft
  use phase_shift
  use vint2rms

  implicit none
  integer                                :: n1, n2, n3, m1,m2, adj, i1,i2,i3, n2vel
  logical                                :: isvelfile, ladj
  complex, dimension (:,:), allocatable  :: datc, modc
  real,    dimension (:,:), allocatable  :: data, modl
  real,    dimension (:),   allocatable  :: slow, vrms
  real,    dimension (:),   pointer      :: vint
  real                                   :: o1, d1, o2, d2, v0, alpha, t

  call sep_init ()
  call from_history (n1, n2)
  call from_history ("n3",n3,1)

  m1= pad2( n1)
  m2= pad2( n2)

  call from_par ("adj", adj, 1); ladj = (adj == 1) 
  call from_history ("o1", o1) ; call from_history ("d1", d1)
  call from_history ("o2", o2) ; call from_history ("d2", d2)

  allocate (slow (n1), vrms (n1), vint (n1))

  isvelfile = exist_file ("slowfit")
  if (isvelfile) then
     call from_aux  ("slowfit", "n2", n2vel)
     call to_history ("n2vel", n2vel)
     if     ( n2vel == n3 )  then
        call putlin('one velocity for each offset?')
     else if( n2vel == n2 )  then
        call putlin('one velocity for each midpoint')
        call erexit('I cannot do v(x).')
     else if( n2vel == 1  )  then
        call putlin('one velocity for whole line')
     else                    
        call erexit('velocity_n2 != data_n[23]')
     end if
  else 
     call putlin('Analytical v(z)')
     call from_par ("v0", v0, 1.5)
     call from_par ("alpha", alpha, .5)
     do i1= 1, n1  
        t = o1+(i1-1)*d1 + d1/2.
        if (alpha*t /= 0.) then
           slow(i1) = 1./( v0 * sqrt( (exp(alpha*t)-1.)/(alpha*t) ) )
        else
           slow(i1) = 1./ v0
        end if
     end do
  end if
  call sep_close()

  allocate (data(n1,n2), modl(n1,n2))
  allocate (datc(m1,m2), modc(m1,m2))
  modc = cmplx (0.,0.);  datc = cmplx (0.,0.)

  if (isvelfile .and. (n2vel /= n3)) call sep_read (slow, file="slowfit")
  call phase_init (d1, d2, d1, vel=vint)
  call vint2rms_init (n1, d1, 1.4) 
  do i3= 1, n3 					! Loop over offsets?
     if (isvelfile .and. (n2vel == n3)) call sep_read (slow, file="slowfit")
     vrms = 1./ min (1./1.5, max (1./7.0, slow))
     call vint2rms_apply (.true., vint, vrms)

     if (ladj) then
	call sep_read (data)
        datc (:n1,:n2) = data
     else
        call sep_read (modl)
        modc (:n1,:n2) = modl
     end if

     call phase_apply (ladj, modc, datc)

     if (ladj) then
        modl = modc (:n1,:n2)
        call sep_write (modl) 
     else
        data = datc (:n1,:n2)
        call sep_write (data) 
     end if
  end do
  call vint2rms_close ()

  deallocate (data, modl, datc, modc, vrms, slow, vint)
  call exit (0)
end program Gazdag





