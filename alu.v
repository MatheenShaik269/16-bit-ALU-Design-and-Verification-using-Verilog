`timescale 1ns/1ps
module alu 
#(
	parameter DATA_WIDTH = 16
)
(
	input [DATA_WIDTH-1:0] a,
	input [DATA_WIDTH-1:0] b,
	input [3:0] alu_sel,
	output reg [DATA_WIDTH :0] alu_out

);

always @(*)
begin	
	alu_out=17'b0;
	case(alu_sel)
		4'h0 : alu_out = a+b ;
		4'h1 : alu_out = {1'b0,a-b} ;
		4'h2 : alu_out = {1'b0,a&b} ;
		4'h3 : alu_out = {1'b0,a|b} ;
		4'h4 : alu_out = {1'b0,a^b} ;
		4'h5 : alu_out = {1'b0,~(a|b)} ;
		4'h6 : alu_out = {1'b0,~(a&b)} ;
		4'h7 : alu_out = {1'b0,~(a^b)} ;
		4'h8 : alu_out = a<<1;
		4'h9 : alu_out = {2'b0,a>>1} ;
		4'hA : alu_out = {1'b0,a[14:0],a[15]} ;
		4'hB : alu_out = {1'b0,a[0],a[15:1]} ;
		4'hC : alu_out = {16'b0,(a>b)} ;
		4'hD : alu_out = {16'b0,(a==b)} ;
		default : alu_out = 17'b0;
	endcase
	
end
endmodule













		
