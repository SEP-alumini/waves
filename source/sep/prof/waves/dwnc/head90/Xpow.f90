! <in.H  Xpow  pow=1 > out.H
!
! JFC
!%
use sep

implicit none
integer 				:: n1, n2, i2
real, dimension (:,:), allocatable	:: data
real					:: o2,d2, x, pow, xpow

call sep_init ()
call from_history (n1, n2)

call from_history ("o2", o2)
call from_history ("d2", d2)

call from_par ("pow", pow, 1.)
call sep_close ()

allocate (data (n1, n2))

call sep_read (data)
do i2=1,n2 
	x = abs (o2+d2*(i2-1))
	xpow = x ** pow
	data (:,i2) = data (:,i2) * xpow
end do
call sep_write (data)

deallocate (data)
call exit (0) 
end
