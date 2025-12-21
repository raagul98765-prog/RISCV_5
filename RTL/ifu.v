module ifu (input clk,reset,
            input beq, bneq, bge, ble, jump,
            input [31:0]pc_alu,
            input [31:0]instruction_code,
            input [31:0] immi_address,immi_address_jump,
            output  reg [31:0]pc_in,
            output [31:0] pc_if,instruction_if);
            



  assign  pc_if=pc_in;
  assign  instruction_if=instruction_code;


always @(posedge clk)begin
if (reset) begin 
pc_in<=0;
end


else if (beq | bneq | bge |ble) pc_in<=pc_alu+immi_address;

else if (jump)   pc_in<= pc_alu + immi_address_jump;

else pc_in<=pc_in+4;



end
endmodule





