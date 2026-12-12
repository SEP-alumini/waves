program Nmo1
  ! Nmo1	-- nearest neighbor NMO.   muting too if you like
  !
  ! <in.H  Nmo1  conj=1 slowfit=slowfit.H n3=1 > out.H
  !
  !	conj=1	    	do NMO, i.e. data processing.
  !
  !       slowfit.H =    slowness(n1)  or  slowness(n1,n3)
  !
  !	mute=0
  !	if( mute > 0)
  !	  Data is weighted by sine squared inside a mute zone.
  !	  The weight is zero above the line	t <       x * slope0
  !	  The weight is one after the line      t >  tp + x * slopep
  !	  Defaults:
  !	  	slope0 = 1./1.45 = .69	sec/km
  !	  	slopep = slope0
  !	  	tp     = .150		sec
  !

  ! keyword NMO
  ! JFC
  !%
  use sep
  use mutter
  use nnnmo
  use nmo_mod
  use interp

  implicit none
  integer                            :: n1, n2, n3, conj, i1,i2,i3
  integer                            :: CDPtype, n2vel, mute, stat
  logical                            :: adj, lmute, pul =.true.
  real                               :: o1,d1,o2,d2, x, x0, tp,tm
  real                               :: slope0, slopep, slopem
  real, dimension (:,:), allocatable :: data, modl
  real, dimension (:),   allocatable :: slow

  call sep_init ()
  call from_history (n1, n2, n3)
  call from_par ("conj", conj, 1) ; adj = (conj /= 0)
  call from_history ("o1", o1) ; call from_history ("d1", d1)
  call from_history ("o2", o2) ; call from_history ("d2", d2)
  call from_history ("CDPtype", CDPtype, 1)
  call from_par ("mute", mute, 0) ; lmute = (mute > 0)
  if (lmute) then
     call from_par ("tp",tp,.150)
     call from_par ("tm",tm,.150)
     call from_par ("slope0", slope0, 1./1.45)
     call from_par ("slopep", slopep, slope0)
     call from_par ("slopem", slopem, 0.) 
  end if
  call from_aux ("slowfit","n2", n2vel)
  if     ( n2vel == n3 ) then
     call putlin('one velocity for each midpoint')
  else if( n2vel == 1  ) then
     call putlin('one velocity for whole line')
  else			
     call erexit('velocity_n2 != data_n3')
  end if
  call sep_close()	! no more putch

  allocate (data(n1,n2), modl(n1,n2), slow(n1))
  if (n2vel /= n3) call sep_read(slow, file="slowfit")

  call mutter_init (n1)
  call nnnmo_init (o1, o1, d1, n1)
  do i3= 1, n3 
     if (n2vel == n3) call sep_read (slow, file="slowfit")
     if (adj) then
        call sep_read (data)
     else
        call sep_read (modl)
     end if

     x0= o2 + (d2/CDPtype)*((i3-1)-((i3-1)/CDPtype)*CDPtype)
     do i2= 1, n2 ;	                  x=  x0 + d2*(i2-1)
        if (adj .and. lmute) &
        call mutter1 (tp, slope0,slopep, o1,d1, x, data(:,i2))
        call nnnmo_step (pul, 1, bin_int, vofz_hyper_time, cos2D_ampl, slow*x)
        stat = nnnmo_lop (adj, .false., modl(:,i2), data(:,i2))
        if (.not.adj .and. lmute) &
        call mutter1 (tp, slope0,slopep, o1,d1, x, data(:,i2))
     end do

     if(adj) then
        call sep_write (modl) 
     else
        call sep_write (data) 
     end if
  end do
  call nnnmo_close ()
  call mutter_close ()

  deallocate (modl, data, slow)
  call exit (0)
end program Nmo1
