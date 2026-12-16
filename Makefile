CC = gcc
CFLAGS = -std=c11 -Wall -Wextra

ifeq ($(OS),Windows_NT)
    EXE = .exe
else
    EXE =
endif

TARGET = lab3$(EXE)
OBJS = src/main.o src/stack.o src/sort.o src/io_utils.o

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $(OBJS)

src/main.o: src/main.c src/stack.h src/sort.h src/io_utils.h
	$(CC) $(CFLAGS) -c src/main.c -o src/main.o

src/stack.o: src/stack.c src/stack.h
	$(CC) $(CFLAGS) -c src/stack.c -o src/stack.o

src/sort.o: src/sort.c src/sort.h src/stack.h
	$(CC) $(CFLAGS) -c src/sort.c -o src/sort.o

src/io_utils.o: src/io_utils.c src/io_utils.h src/stack.h
	$(CC) $(CFLAGS) -c src/io_utils.c -o src/io_utils.o

clean:
ifeq ($(OS),Windows_NT)
	@for %%f in ($(subst /,\,$(TARGET) $(OBJS))) do @if exist "%%f" del /Q /F "%%f"
else
	rm -f $(TARGET) $(OBJS)
endif