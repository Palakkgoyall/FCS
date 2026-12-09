# PRACTICAL 1 - CODE
# (a) Installation / configuration of Linux in VirtualBox is done through the GUI (no code).
#     The only commands used on the installed system are shown below.

## Part (a) - verify the installation (terminal)
```bash
lsb_release -a 2>/dev/null || head -4 /etc/os-release
uname -a
hostnamectl 2>/dev/null | head -8
whoami
date
```

## Part (b) - GCC installation and first C program

### Install / verify GCC
```bash
gcc --version
sudo apt update
sudo apt install build-essential
gcc --version
```

### hello.c
```c
#include<stdio.h>
void main() {
printf("Hello");
}
```

### Compile and run
```bash
gcc hello.c -o hello
./hello
```

## Part (c) - Automating the execution using a Makefile

### main.c
```c
#include<stdio.h>
#include "calc.h"
void main()
{
int a,b,c;
printf("Welcome to main\n");
a = add(3,4);
printf("sum is %d",a);
b = sub(3,2);
printf("sub is %d",b);
c = mul(3,2);
printf("mul is %d",b);
}
```

### add.c
```c
#include<stdio.h>
#include "calc.h"
int add(int a,int b)
{
return a+b;
}
```

### sub.c
```c
#include<stdio.h>
#include "calc.h"
int sub(int a,int b)
{
return a-b;
}
```

### mul.c
```c
#include<stdio.h>
#include "calc.h"
int mul(int a,int b)
{
return a*b;
}
```

### calc.h
```c
int add(int ,int);
int sub(int,int);
int mul(int,int);
```

### Makefile   (recipe lines must start with a TAB)
```make
test.exe: main.o add.o sub.o mul.o
	gcc -o test.exe main.o add.o sub.o mul.o
main.o: main.c calc.h
	gcc -c main.c
add.o: add.c calc.h
	gcc -c add.c
sub.o: sub.c calc.h
	gcc -c sub.c
mul.o: mul.c calc.h
	gcc -c mul.c

clean:
	rm -f *.o *.exe
```

### Build, run and clean
```bash
make
./test.exe
make clean
```
