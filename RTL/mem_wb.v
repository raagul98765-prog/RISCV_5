module mem_wb ( input clk,reset,write_en,
                input [31:0]memory,
                input [31:0] result_mem,
                input load_mem,
                input [4:0]rd_mem,
                output reg [31:0]memory_wb,
                output reg [31:0] result_wb,
                output reg load_wb,
                output reg [4:0]rd_wb);


always @ (posedge clk)begin

if (reset) begin
    memory_wb<=0;
    result_wb<=0;
    load_wb<=0;
    rd_wb<=0;
    
end

else if (write_en)begin
    memory_wb<=memory;
    result_wb<=result_mem;
    load_wb<=load_mem;
    rd_wb<=rd_mem;
end

end

endmodule

