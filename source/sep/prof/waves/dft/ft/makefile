include ${SEPINC}/SEP.top
UF77LIBS = ${PVILIB}
# creates no figures.
list = todd
default: printout

printout: ${patsubst %,%.see,${list}}

%.see : %.text
	@echo " "
	@echo " "
	cat $*.text

%.text :  %
	$* > $*.text

clean: jclean

include ${SEPINC}/SEP.bottom
