# Makefile for Driveway Gate Motor Disengaging Mechanism (OpenSCAD)
# Usage:
#   make              - Build all 3 individual STLs + combined print plate
#   make parts        - Build individual STLs (housing, release_screw, weather_cover)
#   make plate        - Build combined 3-part print plate (all_parts_print_plate.stl)
#   make previews     - Render closed, open, and print plate preview PNGs
#   make clean        - Remove generated STL files
#   make OPENSCAD=... - Override path to OpenSCAD binary

OPENSCAD ?= /Applications/OpenSCAD-2021.01.app/Contents/MacOS/OpenSCAD
SCAD     := gate_release_mechanism.scad

PARTS := housing release_screw weather_cover
PART_STLS := $(addsuffix .stl,$(PARTS))
PLATE_STL := all_parts_print_plate.stl
PREVIEW_PNGS := preview_assembly_closed.png preview_assembly_open.png preview_print_plate.png

.PHONY: all parts plate previews clean help

all: parts plate

parts: $(PART_STLS)

plate: $(PLATE_STL)

previews: $(PREVIEW_PNGS)

housing.stl: $(SCAD)
	"$(OPENSCAD)" -o $@ -D 'part="housing"' $<

release_screw.stl: $(SCAD)
	"$(OPENSCAD)" -o $@ -D 'part="release_screw"' $<

weather_cover.stl: $(SCAD)
	"$(OPENSCAD)" -o $@ -D 'part="weather_cover"' $<

$(PLATE_STL): $(SCAD)
	"$(OPENSCAD)" -o $@ -D 'part="print_plate"' $<

preview_assembly_closed.png: $(SCAD)
	"$(OPENSCAD)" -o $@ --imgsize=1200,900 --camera=48,0,26,58,0,32,285 -D 'part="assembly"' -D 'screw_travel=0' $<

preview_assembly_open.png: $(SCAD)
	"$(OPENSCAD)" -o $@ --imgsize=1200,900 --camera=48,0,22,58,0,32,265 -D 'part="assembly"' -D 'screw_travel=11.5' $<

preview_print_plate.png: $(SCAD)
	"$(OPENSCAD)" -o $@ --imgsize=1200,900 --camera=45,0,16,40,0,20,450 -D 'part="print_plate"' $<

clean:
	rm -f $(PART_STLS) $(PLATE_STL)

help:
	@echo "Targets:"
	@echo "  all       Build all individual STLs and combined print plate (default)"
	@echo "  parts     Build $(PART_STLS)"
	@echo "  plate     Build $(PLATE_STL)"
	@echo "  previews  Render $(PREVIEW_PNGS)"
	@echo "  clean     Remove generated STL files"
