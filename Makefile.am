bin_PROGRAMS = ptracksrv
ptracksrv_SOURCES=src/ptracker-main.adb

EXTRA_DIST = ptracker.gpr tests/tests.gpr tests/*.ad* src/*
CLEANFILES = $(obj_DIRS)/* lib/* tests/obj/* *.o *.ali *.so configure~ ptracksrv
DISTCLEANFILES = -rf autom4te.cache

obj_DIRS=obj
CC=
COMPILE=gprbuild -p -P ptracker.gpr \
	  -XLIBRARY_TYPE=relocatable \
	  -XAWS_BUILD=relocatable \
	  -XHARDWARE_PLATFORM=x86_64 

format:
	find . -type f -name '*.ad*'  -print0 |xargs -0 gnatpp --max-line-length=120 --split-line-before-op -l2

all-local:
	$(COMPILE)

check-local:
	gprbuild -p -P tests/tests.gpr \
	  -XLIBRARY_TYPE=relocatable \
	  -XAWS_BUILD=relocatable \
	  -XHARDWARE_PLATFORM=x86_64
	tests/obj/test_driver

clean-local:
	rm -rf ${obj_DIRS}/*
	rm -rf lib/*
	rm -rf tests/obj/*
	rm -rf *.o
	rm -rf *.ali
	rm -rf *.so
	rm -rf configure~
	rm -rf autom4te.cache/*
	rm -rf autom4te.cache
	rm -rf ./ptracksrv
	rm -rf obj/*
