`timescale 1ns / 1ps

module uart_tx(

    input  wire       clk,
    input  wire       rst_n,

    input  wire       tx_enable,
    input  wire [7:0] tx_data,

    output wire       tx,
    output wire       busy

);

    wire baud_tick;
    wire parity_bit;
    wire [3:0] baud_count;

    wire load;
    wire shift;

    //-----------------------------------------
    // Baud Generator
    //-----------------------------------------
    baud_generator baud_gen (
    .clk(clk),
    .rst_n(rst_n),
    .baud_tick(baud_tick),
    .baud_count(baud_count)
);

    //-----------------------------------------
    // Parity Generator
    //-----------------------------------------
    parity_generator parity_gen (
        .tx_data(tx_data),
        .parity_bit(parity_bit)
    );

    //-----------------------------------------
    // TX FSM
    //-----------------------------------------
    tx_fsm controller (
        .clk(clk),
        .rst_n(rst_n),
        .baud_tick(baud_tick),
        .tx_enable(tx_enable),
        .load(load),
        .shift(shift),
        .busy(busy)
    );

    //-----------------------------------------
    // PISO
    //-----------------------------------------
    piso shift_register (
        .clk(clk),
        .rst_n(rst_n),
        .load(load),
        .shift(shift),
        .tx_data(tx_data),
        .parity_bit(parity_bit),
        .tx(tx)
    );

endmodule