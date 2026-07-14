`timescale 1ns/1ps

module traffic_light_tb;

    // Inputs
    reg clk;
    reg rst;

    // Outputs
    wire red;
    wire yellow;
    wire green;

    // Instantiate the DUT (Device Under Test)
    traffic_light uut (
        .clk(clk),
        .rst(rst),
        .red(red),
        .yellow(yellow),
        .green(green)
    );

    // Clock generation (10 ns period)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Reset and simulation
    initial begin
        rst = 1;
        #20;
        rst = 0;

        // Run long enough to observe several light changes
        #1200;

        $stop;
    end

    // Monitor output
    initial begin
        $monitor("Time=%0t | Reset=%b | Red=%b Yellow=%b Green=%b",
                  $time, rst, red, yellow, green);
    end

endmodule