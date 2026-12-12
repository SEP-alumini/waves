program Veltr
  ! Velocity transform
  !
  ! < in.H Veltran conj=1 vmin=1.4 vmax=infinity n3=1 > out.H
  !
  !	BUG  requires ds=dg, i.e. augments o2 by d2/2 on alternate gathers.
  !
  !	conj=1  is velocity analysis
  !	conj=0  is modeling.
  !	mute=1
  !	if( mute > 0)
  !	  Data is weighted by sine squared inside a mute zone.
  !	  The weight is zero above the line	t <       x * slope0
  !	  The weight is one after the line      t >  tp + x * slopep
  !	  Defaults:
  !	  	slope0 = 1./1.45 = .69	sec/km
  !	  	slopep = slope0
  !	  	tp     = .150		sec
  !%
  use sep
  use velsimp
  use veltran
  use mutter

  integer                               :: nt, nx, ns, n2, n3
  integer 				:: CDPtype, ix, i3, is
  real, dimension (:,:), allocatable	:: data, model
  logical				:: adj, pull, mute
  real  				:: o1,d1, o2,d2, x0,dx, s0,ds, s1, aal, s02
  real					:: vmin, vmax, x0p, x, anti
  real					:: tp,tm, slope0, slopep, slopem

  call sep_init ()
  call from_history (nt, n2)
  call from_history ("n3",n3,1)
  call from_either ("nx",nx,n2)
  call from_either ("ns",ns,2*nx)

  call from_par ("conj",adj,.true.) 
  call from_par ("pull",pull,.true.)
  call from_par ("aal",aal,0.)

  call from_history ("o1",o1)
  call from_history ("d1",d1)

  call from_history ("CDPtype",CDPtype,1)
  call from_par ("mute", mute, .true.) 

  if (mute) then
     call from_par ("tp", tp, .150)
     call from_par ("tm", tm, .150)
     call from_par ("slope0", slope0, 1./1.45)
     call from_par ("slopep", slopep, slope0)
     call from_par ("slopem", slopem, 0.)
  end if

  if (adj) then	
     call from_either ("vmin",vmin,1.4)
     call from_either ("vmax",vmax,0.)
     if (vmax == 0.) then
        s0=  0.
     else            
        s0= 1/vmax
     end if
     ds= (1./vmin - s0)/(ns-.9999)
     call from_history ("o2",x0)
     call from_history ("d2",dx)
     call to_history ("x0",x0)
     call to_history ("dx",dx)
     call to_history ("label2","slowness(sec/km)")
     n2 = ns;	o2 = s0;	d2 = ds
  else
     call from_either ("x0", x0)
     call from_either ("dx", dx)
     call from_history ("s0", s0)
     call from_history ("ds", ds)
     call to_history ("label2","distance(km)")
     n2 = nx;	o2 = x0;	d2 = dx
  end if

  call to_history ("o2", o2)
  call to_history ("d2", d2)
  call to_history ("n2", n2)
  call sep_close()

  allocate (data(nt,nx), model(nt,ns))

  call mutter_init (nt)
  do i3= 1, n3 
     x0p= x0 + (dx/CDPtype)*((i3-1)-((i3-1)/CDPtype)*CDPtype)

     if (adj) then	
        call sep_read (data) ; model = 0.
        if (mute) then
           do ix= 1, nx 
              x = x0p +(ix-1)*dx
              call mutter1 (tp,slope0,slopep, o1,d1,x, data(:,ix))
           end do
        end if
     else
        call sep_read (model) ; data = 0.
     end if

     if (aal == 0.) then
        call velsimp_init (pull, 1, x0p, dx, nx, s0, ds, ns, d1, d1, nt)
        call velsimp_lop2 (adj, model, data)
        call velsimp_close ()
     else
        is = 1.5 + (1./1.5-s0)/ds;	s02 = s0 + ds*(is-1)
        call veltran_init (pull, x0p, dx, nx, s0, ds, ns, d1, d1, nt, s02, aal)
        call veltran_lop2 (adj, model, data)
        call veltran_close ()
     end if

     if (adj) then
        call sep_write (model)
     else
        if (mute) then
           do ix= 1, nx 
              x = x0p +(ix-1)*dx
              call mutter1 (tp,slope0,slopep, o1,d1,x, data(:,ix))
           end do
        end if
        call sep_write (data)
     end if
  end do
  call mutter_close ()

  deallocate (model, data)
  call exit (0)
end program Veltr
