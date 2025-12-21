module register (input clk,reset,load,wr1,wr2,wr3,wr_en,
                 input [31:0]result,memory,
                 input [4:0]rs1,rs2,rd,
                 output  [31:0]data1,data2,
                 output  [31:0] data3);
                 
integer i;

reg [31:0]register[0:31];

    
assign  data1=(wr1)?register[rs1]:0; 
assign  data2=(wr2)?register[rs2]:0;
assign  data3=(wr3)?register[rs2]:0;



always @ (posedge clk)begin

if (reset)begin
  for (i=0;i<32;i=i+1)begin
  register[i]<=i;
  end
end


else if (load) register[rd]<=memory;

else register[rd]<=result;




end
endmodule






             

