module top (input clk,reset,write_en);


wire beq,bneq,bge,ble,jump;
wire [31:0] immi_address,immi_address_jump;
wire [31:0]pc_in;
wire [31:0] pc_if,instruction_code;

wire flush;
wire [31:0] instruction_if,instruction_cu;
wire [31:0] pc_cu;

wire [5:0]instruction;
wire [31:0]immi;
wire wr1,wr2,wr3;
wire [4:0] rs1,rs2,rd;

wire load;
wire [31:0]result,memory;
wire [31:0]data1,data2;
wire [31:0]data3;
wire [5:0]instruction_alu;

wire [31:0]data1_alu,data2_alu,data3_alu,pc_alu,immi_alu;

wire [31:0] mem_addr;

wire [4:0]rd_alu,rd_mem;
wire [31:0]data3_mem;
wire [31:0] result_mem;
wire load_mem;
wire [31:0] mem_addr_mem;

 wire [31:0]memory_wb;
 wire [31:0] result_wb;
 wire  load_wb;
 wire [4:0]rd_wb;

ifu fetch(clk,reset,beq,bneq,bge,ble,jump,pc_alu,instruction_code,immi_address,immi_address_jump,pc_in,pc_if,instruction_if);
imu mem (pc_in,reset,instruction_code);
ifu_cu p1(clk,reset,flush,write_en,pc_if,instruction_if,pc_cu,instruction_cu);
cu control (instruction_cu,instruction,immi,wr1,wr2,wr3,rs1,rs2,rd);
register regg (clk,reset,load_wb,wr1,wr2,wr3,wr_en_wb,result_wb,memory_wb,rs1,rs2,rd_wb,data1,data2,data3);
cu_alu p2 (clk,reset,flush,write_en,instruction,data1,data2,data3,pc_cu,immi,rd,rs1,rs2,result,instruction_alu,data1_alu,data2_alu,data3_alu,pc_alu,immi_alu,rd_alu);
alu exe(pc_cu,instruction_alu,data1_alu,data2_alu,immi_alu,mem_addr,immi_address,immi_address_jump,result, beq, bneq, bge, ble, jump, load,flush);
alu_mem p3 (clk,reset,write_en,data3_alu,result,load,mem_addr,rd_alu,data3_mem,result_mem,load_mem,mem_addr_mem,rd_mem);
data_mem memo(clk,reset,load_mem,mem_addr_mem,data3_mem,memory);
mem_wb wb(clk,reset,write_en,memory,result_mem,load_mem,rd_mem,memory_wb,result_wb,load_wb,rd_wb);


    


endmodule