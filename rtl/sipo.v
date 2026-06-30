`timescale 1ns / 1ps

module sipo(

    input  wire       clk,
    input  wire       rst_n,

    input  wire       shift,
    input  wire       load,

    input  wire       rx,

    output reg [7:0]  rx_data,
    output reg        received_parity

);

    //----------------------------------------------------------
    // Temporary 11-bit shift register
    //----------------------------------------------------------

    reg [10:0] shift_reg;

    //----------------------------------------------------------
    // Shift Register
    //----------------------------------------------------------

    always @(posedge clk or negedge rst_n)
    begin

        if(!rst_n)
        begin

            shift_reg <= 11'd0;
            rx_data <= 8'd0;
            received_parity <= 1'b0;

        end

        else
        begin

            //--------------------------------------
            // Shift incoming serial bit
            //--------------------------------------

            if(shift)
            begin

                shift_reg <= {rx, shift_reg[10:1]};

            end

            //--------------------------------------
            // Extract received frame
            //--------------------------------------

            if(load)
            begin

                // Data bits D7...D0
                rx_data <= shift_reg[7:0];

                // Parity bit
                received_parity <= shift_reg[9];

            end

        end

    end

endmodule