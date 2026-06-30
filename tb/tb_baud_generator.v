`timescale 1ns / 1ps

module tb_baud_generator;

reg clk;
reg rst_n;
wire baud_tick;

baud_generator uut(
    .clk(clk),
    .rst_n(rst_n),
    .baud_tick(baud_tick)
);

// 100 MHz simulation clock (10 ns period)
always #5 clk = ~clk;

initial
begin
    clk = 0;
    rst_n = 0;

    #20;
    rst_n = 1;

    #500;

    $finish;
end

initial
begin
    $dumpfile("baud_generator.vcd");
    $dumpvars(0, tb_baud_generator);
end

endmodule