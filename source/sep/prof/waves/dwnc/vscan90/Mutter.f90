program Mutt
  ! <in.H  Mutter  [options] > out.H
  !  Data is weighted by sine squared inside a mute zone.
  !  The weight is zero above the line	t <       x * slope0
  !  The weight is one after the line     t >  tp + x * slopep
  !  Suggested defaults: slopep = slope0= 1./1.45 sec/km;  tp=.150 sec
  !
  !  Defaults:
  !  	slope0 = 1./1.45 = .69	sec/km
  !  	slopep = slope0
  !  	tp     = .150		sec
  !
  ! keyword mute
  ! JFC
  !%
  use sep
  use mutter

  implicit none
  integer                          :: n1, n2, n3, esize, i1,i2,i3, mute, CDPtype
  logical                          :: lmute
  real	                         :: tp,tm, slope0, slopep, slopem, o1,d1,o2,d2, x, x0
  real, dimension (:), allocatable :: data

  call sep_init ()
  call from_history (n1, n2, n3)
  call from_history ("CDPtype", CDPtype, 1)
  call from_history ("o1", o1) ; call from_history ("d1", d1)
  call from_history ("o2", o2) ; call from_history ("d2", d2)
  call from_par ("mute", mute, 1) ; lmute = (mute > 0)
  if (lmute) then
     call from_par ("tp",tp,.150)
     call from_par ("tm",tm,.150)
     call from_par ("slope0", slope0, 1./1.45)
     call from_par ("slopep", slopep, slope0)
     call from_par ("slopem", slopem, 0.) 
  end if
  call sep_close()	! no more putch

  allocate (data (n1))
  call mutter_init (n1)
  do i3= 1, n3 
     x0= o2 + (d2/CDPtype)*((i3-1)-((i3-1)/CDPtype)*CDPtype)
     do i2= 1, n2 
        x = x0 +(i2-1)*d2
        call sep_read (data)
        if (lmute) call mutter1 (tp,slope0,slopep, o1,d1,x, data)
        call sep_write (data) 
     end do
  end do
  deallocate (data)
  call exit (0)
end program Mutt
