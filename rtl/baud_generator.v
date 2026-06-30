`timescale 1ns / 1ps

module baud_generator #(
    parameter CLK_FREQ  = 64000000,
    parameter BAUD_RATE = 4000000
)(
    input  wire clk,
    input  wire rst_n,

    output reg  baud_tick,
    output reg [3:0] baud_count
);

    localparam integer DIVISOR = CLK_FREQ / BAUD_RATE;

    always @(posedge clk or negedge rst_n)
    begin
        if(!rst_n)
        begin
            baud_count <= 4'd0;
            baud_tick  <= 1'b0;
        end

        else
        begin

            if(baud_count == DIVISOR-1)
            begin
                baud_count <= 4'd0;
                baud_tick  <= 1'b1;
            end
            else
            begin
                baud_count <= baud_count + 1'b1;
                baud_tick  <= 1'b0;
            end

        end
    end

endmodule