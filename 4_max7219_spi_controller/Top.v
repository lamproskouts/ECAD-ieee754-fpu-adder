module top(fclk, reset, push_button, CS, Din, CLK);
	input fclk, reset, push_button;
	output CS, Din, CLK;
	
	wire pulse;
	wire [3:0] out_addr;
	wire [63:0] d_out;
	wire [31:0] out;
	wire en;
	wire [7:0] addr, Dout;
	
	debounce inst0(fclk, reset, push_button, pulse);
	ROM_counter inst1(fclk, reset, pulse, out_addr);
	ROM inst2(out_addr, d_out);
	add_ieee_L1 inst3(fclk, reset, d_out[31:0], d_out[63:32], out);
	cnt100 inst4(fclk, reset, en);
	cnt16 inst5(fclk, reset, CS, addr);
	msbits inst6(out, addr, Dout);
	FSM inst7(fclk, reset, en, CLK, Din, CS, addr, Dout);
	
				   
endmodule