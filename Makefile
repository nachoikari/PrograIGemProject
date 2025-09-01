# --- Project ---
PROJECT    := $(notdir $(CURDIR))
BUILD_DIR  := build
INCLUDE_DIR:= include
SRC_DIR    := src

# --- Toolchain ---
CXX        := g++
CXXSTD     := -std=c++20
WARN       := -Wall -Wextra -Wpedantic
OPT        := -O2
DBG        := -g

# Enable sanitizers with: make DEBUG=1
ifeq ($(DEBUG),1)
  OPT := -O0
  DBG := -g3 -fsanitize=address,undefined
endif

# --------- [NUEVO] Toggle SFML por variable de make -----------
# Usa: make SFML=1  (o no pongas nada para compilar sin SFML)
SFML ?= 0

# Si pkg-config está y SFML=1, trae flags de sfml-graphics (que arrastra window/system)
ifeq ($(SFML),1)
  PKGCFG  := $(shell command -v pkg-config 2>/dev/null)
  ifneq ($(PKGCFG),)
    SFML_CFLAGS := $(shell pkg-config --cflags sfml-graphics)
    SFML_LIBS   := $(shell pkg-config --libs   sfml-graphics)
  else
    # Fallback si no hay pkg-config (Fedora suele tenerlo)
    SFML_CFLAGS :=
    SFML_LIBS   := -lsfml-graphics -lsfml-window -lsfml-system
  endif
endif
# --------------------------------------------------------------

# --- Sources & objects ---
SRC := $(wildcard $(SRC_DIR)/*.cpp) main.cpp
OBJ := $(patsubst %.cpp,$(BUILD_DIR)/%.o,$(notdir $(SRC)))

# --- Flags ---
CXXFLAGS := $(CXXSTD) $(WARN) $(OPT) $(DBG) -I$(INCLUDE_DIR) $(SFML_CFLAGS)
LDFLAGS  := $(DBG) $(SFML_LIBS)

BIN := $(BUILD_DIR)/$(PROJECT)

.PHONY: all run clean dirs

all: dirs $(BIN)

dirs:
	@mkdir -p $(BUILD_DIR)

$(BIN): $(OBJ)
	$(CXX) $(OBJ) -o $@ $(LDFLAGS)

# Pattern rules
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.cpp | dirs
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(BUILD_DIR)/%.o: %.cpp | dirs
	$(CXX) $(CXXFLAGS) -c $< -o $@

run: all
	./$(BIN)

clean:
	@rm -rf $(BUILD_DIR)

print-%:
	@echo '$*=$($*)'
