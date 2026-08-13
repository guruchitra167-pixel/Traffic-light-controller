
---

# 2. Verilog Code — `traffic_light_controller.v`

This version uses **5 clock cycles for RED, 5 for GREEN, and 2 for YELLOW**.

```verilog
module traffic_light_controller (
    input  clk,
    input  reset,

    output reg red,
    output reg yellow,
    output reg green
);

    // State definitions
    parameter RED_STATE    = 2'b00;
    parameter GREEN_STATE  = 2'b01;
    parameter YELLOW_STATE = 2'b10;

    reg [1:0] state;
    reg [3:0] count;

    always @(posedge clk or posedge reset) begin

        if (reset) begin
            state <= RED_STATE;
            count <= 4'd0;
        end

        else begin

            case (state)

                // -----------------
                // RED STATE
                // -----------------
                RED_STATE: begin

                    if (count < 4'd4) begin
                        count <= count + 1'b1;
                    end

                    else begin
                        count <= 4'd0;
                        state <= GREEN_STATE;
                    end

                end

                // -----------------
                // GREEN STATE
                // -----------------
                GREEN_STATE: begin

                    if (count < 4'd4) begin
                        count <= count + 1'b1;
                    end

                    else begin
                        count <= 4'd0;
                        state <= YELLOW_STATE;
                    end

                end

                // -----------------
                // YELLOW STATE
                // -----------------
                YELLOW_STATE: begin

                    if (count < 4'd1) begin
                        count <= count + 1'b1;
                    end

                    else begin
                        count <= 4'd0;
                        state <= RED_STATE;
                    end

                end

                default: begin
                    state <= RED_STATE;
                    count <= 4'd0;
                end

            endcase

        end

    end

    // Output logic
    always @(*) begin

        red    = 1'b0;
        yellow = 1'b0;
        green  = 1'b0;

        case (state)

            RED_STATE:
                red = 1'b1;

            GREEN_STATE:
                green = 1'b1;

            YELLOW_STATE:
                yellow = 1'b1;

            default:
                red = 1'b1;

        endcase

    end

endmodule