# forward.x  <in.H >out.H 
#
#Requred:  
#
#   
#Optional:  
#
#-------------------------------------------
#
#
#Purpose: 
# 
#%end of self-documentation 
#
#
#
integer n1,esize 
from either: integer n1,esize:esize=4 
 
 
 
allocate: real coef(n1),a(n1),r(n1)
subroutine lab(n1,coef,esize,a,r) 
integer n1,esize 
real coef(n1),a(n1),r(n1)

call sreed("in",coef,n1*esize)


#Insert here

call srite("aout",a,n1*esize)
call srite("out",r,n1*esize)


		






return;end
