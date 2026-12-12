program Fit
  ! <in.H  Slowfit [velfit=myvel.H] n3=1 > slowfile.H
  !
  ! in.H		is scan( t, slowness) after absolute value and smooth
  ! slowfile.H	is a slowness(t)
  ! velfit	is a pointer to an optional velocity file, myvel.H
  ! equation.H	is a snapped output file of the initial guess.
  ! keyword velocity
  ! JFC
  !%
  use sep
  use slowfit

  implicit none
  integer                          :: n3, i3, nt,ns
  logical                          :: velfile
  real                             :: vsurface, alpha, t0,dt, s0,ds
  real, dimension (:,:), pointer   :: scan
  real, dimension (:), allocatable :: slow, reg

  call sep_init ()
  call from_history (nt, ns, n3)
  call from_history ("o1", t0) ; call from_history ("d1", dt)
  call from_history ("o2", s0) ; call from_history ("d2", ds)
  call from_par ("vsurface", vsurface, 1.5)
  call from_par ("alpha",    alpha,    0.5)
  call to_history ("n2", 1)
  call to_history ("title", "Slowness=1/Vrms")
  velfile = exist_file ("velfit") 
  if (velfile) then
     call to_history ("n3", 1, "velfit")
     call to_history ("n2",n3, "velfit")
     call to_history ("n1",nt, "velfit")
  end if
  call to_history ("n1",nt,"equation.H")
  call sep_close()

  allocate (scan (nt,ns), slow (nt), reg (nt))
  call slowfit_init (ns, vsurface, alpha,  t0,dt, s0,ds, reg)

  do i3= 1, n3 

     call sep_read (scan) ; slow = reg

     call slowfit_apply (scan,slow)

     if (velfile) call sep_write (1./slow, file="velfit")
     call              sep_write (slow)
  end do
  call slowfit_close ()

  call sep_write (reg, file="equation.H")
  deallocate (scan, slow, reg)

  call exit (0)
end program Fit
