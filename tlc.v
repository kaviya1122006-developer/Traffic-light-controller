`timescale 1ns/1ps

module tlc(clk, reset, red, green, yellow);

input clk;
input reset;

output reg red;
output reg green;
output reg yellow;

// State declaration
parameter red_state    = 2'b00;
parameter yellow_state = 2'b01;
parameter green_state  = 2'b10;

// State register
reg [1:0] state;

// State transition
always @(posedge clk or posedge reset)
begin
    if (reset)
        state <= red_state;
    else
    begin
        case (state)

            red_state:
                state <= yellow_state;

            yellow_state:
                state <= green_state;

            green_state:
                state <= red_state;

            default:
                state <= red_state;

        endcase
    end
end

// Output logic
always @(*)
begin
    red = 0;
    yellow = 0;
    green = 0;

    case (state)

        red_state:
            red = 1;

        yellow_state:
            yellow = 1;

        green_state:
            green = 1;

        default:
            red = 1;

    endcase
end

endmodule
