CC = g++
CCFLAGS = -c -Wall

all: calcLib.a app

calculator.o: calculator.cpp calculator.h
	$(CC) $(CCFLAGS) -c calculator.cpp -o calculator.o

calcLib.a: calculator.o
	ar -rcs calcLib.a calculator.o

app: main.cpp calcLib.a
	$(CC) $(CCFLAGS) main.cpp -L. -lcalc -o app

clean:
	rm -f calculator.o calcLib.a app
