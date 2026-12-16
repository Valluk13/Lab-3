CC = gcc
CFLAGS = -std=c11 -Wall -Wextra

ifeq ($(OS),Windows_NT)
    EXE = .exe
else
    EXE =
endif

TARGET = lab3$(EXE)
OBJS = src/main.o

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $(OBJS)

src/main.o: src/main.c
	$(CC) $(CFLAGS) -c src/main.c -o src/main.o

clean:
ifeq ($(OS),Windows_NT)
	@for %%f in ($(subst /,\,$(TARGET) $(OBJS))) do @if exist "%%f" del /Q /F "%%f"
else
	rm -f $(TARGET) $(OBJS)
endif