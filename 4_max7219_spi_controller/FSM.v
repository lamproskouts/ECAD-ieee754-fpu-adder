module cnt16(fclk, reset, CS, addr);
	input fclk, reset, CS;
	output [7:0] addr;
	reg [7:0] addr;
	reg cs;
	
	assign again = (addr == 8'b00001111);
	
	always @(posedge fclk or posedge reset)begin
		if(reset) cs <= 1;
		else cs <= CS;
	end
	
	assign check = (CS == 1 && cs == 0);
	
	always @(posedge fclk or posedge reset) begin
		if(reset) addr <= 0;
		else if(check) begin
			if(again) addr <= 8'b0;
			else addr <= addr + 1;
		end
	end
endmodule



module msbits(In, addr, Out);
	input [31:0] In;
	input [7:0] addr;
	output [7:0] Out;
	
	wire [3:0] temp;
	wire [7:0] data;
	//wire [5:0] i;
	
	assign temp = (addr == 8'd1) ? In[3:0] :
			   (addr == 8'd2) ? In[7:4] :
			   (addr == 8'd3) ? In[11:8] :
			   (addr == 8'd4) ? In[15:12] :
			   (addr == 8'd5) ? In[19:16] :
			   (addr == 8'd6) ? In[23:20] :
			   (addr == 8'd7) ? In[27:24] :
			   (addr == 8'd8) ? In[31:28] : 4'd0;
	
	assign data = (temp == 4'b0000) ? 8'b01111110 : 
				 (temp == 4'b0001) ? 8'b00110000 :
				 (temp == 4'b0010) ? 8'b01101101 :
				 (temp == 4'b0011) ? 8'b01111001 :
				 (temp == 4'b0100) ? 8'b00110011 :
				 (temp == 4'b0101) ? 8'b01011011 :
				 (temp == 4'b0110) ? 8'b01011111 :
				 (temp == 4'b0111) ? 8'b01110010 :
				 (temp == 4'b1000) ? 8'b01111111 :
				 (temp == 4'b1001) ? 8'b01111011 :
				 (temp == 4'b1010) ? 8'b01110111 :
				 (temp == 4'b1011) ? 8'b00011111 :
				 (temp == 4'b1100) ? 8'b01001110 :
				 (temp == 4'b1101) ? 8'b00111101 :
				 (temp == 4'b1110) ? 8'b01001111 : 8'b01000111;
				 
	assign Out = (addr == 8'd0) ? 8'd0 :
				 (addr == 8'd1) ? data :
				 (addr == 8'd2) ? data :
				 (addr == 8'd3) ? data :
				 (addr == 8'd4) ? data :
				 (addr == 8'd5) ? data :
				 (addr == 8'd6) ? data :
				 (addr == 8'd7) ? data :
				 (addr == 8'd8) ? data :
				 (addr == 8'd9) ? 8'd0 :
				 (addr == 8'd10) ? 8'd7 :
				 (addr == 8'd11) ? 8'd7 :
				 (addr == 8'd12) ? 8'd1 :
				 (addr == 8'd13) ? 8'd0 :
				 (addr == 8'd14) ? 8'd0 : 8'd0;

endmodule


module FSM(fclk, reset, en, CLK, Din, CS, addr, data);
	input fclk, reset, en;
	input [7:0] addr, data;
	output CLK, Din, CS;
	
	reg CLK, Din, CS;
	reg [1:0] state;
	reg [3:0] cnt;
	reg [1:0] cycle;
	
	parameter Idle = 2'b00, Address = 2'b01, TxData = 2'b10, Finished = 2'b11;
	
	always @(posedge fclk or posedge reset)begin
		if(reset) begin
			state <= Idle;
			cycle <= 2'd0;
			CS <= 1'b1;
		end
		else begin
			if(en) begin
				case(state)
					Idle:begin cnt <= 3'd7; CS <= 0; state <= Address; end
					Address:begin
							 if(cycle == 2'd0) begin 
								Din <= addr[cnt]; 
								cycle <= cycle + 1; 
							 end
							 else if(cycle == 2'd1) begin 
								CLK <= 1; 
								cycle <= cycle + 1; 
							 end
							 else begin 
								CLK <= 0; 
								cycle <= 2'd0; 
								if(cnt == 4'd0) begin state <= TxData; cnt <= 7; end
								else cnt <= cnt - 1;
							end
					end		 
	
					TxData:begin
							if(cycle == 2'd0) begin 
								Din <= data[cnt]; 
								cycle <= cycle + 1; 
							end
							else if(cycle == 2'd1) begin 
								CLK <= 1; 
								cycle <= cycle + 1; 
							end
							else begin 
								CLK <= 0; 
								cycle <= 2'd0; 
								if(cnt == 4'd0) begin state <= Finished; cnt <= 7; end
								else cnt <= cnt - 1;
							end
					end
					Finished:begin CS <= 1; state <= Idle; end
				endcase
			end
		end
	end
endmodule
