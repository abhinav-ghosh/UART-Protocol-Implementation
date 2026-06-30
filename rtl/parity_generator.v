`timescale 1ns / 1ps

module parity_generator(
    input  wire [7:0] tx_data,
    output wire       parity_bit
);

    // Odd parity:
    // parity_bit = 1 when tx_data contains an even number of 1's
    // parity_bit = 0 when tx_data contains an odd number of 1's

    assign parity_bit = ~(^tx_data);

endmodule