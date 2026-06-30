`timescale 1ns / 1ps

module tb_uart_top;

    reg clk;
    reg rst_n;

    reg tx_enable;
    reg [7:0] tx_data;

    wire [7:0] rx_data;

    wire tx_busy;
    wire rx_busy;

    wire parity_error;

    //----------------------------------------------------------
    // DUT
    //----------------------------------------------------------

    uart_top uut(

        .clk(clk),
        .rst_n(rst_n),

        .tx_enable(tx_enable),
        .tx_data(tx_data),

        .rx_data(rx_data),

        .tx_busy(tx_busy),
        .rx_busy(rx_busy),

        .parity_error(parity_error)

    );

    //----------------------------------------------------------
    // 64 MHz Clock
    //----------------------------------------------------------

    initial
        clk = 0;

    always #5 clk = ~clk;

    //----------------------------------------------------------
    // Test
    //----------------------------------------------------------

    initial
    begin

        $dumpfile("uart_top.vcd");
        $dumpvars(0,tb_uart_top);

        //--------------------------------------
        // Reset
        //--------------------------------------

        rst_n = 0;
        tx_enable = 0;
        tx_data = 8'h00;

        #20;

        rst_n = 1;

        #20;

        //--------------------------------------
        // Transmit One Byte
        //--------------------------------------

        tx_data = 8'b10101010;

        tx_enable = 1;

        #10;

        tx_enable = 0;

        //--------------------------------------

        #5000;

        $display("--------------------------------");
        $display("TX DATA : %b",tx_data);
        $display("RX DATA : %b",rx_data);
        $display("PARITY ERROR : %b",parity_error);
        $display("--------------------------------");

        $finish;

    end

endmodule