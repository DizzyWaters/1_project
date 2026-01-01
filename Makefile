# =========
# simple makefile
# ========

CXX := g++
CXXFLAGS := -std=c++17 -Wall -Wextra -O2
LDFLAgs :=

SRC_DIR := source
BUILD_DIR := build
BIN := app

# finding all .cpp files inside of source/

SRC		:= $(shell find $(SRC_DIR) -name '*.cpp')
OBJ		:= $(SRC:$(SRC_DIR)/%.cpp=$(BUILD_DIR)/%.o)

all:	$(BIN)

$(BIN): $(OBJ)
	$(CXX) $(CXXFLAGS)	$^ -o $@ $(LDFLAGS)
	@echo "Build Success!"

# Compile source -> build with same folder structure
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.cpp
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	rm -rf $(BUILD_DIR)

dist-clean:
	rm -f $(BIN)

run: $(BIN)
	./$(BIN)

.PHONY: all dist-clean clean run

