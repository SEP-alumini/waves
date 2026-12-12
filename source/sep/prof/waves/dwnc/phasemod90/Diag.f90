program Diag
  ! New n1=100 n2=4  > out.H
  !
  !%
  use sep

  implicit none
  integer                            :: n1, n2, n3, i1, i2
  real, dimension (:,:), allocatable :: data 
  real                               :: d1,d2


  call sep_init ()
  call from_par ("n1", n1, 200)
  call from_par ("n2", n2, 200)
  call to_history ("esize",4)

  call from_par ("d1", d1, 0.004)
  call from_par ("d2", d2, 0.008)
  call sep_close () 

  allocate (data(n1,n2)); data = 0.

  do i1= 10, min (n1, n2), 20
     data(i1, i1) = 1.
  end do

  call sep_write (data) 
  deallocate (data)

  call exit (0)
end program Diag
