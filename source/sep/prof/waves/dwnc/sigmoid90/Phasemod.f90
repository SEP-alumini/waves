program Phase
  ! <in.H  Phasemod  > out.H
  !
  ! JFC
  !%
  use sep
  use fft
  use phase_shift

  integer                               :: n1, n2, n3, m1,m2
  real,    dimension (:,:), allocatable :: modl, data
  complex, dimension (:,:), allocatable :: cmodl, cdata
  real                                  :: d1, d2

  call sep_init ()
  call from_history (n1, n2)
  call from_history ("d1",d1)
  call from_history ("d2",d2)

  call from_par ("v0", v0, 1.5)
  call sep_close ()

  m1 = pad2(n1)
  m2 = pad2(n2)

  allocate ( modl(n1,n2),  data(n1,n2))
  allocate (cmodl(m1,m2), cdata(m1,m2))

  cmodl = 0.
  call sep_read (modl)
  cmodl(:n1,:n2) = modl
  deallocate (modl)

  call phase_init (d1,d2,d1,v0)
  call phasemod (cmodl, cdata)
  data = cdata(:n1,:n2)
  deallocate (cmodl,cdata)

  call sep_write (data) 
  deallocate (data)

  call exit (0)
end program Phase
  
