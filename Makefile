VERILATOR ?= verilator
FIFO_MDIR ?= build/obj_fifo

FIFO_SOURCES := \
	tb/fifo/fifo_if.sv \
	tb/fifo/fifo_txn.sv \
	tb/common/fifo_model.sv \
	tb/common/fifo_checker.sv \
	tb/fifo/fifo_driver.sv \
	tb/fifo/fifo_scoreboard.sv \
	rtl/sync_fifo.sv \
	tb/fifo/tb_fifo.sv

.PHONY: fifo-build fifo-test

fifo-build:
	mkdir -p $(FIFO_MDIR)
	$(VERILATOR) --binary --timing --assert --trace -Wall -Wno-fatal \
		--top-module tb_fifo --Mdir $(FIFO_MDIR) $(FIFO_SOURCES)

fifo-test: fifo-build
	$(FIFO_MDIR)/Vtb_fifo
