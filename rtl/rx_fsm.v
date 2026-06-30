`timescale 1ns / 1ps

module rx_fsm(

    input  wire clk,
    input  wire rst_n,

    input  wire start_detect_bit,
    input  wire serial_data_in,

    output reg shift,
    output reg load,
    output reg busy

);

    //----------------------------------------------------------
    // States
    //----------------------------------------------------------

    localparam IDLE      = 3'd0;
    localparam HALF_WAIT = 3'd1;
    localparam SHIFT     = 3'd2;
    localparam LOAD      = 3'd3;
    localparam WAIT      = 3'd4;

    reg [2:0] state;

    //----------------------------------------------------------
    // Counters
    //----------------------------------------------------------

    reg [4:0] sample_count;
    reg [3:0] bit_count;

    //----------------------------------------------------------
    // FSM
    //----------------------------------------------------------

    always @(posedge clk or negedge rst_n)
    begin

        if(!rst_n)
        begin

            state <= IDLE;

            sample_count <= 5'd0;
            bit_count    <= 4'd0;

            shift <= 1'b0;
            load  <= 1'b0;
            busy  <= 1'b0;

        end

        else
        begin

            //--------------------------------------------------
            // Default Outputs
            //--------------------------------------------------

            shift <= 1'b0;
            load  <= 1'b0;

            case(state)

            //--------------------------------------------------
            // IDLE
            //--------------------------------------------------

            IDLE:
            begin

                busy <= 1'b0;

                sample_count <= 5'd0;
                bit_count    <= 4'd0;

                if(start_detect_bit)
                begin
                    busy <= 1'b1;
                    state <= HALF_WAIT;
                end

            end

            //--------------------------------------------------
            // Wait Half Bit
            //--------------------------------------------------

            HALF_WAIT:
            begin

                if(sample_count == 5'd7)
                begin

                    if(serial_data_in == 1'b0)
                    begin
                        // Sample START bit immediately
                        shift <= 1'b1;

                        sample_count <= 5'd0;
                        bit_count    <= 4'd0;

                        state <= SHIFT;
                    end
                    else
                    begin
                        state <= IDLE;
                    end

                end
                else
                begin
                    sample_count <= sample_count + 1'b1;
                end

            end

            //--------------------------------------------------
            // Receive Remaining Bits
            //--------------------------------------------------

            SHIFT:
            begin

                if(sample_count == 5'd15)
                begin

                    sample_count <= 5'd0;

                    shift <= 1'b1;

                    if(bit_count == 4'd10)
                    begin
                        state <= LOAD;
                    end
                    else
                    begin
                        bit_count <= bit_count + 1'b1;
                    end

                end
                else
                begin
                    sample_count <= sample_count + 1'b1;
                end

            end

            //--------------------------------------------------
            // LOAD
            //--------------------------------------------------

            LOAD:
            begin

                load <= 1'b1;

                state <= WAIT;

            end

            //--------------------------------------------------
            // WAIT
            //--------------------------------------------------

            WAIT:
            begin

                busy <= 1'b0;

                state <= IDLE;

            end

            default:
            begin
                state <= IDLE;
            end

            endcase

        end

    end

endmodule