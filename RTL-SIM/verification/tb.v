`timescale 1ns/1ps


module tb;

reg clk,reset;
reg [3:0] req_i;
wire [3:0] mask;
wire [3:0] gnt_o;


always #5 clk = ~clk ;

arbiter dut(
    .reset(reset),
    .clk(clk),
    .req_i(req_i),
    .mask(mask),
    .gnt_o(gnt_o)
);

initial begin

    $dumpfile("sim_output.vcd");
    $dumpvars(0,tb);
    #1000;
    $finish;

end

initial begin
    clk = 0;
    reset = 0;
    req_i = 4'b0;
    #10;
    reset = 1;
    #5
    req_i = 4'b1111;
    #50
    req_i = 4'b0010;
    #10
    req_i = 4'b1011;
    #10
    req_i = 4'b1101;
    #10
    req_i = 4'b0;
    #10
    $finish;
end


endmodule
