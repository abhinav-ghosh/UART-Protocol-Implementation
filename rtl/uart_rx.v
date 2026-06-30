`timescale 1ns / 1ps

module uart_rx(

    input  wire       clk,
    input  wire       rst_n,

    input  wire       rx,

    output wire [7:0] rx_data,
    output wire       parity_error,
    output wire       busy

);

    //----------------------------------------------------------
    // Internal Signals
    //----------------------------------------------------------

    wire start_detect_bit;

    wire shift;
    wire load;

    wire received_parity;

    //----------------------------------------------------------
    // Negative Edge Detector
    //----------------------------------------------------------

    neg_edge_detector edge_detector(

        .clk(clk),
        .rst_n(rst_n),

        .rx(rx),

        .neg_edge(start_detect_bit)

    );

    //----------------------------------------------------------
    // Receiver FSM
    //----------------------------------------------------------

    rx_fsm receiver_fsm(

        .clk(clk),
        .rst_n(rst_n),

        .start_detect_bit(start_detect_bit),
        .serial_data_in(rx),

        .shift(shift),
        .load(load),
        .busy(busy)

    );

    //----------------------------------------------------------
    // SIPO
    //----------------------------------------------------------

    sipo shift_register(

        .clk(clk),
        .rst_n(rst_n),

        .shift(shift),
        .load(load),

        .rx(rx),

        .rx_data(rx_data),
        .received_parity(received_parity)

    );

    //----------------------------------------------------------
    // Parity Checker
    //----------------------------------------------------------

    parity_checker checker(

        .rx_data(rx_data),
        .received_parity(received_parity),

        .parity_error(parity_error)

    );

endmodule