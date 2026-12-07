module cnt100 (clk, reset, en);
	input clk, reset;
	output en;
	
	reg [6:0] cnt;
	
	assign en = (cnt == 7'd99);
	
	always @ (posedge clk or posedge reset) begin
		if (reset) cnt <= 0;
		
		else begin
			if (en) cnt <= 0;
			
			else cnt <= cnt + 1'b1;
		end
	end
endmodule