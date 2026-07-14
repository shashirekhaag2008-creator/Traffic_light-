module traffic_light (
    input  wire clk,
    input  wire rst,
    output reg  red,
    output reg  yellow,
    output reg  green
);

    // State encoding
    parameter S_RED     = 2'b00;
    parameter S_GREEN   = 2'b01;
    parameter S_YELLOW  = 2'b10;
    parameter S_ALL_RED = 2'b11;

    // Timing constants (clock cycles)
    parameter RED_TIME    = 50;
    parameter GREEN_TIME  = 40;
    parameter YELLOW_TIME = 10;
    parameter ALLRED_TIME = 5;

    reg [1:0] current_state, next_state;
    reg [7:0] count;

    // Sequential: state register + counter
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            current_state <= S_RED;
            count         <= 8'd0;
        end else begin
            if (current_state != next_state) begin
                current_state <= next_state;
                count         <= 8'd0;
            end else begin
                count <= count + 1;
            end
        end
    end

    // Combinational: next state logic
    always @(*) begin
        case (current_state)
            S_RED:     next_state = (count >= RED_TIME    - 1) ? S_GREEN   : S_RED;
            S_GREEN:   next_state = (count >= GREEN_TIME  - 1) ? S_YELLOW  : S_GREEN;
            S_YELLOW:  next_state = (count >= YELLOW_TIME - 1) ? S_ALL_RED : S_YELLOW;
            S_ALL_RED: next_state = (count >= ALLRED_TIME - 1) ? S_RED     : S_ALL_RED;
            default:   next_state = S_RED;
        endcase
    end

    // Output logic (Moore)
    always @(*) begin
        red    = 1'b0;
        yellow = 1'b0;
        green  = 1'b0;
        case (current_state)
            S_RED:     red    = 1'b1;
            S_GREEN:   green  = 1'b1;
            S_YELLOW:  yellow = 1'b1;
            S_ALL_RED: red    = 1'b1;
            default:   red    = 1'b1;
        endcase
    end

endmodule