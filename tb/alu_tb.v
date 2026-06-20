`timescale 1ns/1ps


module alu_tb;


reg clk;
reg rst_n;
reg en;
reg lp_mode;


reg [31:0] A;
reg [31:0] B;

reg [3:0] OPC;


wire [31:0] Y;

wire Z,N,C,V;



alu dut(

.clk(clk),
.rst_n(rst_n),
.en(en),
.lp_mode(lp_mode),

.A(A),
.B(B),
.OPC(OPC),

.Y(Y),

.Z(Z),
.N(N),
.C(C),
.V(V)

);



always #5 clk=~clk;



initial begin


$dumpfile("waves.vcd");

$dumpvars(0,alu_tb);



clk=0;

rst_n=0;

en=0;

lp_mode=0;


A=0;

B=0;

OPC=0;



#20;


rst_n=1;

en=1;



A=10;
B=5;
OPC=4'b0000;


#20;



OPC=4'b0001;

#20;


OPC=4'b0010;

#20;


OPC=4'b0011;

#20;


OPC=4'b0100;

#20;


OPC=4'b0101;

#20;


OPC=4'b0110;

#20;


OPC=4'b0111;

#20;


OPC=4'b1000;

#20;


OPC=4'b1001;

#20;


OPC=4'b1010;

#20;



lp_mode=1;


#50;



$finish;


end


endmodule