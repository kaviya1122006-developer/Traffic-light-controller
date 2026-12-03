`timescale 1ns/1ps

module tb;

    reg clk;
    reg reset;

    wire red;
    wire yellow;
    wire green;

    // Instantiate DUT
    tlc uut (
        .clk(clk),
        .reset(reset),
        .red(red),
        .yellow(yellow),
        .green(green)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Test sequence
    initial
    begin
        clk = 0;
        reset = 1;

        #10;
        reset = 0;

        #50;

        reset = 1;
        #10;

        $finish;
    end

endmodule
