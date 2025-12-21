module alu_mem (input clk,reset,write_en,
                input  [31:0] data3_alu,
                input [31:0] result,
                input  load,
                input  [31:0]mem_addr,
                input [4:0] rd_alu,
                output reg [31:0]data3_mem,
                output reg [31:0] result_mem,
                output reg load_mem,
                output reg [31:0] mem_addr_mem,
                output reg [4:0]rd_mem);


    always @ (posedge clk)begin
        if (reset)begin
             data3_mem<=0;
             load_mem<=0;
             result_mem<=0;
             rd_mem<=0;
             mem_addr_mem<=0;
        end

        else begin
             data3_mem<=data3_alu;
             load_mem<=load;
             result_mem<=result;
             rd_mem<=rd_alu;
             mem_addr_mem<=mem_addr;
            
        end

    
    end


endmodule