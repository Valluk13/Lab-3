CC = gcc
CFLAGS = -std=c11 -Wall -Wextra -O2
ifeq ($(OS),Windows_NT)
    EXE = .exe
else
    EXE =
endif

TARGET = lab3$(EXE)
BENCH = bench$(EXE)

OBJS = src/main.o src/stack.o src/sort.o src/io_utils.o
BENCH_OBJS = src/bench.o src/stack.o src/sort.o src/io_utils.o
ALL_OUT = $(TARGET) $(BENCH) $(OBJS) src/bench.o

.PHONY: all bench clean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $(OBJS)

bench: $(BENCH)

$(BENCH): $(BENCH_OBJS)
	$(CC) $(CFLAGS) -o $@ $(BENCH_OBJS)

src/main.o: src/main.c src/stack.h src/sort.h src/io_utils.h
	$(CC) $(CFLAGS) -c src/main.c -o src/main.o

src/stack.o: src/stack.c src/stack.h
	$(CC) $(CFLAGS) -c src/stack.c -o src/stack.o

src/sort.o: src/sort.c src/sort.h src/stack.h
	$(CC) $(CFLAGS) -c src/sort.c -o src/sort.o

src/io_utils.o: src/io_utils.c src/io_utils.h src/stack.h
	$(CC) $(CFLAGS) -c src/io_utils.c -o src/io_utils.o

src/bench.o: src/bench.c src/stack.h src/sort.h src/io_utils.h
	$(CC) $(CFLAGS) -c src/bench.c -o src/bench.o

clean:
ifeq ($(OS),Windows_NT)
	@for %%f in ($(subst /,\,$(ALL_OUT))) do @if exist "%%f" del /Q /F "%%f"
else
	rm -f $(ALL_OUT)
endif
