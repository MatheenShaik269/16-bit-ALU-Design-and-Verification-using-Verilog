`timescale 1ns/1ps
module alu_tb;
	parameter DATA_WIDTH = 16;
	reg [DATA_WIDTH-1:0] a;
	reg [DATA_WIDTH-1:0] b;
	reg [3:0] alu_sel;
	wire [DATA_WIDTH : 0] alu_out;




alu 
#(
	.DATA_WIDTH(DATA_WIDTH)
 )
dut
(
	.a(a),
	.b(b),
	.alu_sel(alu_sel),
	.alu_out(alu_out)
	
);
initial
begin

	$dumpfile("alu_tb.vcd");
	$dumpvars();

	$monitor("[%t ] a = %d | b = %d | alu_sel = %h | alu_out = %h |",$time,a,b,alu_sel,alu_out);

	a=16'd43923 ;
	b=16'd54172 ;

	alu_sel=4'h0 ;
	#10;

	alu_sel=4'h1 ;
	#10;

	alu_sel=4'h2 ;
	#10;

	alu_sel=4'h3 ;
	#10;

	alu_sel=4'h4 ;
	#10;

	alu_sel=4'h5 ;
	#10;

	alu_sel=4'h6 ;
	#10;

	alu_sel=4'h7 ;
	#10;

	alu_sel=4'h8 ;
	#10;

	alu_sel=4'h9 ;
	#10;

	alu_sel=4'hA ;
	#10;

	alu_sel=4'hB ;
	#10;

	alu_sel=4'hC;
	#10;

	alu_sel=4'hD ;
	#10;

	$finish;
end
endmodule
