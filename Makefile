IVERILOG ?= iverilog
VVP ?= vvp

SOURCES := \
	src/full_adder.v \
	src/ripple_carry_adder.v \
	src/lfsr.v \
	src/misr.v \
	src/bist_controller.v \
	src/bist_top.v

.PHONY: sim model clean

sim:
	$(IVERILOG) -g2012 -s bist_top_tb $(SOURCES) tb/bist_top_tb.v -o a.out
	$(VVP) a.out

model:
	python scripts/verify_model.py

clean:
	@cmd /C "if exist a.out del /q a.out" 2>nul
