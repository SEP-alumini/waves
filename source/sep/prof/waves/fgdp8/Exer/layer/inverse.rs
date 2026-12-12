# inverse.x  <in.H >out.H 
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
allocate: real a(n1),coef(n1)
subroutine lab(n1,coef,esize,a) 
integer n1
real coef(n1),a(n1)

call sreed("in",a,n1*esize)

#Insert here




call srite("out",coef,n1*esize)
		







return;end
