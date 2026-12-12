program Phase
  ! <in.H  Phasemig  > out.H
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

  cdata = 0.
  call sep_read (data)
  cdata(:n1,:n2) = data
  deallocate (data)

  call phase_init (d1,d2,d1,v0)
  call phasemig (cdata, cmodl)
  modl = cmodl(:n1,:n2)
  deallocate (cmodl,cdata)

  call sep_write (modl) 
  deallocate (modl)

  call exit (0)
end program Phase
  
