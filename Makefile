# Makefile for C++ project
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
LDFLAGS = 
TARGET = main
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)

# Default target
all: build

# Build target
build: $(TARGET)
	@echo "Build completed successfully!"

$(TARGET): $(OBJECTS)
	$(CXX) $(LDFLAGS) -o $@ $^

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
test: build
	@echo "Running tests..."
	@if [ -f test_runner ]; then \
		./test_runner; \
	else \
		echo "No test runner found. Consider creating tests."; \
	fi

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)
	@echo "Clean completed!"

# Phony targets
.PHONY: all build test clean