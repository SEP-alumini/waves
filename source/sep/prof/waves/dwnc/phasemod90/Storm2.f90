program Storm2
  ! New n1=100 n2=4  > out.H
  !
  !%
  use sep

  implicit none
  integer                            :: n1, n2, n3, i1,i2, left, rite, k1
  real, dimension (:,:), allocatable :: data 
  real                               :: d1,d2, ramp, tower

  call sep_init ()
  call from_par ("n1", n1, 150)
  call from_par ("n2", n2, 200)
  call to_history ("esize",4)

  call from_par ("left", left, 1)
  call from_par ("rite", rite, n2)
  call from_par ("d1", d1, 0.004)
  call from_par ("d2", d2, 0.01)
  call sep_close () 

  allocate (data(n1,n2)); data = 0.

  k1 = 1+n1/2
  data( k1, rite:) = 1.
  tower = .5 

  do i2= left, rite 
     ramp =( i2-left)/(rite-left+.5)
     tower = tower + ramp
     if (tower > 1.) then
        data( k1, i2) = 1.
        tower = tower - 1.
     end if
  end do

  call sep_write (data) 
  deallocate (data)

  call exit (0)
end program Storm2
