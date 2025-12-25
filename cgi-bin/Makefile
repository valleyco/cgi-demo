CC = gcc
CFLAGS = -Wall -Wextra -std=c99 -O2
LDFLAGS =

# Source files
HELLO_SRC = hello.c
FORM_SRC = form.c

# Binary targets (no .exe extension for Unix)
HELLO_BIN = hello
FORM_BIN = form

# Default target
all: $(HELLO_BIN) $(FORM_BIN)

# Compile hello.c
$(HELLO_BIN): $(HELLO_SRC)
	$(CC) $(CFLAGS) -o $(HELLO_BIN) $(HELLO_SRC) $(LDFLAGS)
	chmod +x $(HELLO_BIN)

# Compile form.c
$(FORM_BIN): $(FORM_SRC)
	$(CC) $(CFLAGS) -o $(FORM_BIN) $(FORM_SRC) $(LDFLAGS)
	chmod +x $(FORM_BIN)

# Clean compiled binaries
clean:
	rm -f $(HELLO_BIN) $(FORM_BIN)

# Phony targets
.PHONY: all clean
