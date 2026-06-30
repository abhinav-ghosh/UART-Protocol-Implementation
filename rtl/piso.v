`timescale 1ns / 1ps

module piso(

    input  wire       clk,
    input  wire       rst_n,

    input  wire       load,
    input  wire       shift,

    input  wire [7:0] tx_data,
    input  wire       parity_bit,

    output wire       tx

);

    // UART Frame
    // --------------------------------------------
    // Bit10 : Stop Bit
    // Bit9  : Parity Bit
    // Bit8  : D7
    // Bit7  : D6
    // Bit6  : D5
    // Bit5  : D4
    // Bit4  : D3
    // Bit3  : D2
    // Bit2  : D1
    // Bit1  : D0
    // Bit0  : Start Bit
    // --------------------------------------------

    reg [10:0] shift_reg;

    // UART TX line always outputs the LSB
    assign tx = shift_reg[0];

    always @(posedge clk or negedge rst_n)
    begin

        if(!rst_n)
        begin
            // UART idle line is HIGH
            shift_reg <= 11'h7FF;
        end

        else
        begin

            //----------------------------------------
            // Load complete UART frame
            //----------------------------------------
            if(load)
            begin

                shift_reg <= {
                                1'b1,          // Stop Bit
                                parity_bit,    // Odd Parity
                                tx_data,       // D7 ... D0
                                1'b0           // Start Bit
                             };

            end

            //----------------------------------------
            // Shift right
            //----------------------------------------
            else if(shift)
            begin

                shift_reg <= {
                                1'b1,          // Maintain idle HIGH
                                shift_reg[10:1]
                             };

            end

        end

    end

endmodule