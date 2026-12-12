!	Linear moveout
!
! <in.H  Lmo.x delay=1 vel=1.47 [n3=] > out.H
!
! n3 warning: This program does not know about CDPtype=2.
!
! JFC
! keyword lmo linear moveout
!%
use sep
use lmo

implicit none
integer 				:: n1, n2, n3, i3, int, stat
real, dimension (:), allocatable	:: modl, data
real					:: o1,d1, o2,d2, delay, vel, slow

call sep_init ()
call from_history (n1, n2, n3)

allocate (data(n1*n2), modl(n1*n2))

call from_par ("delay",delay, 1.) ; delay = - delay

call from_par ("vel", vel, 1.47)
call from_par ("int", int, 1)

if( vel > 0 ) then
	slow = 1/vel
else	
	slow = 0.
end if

call from_history ("o1",o1) ; call from_history ("d1",d1)
call from_history ("o2",o2) ; call from_history ("d2",d2)

call to_history ("o1", delay)
call to_history ("label1","t-t_water, sec")
call sep_close ()

call lmo_init (int, slow, o2, d2, n2, delay, o1, d1, n1)

do i3= 1, n3 
	call sep_read  (data)
	stat = lmo_lop (.true., .false., modl, data)
	call sep_write (modl)
end do

call lmo_close ()

deallocate (modl, data)
call exit (0)
end




