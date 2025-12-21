module cu_alu (input clk,reset,flush,write_en,
               input [5:0]instruction,
               input [31:0]data1,data2,
               input [31:0] data3,
               input [31:0]pc_cu,
               input [31:0]immi,
               input [4:0]rd,rs1,rs2,
               input [31:0]result,
               output reg [5:0]instruction_alu,
               output reg [31:0]data1_alu,data2_alu,
               output reg [31:0] data3_alu,
               output reg [31:0]pc_alu,
               output reg [31:0]immi_alu,
               output reg [4:0]rd_alu);


always @  (posedge clk)begin
    if (reset || flush) begin
       
       data1_alu<=0;
       data2_alu<=0;
       data3_alu<=0;
       pc_alu<=0;
       instruction_alu<=6'b111111;
       immi_alu<=0;
       rd_alu<=0;
    
    end

    else if (write_en)begin

        data3_alu<=data3;
        instruction_alu<=instruction;
        pc_alu<=pc_cu;
        immi_alu<=immi;
        rd_alu<=rd;

        if (rs1 == rd_alu ) 
            data1_alu<=result;

        else 
            data1_alu<=data1;


        if (rs2 == rd_alu ) 

        data2_alu=result;   

        else data2_alu<=data2;

    end

end


endmodule