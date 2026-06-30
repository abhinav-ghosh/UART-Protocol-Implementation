`timescale 1ns / 1ps

module uart_top(

    input  wire       clk,
    input  wire       rst_n,

    input  wire       tx_enable,
    input  wire [7:0] tx_data,

    output wire [7:0] rx_data,

    output wire       tx_busy,
    output wire       rx_busy,

    output wire       parity_error

);

    //----------------------------------------------------------
    // Internal UART Line
    //----------------------------------------------------------

    wire tx_line;

    //----------------------------------------------------------
    // UART Transmitter
    //----------------------------------------------------------

    uart_tx transmitter(

        .clk(clk),
        .rst_n(rst_n),

        .tx_enable(tx_enable),
        .tx_data(tx_data),

        .tx(tx_line),
        .busy(tx_busy)

    );

    //----------------------------------------------------------
    // UART Receiver
    //----------------------------------------------------------

    uart_rx receiver(

        .clk(clk),
        .rst_n(rst_n),

        .rx(tx_line),

        .rx_data(rx_data),
        .parity_error(parity_error),
        .busy(rx_busy)

    );

endmodule