module ifu_cu (input clk,reset,flush,write_en,
               input [31:0] pc_if,instruction_if,
               output reg [31:0] pc_cu,instruction_cu);
    
   

   always@(posedge clk)begin
    
    if (flush || reset)begin
        pc_cu<=0;
        instruction_cu<=0;
    end
    else if (write_en)begin
        pc_cu<=pc_if;
        instruction_cu<=instruction_if;
    end

   end


endmodule