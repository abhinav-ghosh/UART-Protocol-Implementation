`timescale 1ns / 1ps

module tx_fsm(

    input  wire clk,
    input  wire rst_n,

    input  wire baud_tick,
    input  wire tx_enable,

    output reg load,
    output reg shift,
    output reg busy

);

    //----------------------------------------------------------
    // State Encoding
    //----------------------------------------------------------
    localparam ST_IDLE  = 2'b00;
    localparam ST_LOAD  = 2'b01;
    localparam ST_SHIFT = 2'b10;
    localparam ST_WAIT  = 2'b11;

    reg [1:0] state;
    reg [1:0] next_state;

    reg [3:0] bit_count;

    //----------------------------------------------------------
    // State Register
    //----------------------------------------------------------
    always @(posedge clk or negedge rst_n)
    begin
        if(!rst_n)
        begin
            state     <= ST_IDLE;
            bit_count <= 4'd0;
        end
        else
        begin
            state <= next_state;

            // Count transmitted bits
            if(state == ST_SHIFT && baud_tick)
                bit_count <= bit_count + 1'b1;
            else if(state == ST_IDLE)
                bit_count <= 4'd0;
        end
    end

    //----------------------------------------------------------
    // Next State Logic
    //----------------------------------------------------------
    always @(*)
    begin

        next_state = state;

        case(state)

            //----------------------------------
            ST_IDLE:
            //----------------------------------
            begin
                if(tx_enable)
                    next_state = ST_LOAD;
            end

            //----------------------------------
            ST_LOAD:
            //----------------------------------
            begin
                next_state = ST_SHIFT;
            end

            //----------------------------------
            ST_SHIFT:
            //----------------------------------
            begin
                if(baud_tick && bit_count == 4'd10)
                    next_state = ST_WAIT;
            end

            //----------------------------------
            ST_WAIT:
            //----------------------------------
            begin
                next_state = ST_IDLE;
            end

            default:
                next_state = ST_IDLE;

        endcase

    end

    //----------------------------------------------------------
    // Output Logic
    //----------------------------------------------------------
    always @(*)
    begin

        load  = 1'b0;
        shift = 1'b0;
        busy  = 1'b0;

        case(state)

            ST_IDLE:
            begin
                busy = 1'b0;
            end

            ST_LOAD:
            begin
                busy = 1'b1;
                load = 1'b1;
            end

            ST_SHIFT:
            begin
                busy  = 1'b1;
                shift = baud_tick;
            end

            ST_WAIT:
            begin
                busy = 1'b0;
            end

        endcase

    end

endmodule