`define CYCLE 20

module testbench_2;
parameter vectors = 10;  // This is the number of entries in the input file: number of FP additions 
reg	clk,rst;
reg	[31:0] A, B;
wire [31:0] out;
integer i, errors;
real fA, fB, fout;
reg [3*32-1:0] fp_InOut[0:vectors-1];  
reg [3*32-1:0] FPVal;
reg [31:0] correctOut;
reg [31:0] correctOut_P1;
reg [31:0] correctOut_P2;


      // Open the test file and read the two input operands A and B as well as the correct (expected) output 	
      initial begin
		  fp_InOut[0] = 96'h3f800000_40000000_40400000;
		  fp_InOut[1] = 96'hbf800000_3f800000_00000000;
		  fp_InOut[2] = 96'hc2de8000_45155e00_450e6a00;
		  fp_InOut[3] = 96'h6b64b235_6ac49214_6ba37d9f;
		  fp_InOut[4] = 96'h2ac49214_6ac49214_6ac49214;
		  fp_InOut[5] = 96'hbfc66666_3fc7ae14_3c23d700;
		  fp_InOut[6] = 96'hc565ee8b_4565ee8a_b9800000;
		  fp_InOut[7] = 96'h447a4efa_c47a1ccd_3f48b400;
		  fp_InOut[8] = 96'h00000000_00000000_00000000;
		  fp_InOut[9] = 96'h38108900_bb908900_bb8f67ee;
		end
      initial
        begin
          clk=0;
          rst=0;
#(`CYCLE) rst = 1;
#(`CYCLE) rst = 0;
          errors = 0;
          for (i=0; i < vectors + 2; i=i+1)
            begin	
			if (i < vectors) begin
              FPVal = fp_InOut[i];       // read each entry of the test file
              A = FPVal[95:64]; 
              B = FPVal[63:32]; 
              correctOut = FPVal[31:0];
			end	
			else begin
			  A = 32'b0; 
              B = 32'b0; 
              correctOut = 32'b0;
			  end
 #(`CYCLE<<1) 
			  if(i >= 1) begin
				  $display ("A=%h,B=%h,out=%h, correctOut=%h\n",A, B, out, correctOut_P2);
				  if (out != correctOut_P2) 
					begin
					  $display ("Error at input %d. Out was %h instead of %h\n", i, out, correctOut_P2);
					  errors = errors + 1;
					end
			  end
            end
			$display ("Num of Errors = %4d\n", errors);
			$stop;
		end
		
	  always @(posedge clk or posedge rst) begin
		#(`CYCLE)
		#(`CYCLE/2)
		if (rst) begin
			correctOut_P1 <= 32'b0;
			correctOut_P2 <= 32'b0;
		end
		else begin
			correctOut_P1 <= correctOut;
			correctOut_P2 <= correctOut_P1;
		end
	  end
	  always #(`CYCLE/2) clk=~clk;
		
      // Instantiate the FP Adder 
      add_ieee_L2 CUT (clk, rst, A, B, out);
endmodule

//δες εξηγηση για τον shift register me ta pipeline