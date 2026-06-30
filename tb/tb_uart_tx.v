`timescale 1ns / 1ps

module tb_uart_tx;

    reg clk;
    reg rst_n;

    reg tx_enable;
    reg [7:0] tx_data;

    wire tx;
    wire busy;

    //----------------------------------------
    // DUT
    //----------------------------------------

    uart_tx uut(

        .clk(clk),
        .rst_n(rst_n),

        .tx_enable(tx_enable),
        .tx_data(tx_data),

        .tx(tx),
        .busy(busy)

    );

    //----------------------------------------
    // 64 MHz Clock
    //----------------------------------------

    initial
        clk = 0;

    always #5 clk = ~clk;

    //----------------------------------------
    // Test
    //----------------------------------------

    initial
    begin

        $dumpfile("uart_tx.vcd");
        $dumpvars(0,tb_uart_tx);

        rst_n = 0;
        tx_enable = 0;
        tx_data = 8'b00000000;

        #20;

        rst_n = 1;

        #20;

        //----------------------------------
        // Send one byte
        //----------------------------------

        tx_data = 8'b10101010;

        tx_enable = 1;

        #10;

        tx_enable = 0;

        //----------------------------------

        #4000;

        $finish;

    end

endmodule