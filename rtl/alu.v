`timescale 1ns/1ps

module alu #(
parameter WIDTH=32
)(
input wire clk,
input wire rst_n,
input wire en,
input wire lp_mode,

input wire [WIDTH-1:0] A,
input wire [WIDTH-1:0] B,
input wire [3:0] OPC,

output reg [WIDTH-1:0] Y,
output reg Z,
output reg N,
output reg C,
output reg V
);


wire [WIDTH:0] temp;

reg [WIDTH-1:0] result;
reg carry;
reg overflow;


always @(*) begin

result = 0;
carry = 0;
overflow = 0;


case(OPC)

4'b0000:
begin
{carry,result}=A+B;
overflow=(A[WIDTH-1]==B[WIDTH-1])&&(result[WIDTH-1]!=A[WIDTH-1]);
end


4'b0001:
begin
result=A-B;
carry=(A>=B);
overflow=(A[WIDTH-1]!=B[WIDTH-1])&&(result[WIDTH-1]!=A[WIDTH-1]);
end


4'b0010:
result=A&B;


4'b0011:
result=A|B;


4'b0100:
result=A^B;


4'b0101:
result=~A;


4'b0110:
result=A<<1;


4'b0111:
result=A>>1;


4'b1000:
result=A+1;


4'b1001:
result=A-1;


4'b1010:
begin
if(A>B)
result=1;
else
result=0;
end


default:
result=0;


endcase

end



always @(posedge clk or negedge rst_n)
begin

if(!rst_n)
begin

Y<=0;
Z<=0;
N<=0;
C<=0;
V<=0;

end


else if(en)

begin

Y<=result;

Z <= (result==0);

N <= result[WIDTH-1];

C <= carry;

V <= overflow;

end


end


endmodule