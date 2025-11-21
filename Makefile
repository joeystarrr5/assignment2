CC=gcc
CFLAGS=-Wall -Wextra
TARGETS=process_creation output_program simple_program

all: $(TARGETS)

process_creation: process_creation.c
	$(CC) $(CFLAGS) -o process_creation process_creation.c

output_program: file1.c file2.c
	$(CC) $(CFLAGS) file1.c file2.c -o output_program

simple_program: simple_program.c
	$(CC) $(CFLAGS) -o simple_program simple_program.c

clean:
	rm -f $(TARGETS)

test: all
	@echo "=== Testing process_creation ==="
	./process_creation
	@echo "=== Testing output_program ==="
	./output_program
	@echo "=== Testing simple_program ==="
	./simple_program

.PHONY: all clean test
