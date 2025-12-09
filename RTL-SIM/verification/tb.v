`timescale 1ns/1ps


module tb;

reg clk,rst,mode;
wire [4:0] cnt;


always #5 clk = ~clk ;

counter dut(
    .rst(rst),
    .clk(clk),
    .cnt(cnt),
    .mode(mode)
);

initial begin

    $dumpfile("sim_output.vcd");
    $dumpvars(0,tb);
    #1000;
    $finish;

end

initial begin
    clk = 0;
    rst = 0;
    mode = 0;
    #11;
    rst = 1;

    #60
    mode = 1;
end


endmodule
