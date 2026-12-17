c = gfortran -fimplicit-none -g -fbounds-check
all_objs := types.o records.o tools.o 

all: demo

demo: $(all_objs) main.o
	$(c) -o demo $(all_objs) main.o

types.o: types.f90 
	$(c) -c types.f90

records.o: types.o records.f90 
	$(c) -c records.f90

tools.o: types.o records.o tools.f90 
	$(c) -c tools.f90

main.o: $(all_objs) main.f90 
	$(c) -c main.f90

.PHONY: all clean
clean:
	rm -f types.o records.o tools.o main.o 
	rm -f types.mod records.mod tools.mod demo
