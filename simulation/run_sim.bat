iverilog -g2012 -o alu_sim ../rtl/alu.v ../tb/alu_tb.v

vvp alu_sim

gtkwave waves.vcd