LDFLAGS = -dynamic-linker /lib64/ld-linux-x86-64.so.2 -L.
LDLIBS  = -l:libraylib.a -lX11 -lm -lc

main: main.o
	ld $(LDFLAGS) -o main main.o $(LDLIBS)

main.o: main.asm
	fasm main.asm

run: main
	./main

clean:
	rm -f main main.o

