`timescale 1ns / 1ps

module tb_parity_generator;

reg  [7:0] tx_data;
wire parity_bit;

parity_generator uut(
    .tx_data(tx_data),
    .parity_bit(parity_bit)
);

initial
begin

    $dumpfile("parity_generator.vcd");
    $dumpvars(0, tb_parity_generator);

    tx_data = 8'b10101010;
    #20;

    tx_data = 8'b11110000;
    #20;

    tx_data = 8'b10111010;
    #20;

    tx_data = 8'b00000000;
    #20;

    tx_data = 8'b11111111;
    #20;

    $finish;

end

endmodule