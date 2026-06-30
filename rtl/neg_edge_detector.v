`timescale 1ns / 1ps

module neg_edge_detector(

    input  wire clk,
    input  wire rst_n,

    input  wire rx,

    output wire neg_edge

);

    reg rx_d;

    //------------------------------------------
    // Delay RX by one clock
    //------------------------------------------
    always @(posedge clk or negedge rst_n)
    begin
        if(!rst_n)
            rx_d <= 1'b1;     // UART idle is HIGH
        else
            rx_d <= rx;
    end

    //------------------------------------------
    // Detect falling edge
    //------------------------------------------
    assign neg_edge = rx_d & ~rx;

endmodule