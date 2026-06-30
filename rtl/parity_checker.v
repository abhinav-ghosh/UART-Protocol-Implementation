`timescale 1ns / 1ps

module parity_checker(

    input  wire [7:0] rx_data,
    input  wire       received_parity,

    output wire       parity_error

);

    //----------------------------------------------------------
    // Odd Parity Check
    //----------------------------------------------------------

    wire calculated_parity;

    // Same equation used in transmitter
    assign calculated_parity = ~(^rx_data);

    // Error if received parity doesn't match calculated parity
    assign parity_error = (calculated_parity != received_parity);

endmodule