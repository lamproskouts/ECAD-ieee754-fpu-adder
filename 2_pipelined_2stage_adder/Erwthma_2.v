module add_ieee_L2(clk, reset,  In_num1, In_num2, out);
	input [31:0] In_num1, In_num2;
	input reset, clk;
	output [31:0] out;
	
	reg [31:0] num1;
	reg [31:0] num2;
	reg [31:0] out;
	
	always @(posedge clk or posedge reset)
	begin
		if(reset) begin
			num1 <= 0;
			num2 <= 0;
		end
		else begin
			num1 <= In_num1;
			num2 <= In_num2;
		end
	end
	
	wire [7:0] dif;
	wire [7:0] E;
	wire h_b_1;
	wire h_b_2;
	wire check;
	wire flag;
	wire bigger_magn;
	wire res_sign;
	wire [23:0] M_sh_1;
	wire [23:0] M_sh_2;
	wire [24:0] M_2s_1;
	wire [24:0] M_2s_2;
	wire [24:0] fst_result;
	wire [4:0] shift;
	wire [7:0] fin_E;
	wire [24:0] fin_M;
	wire [31:0] fin_result;
	
	
	
	assign check = ((num1[30:0] == 31'b0) && (num2[30:0] == 31'b0)) ? 0 :
				   ((num1[31] != num2[31]) && (num1[30:0] == num2[30:0])) ? 0 : 1;
				   
	assign bigger_magn = (num1[30:23] > num2[30:23]) ? 0 :
					(num1[30:23] < num2[30:23]) ? 1 :
					(num1[22:0] > num2[22:0]) ? 0 : 1;
					
	assign res_sign = (num1[31] == num2[31]) ? num1[31]:
					  (bigger_magn == 0) ? num1[31] : num2[31];
	
	assign E = (num1[30:23] > num2[30:23]) ? num1[30:23] : num2[30:23];
	
	assign dif = (num1[30:23] > num2[30:23]) ? (num1[30:23] - num2[30:23]) : num2[30:23] - num1[30:23];
	
	assign h_b_1 = (num1[30:23] == 8'b0) ? 1'b0 : 1'b1;
	
	assign h_b_2 = (num2[30:23] == 8'b0) ? 1'b0 : 1'b1;
	
	assign M_sh_1 = (num1[30:23] < num2[30:23]) ? {h_b_1,num1[22:0]} >> dif : {h_b_1,num1[22:0]};
				  
	assign M_sh_2 = (num1[30:23] > num2[30:23]) ? {h_b_2,num2[22:0]} >> dif : {h_b_2,num2[22:0]};
	
	assign M_2s_1 = (num1[31] == 1'b0) ? {1'b0,M_sh_1} : (~{1'b0,M_sh_1}) + 1;
	
	assign M_2s_2 = (num2[31] == 1'b0) ? {1'b0,M_sh_2} : (~{1'b0,M_sh_2}) + 1;
	
	assign fst_result = (res_sign == 0) ? M_2s_1 + M_2s_2 : (~(M_2s_1 + M_2s_2)) + 1;
	
	reg check_2;
	reg [7:0] E_2;
	reg [24:0] fst_result_2;
	reg res_sign_2;
	
	always @(posedge clk or posedge reset) begin
		if(reset) begin
			check_2 <= 0;
			E_2 <= 8'b0;
			fst_result_2 <= 25'b0;
			res_sign_2 <= 0;
		end
		else begin
			check_2 <= check;
			E_2 <= E;
			fst_result_2 <= fst_result;
			res_sign_2 <= res_sign;
		end
	end
	
	assign shift = (fst_result_2[24] == 1) ? 30 :
				   (fst_result_2[23] == 1) ? 0 :
				   (fst_result_2[22] == 1) ? 1 :
				   (fst_result_2[21] == 1) ? 2 :
				   (fst_result_2[20] == 1) ? 3 :
				   (fst_result_2[19] == 1) ? 4 :
				   (fst_result_2[18] == 1) ? 5 :
				   (fst_result_2[17] == 1) ? 6 :
				   (fst_result_2[16] == 1) ? 7 :
				   (fst_result_2[15] == 1) ? 8 :
				   (fst_result_2[14] == 1) ? 9 :
				   (fst_result_2[13] == 1) ? 10 :
				   (fst_result_2[12] == 1) ? 11 :
				   (fst_result_2[11] == 1) ? 12 :
				   (fst_result_2[10] == 1) ? 13 :
				   (fst_result_2[9] == 1) ? 14 :
				   (fst_result_2[8] == 1) ? 15 :
				   (fst_result_2[7] == 1) ? 16 :
				   (fst_result_2[6] == 1) ? 17 :
				   (fst_result_2[5] == 1) ? 18 :
				   (fst_result_2[4] == 1) ? 19 :
				   (fst_result_2[3] == 1) ? 20 :
				   (fst_result_2[2] == 1) ? 21 :
				   (fst_result_2[1] == 1) ? 22 : 23;
				   
	assign fin_M = (shift == 30) ? fst_result_2 >> 1 : fst_result_2 << shift;
	assign fin_E = (shift == 30) ? E_2 + 1 :
				   (E_2 > shift) ? E_2 - shift : 8'b0;
				   
	assign fin_result = (check_2 == 0) ? 32'b0 : {res_sign_2,fin_E,fin_M[22:0]};
	
	always @(posedge clk or posedge reset)
	begin
		if(reset) begin
			out <=0;
		end
		else begin
			out <= fin_result;
		end
	end

endmodule	



