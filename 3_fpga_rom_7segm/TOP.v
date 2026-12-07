module top(fclk, reset, push_button, s, dp, 
	led1_a, led1_b, led1_c, led1_d, led1_e, led1_f, led1_g,
	led2_a, led2_b, led2_c, led2_d, led2_e, led2_f, led2_g);
	
	input fclk, reset, push_button;
	output led1_a, led1_b, led1_c, led1_d, led1_e, led1_f, led1_g,
		   led2_a, led2_b, led2_c, led2_d, led2_e, led2_f, led2_g;
	output [6:0] s;
	output dp;
	
	wire pulse;
	wire [3:0] out_addr;
	wire [63:0] d_out;
	wire [31:0] out;
	
	debounce inst0(fclk, reset, push_button, pulse);
	ROM_counter inst1(fclk, reset, pulse, out_addr);
	ROM inst2(out_addr, d_out);
	add_ieee_L1 inst3(fclk, reset, d_out[31:0], d_out[63:32], out);
	msbits inst4(out[31:28], {led1_a,led1_b,led1_c,led1_d,led1_e,led1_f,led1_g});
	msbits inst5(out[27:24], {led2_a,led2_b,led2_c,led2_d,led2_e,led2_f,led2_g});
	third_hex inst6(out[23:20], s, dp);
				   
endmodule