module ROM(in_addr, d_out);
	input [3:0] in_addr;
	output [63:0] d_out;
	
	assign d_out = (in_addr == 0) ? 64'h3f80000040000000 : 
				   (in_addr == 1) ? 64'hbf8000003f800000 :
				   (in_addr == 2) ? 64'hc2de800045155e00 :
				   (in_addr == 3) ? 64'h6b64b2356ac49214 :
				   (in_addr == 4) ? 64'h2ac492146ac49214 :
				   (in_addr == 5) ? 64'hbfc666663fc7ae14 :
				   (in_addr == 6) ? 64'hc565ee8b4565ee8a :
				   (in_addr == 7) ? 64'h447a4efac47a1ccd :
				   (in_addr == 8) ? 64'h0000000000000000 : 64'h38108900bb908900;
endmodule


module ROM_counter(fclk, reset, pulse, out_addr);
	input fclk, pulse, reset;
	output [3:0] out_addr;
	
	reg [3:0] out_addr;
	
	always @(posedge fclk or posedge reset) begin
		if(reset) out_addr <= 4'b0;
		else if(pulse) begin
			if (out_addr == 4'b1001) out_addr <= 4'b0;
			else out_addr <= out_addr + 1;
		end
	end 
endmodule


