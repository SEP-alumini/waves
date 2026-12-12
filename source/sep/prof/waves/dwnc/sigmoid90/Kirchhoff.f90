program Kirchhoff
  ! Kirchhoff -- Kirchhoff modeling and migration
  !
  ! <in.H  Kirchhoff  adj=1 v0=1.5 [slowfit=slowfit.H] n3=1 halfdif=0 > out.H
  !
  !	adj=1	    	migration, i.e. data processing.
  !
  !	v0=1.5		velocity at surface.
  !	alpha=0		vinterval(z) = v0 + alpha *z
  !       slowfit.H =   	slowness(n1)  or  slowness(n1,n3)
  !	halfdif=0	Don't use sqrt(d/dt) after forward modeling.
  !	
  ! keyword Kirchhoff
  ! JFC
  !%
  use sep
  use kirchfast
  use halfdif

  implicit none
  integer                            :: n1, n2, n3, adj, i1,i2,i3, halfd, n2vel,auxpar, stat, pul
  logical                            :: conj, isvelfile, hd
  real, dimension (:,:), allocatable :: data, modl
  real, dimension (:),   allocatable :: slow, buff
  real, dimension (:),   pointer     :: vrms 
  real                               :: o1,d1,o2,d2, v0, alpha, t

  call sep_init ()
  call from_history (n1,n2)
  call from_history ("n3", n3, 1)

  call from_par ("adj", adj, 1) ; conj = (adj == 1)
  call from_par ("halfdif", halfd, 0) ; hd = (halfd > 0)
  call from_par ("pul", pul, 1)

  call from_history ("o1", o1) ; call from_history ("d1", d1)
  call from_history ("o2", o2) ; call from_history ("d2", d2)

  allocate (slow (n1), vrms (n1))
  if (hd) allocate (buff (n1))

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

  call halfdif_init(n1)

  if (isvelfile .and. (n2vel /= n3)) call sep_read (slow, file="slowfit")

  do i3= 1, n3 					! Loop over offsets?

     if (isvelfile .and. (n2vel == n3)) call sep_read (slow, file="slowfit")
     vrms = 1./ min (1./1.5, max (1./7.0, slow))
     call kirchfast_init (pul == 1, 1, d2, n2, o1, d1, n1, vel=vrms)

     if (conj) then
        if (hd) then
           do i2=1, n2
              call sep_read (buff)
              stat = halfdif_lop (.true., .false., data(:,i2), buff)
           end do
        else
           call sep_read (data)
        end if
        modl = 0.
     else
        call sep_read (modl)
        data = 0.
     end if

     ! call kirchfast_apply (conj, modl, data)
     call kirchfast_lop2 (conj, modl, data)

     if (conj) then
        call sep_write (modl)
     else
        if (hd) then
           do i2=1,n2 
              stat = halfdif_lop (.false., .false., data(:,i2), buff)
              call sep_write (buff)
           end do
        else
           call sep_write (data) 
        end if
     end if
  end do
  call kirchfast_close ()

  deallocate (data, modl, slow, vrms)
  if (hd) deallocate (buff)

  call exit (0)
end program Kirchhoff
