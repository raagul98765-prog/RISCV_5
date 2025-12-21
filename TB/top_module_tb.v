module top_module_tb ();
    reg clk,reset,write_en;

    top uut (clk,reset,write_en);
    always #5 clk=~clk;

    initial begin

        $dumpfile("top.vcd");
        $dumpvars(0);

        clk=0;reset=0;@(negedge clk);
        reset=1;@(negedge clk);reset=0;write_en=1;
    end
endmodule