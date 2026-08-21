`timescale 1ns/1ps

module digital_clock_tb;

    reg clk;
    reg reset;

    wire [5:0] seconds;
    wire [5:0] minutes;
    wire [4:0] hours;

    digital_clock uut (
        .clk(clk),
        .reset(reset),
        .seconds(seconds),
        .minutes(minutes),
        .hours(hours)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;

        // Reset the clock
        #10 reset = 0;

        // Run simulation
        #620;

        $finish;
    end

    // Display clock output
    initial begin
        $monitor("Time=%0t | %02d:%02d:%02d",
                 $time, hours, minutes, seconds);
    end

endmodule