`timescale 1ns/1ps

module tb_traffic_light_controller;

    reg clk;
    reg reset;

    wire red;
    wire yellow;
    wire green;

    // Instantiate Traffic Light Controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .red(red),
        .yellow(yellow),
        .green(green)
    );

    // Clock generation
    initial begin
        clk = 1'b0;

        forever #5 clk = ~clk;
    end

    // Generate waveform
    initial begin
        $dumpfile("traffic_light.vcd");
        $dumpvars(0, tb_traffic_light_controller);
    end

    // Monitor outputs
    initial begin

        $monitor(
            "Time = %0t | RED = %b | YELLOW = %b | GREEN = %b",
            $time,
            red,
            yellow,
            green
        );

    end

    // Test
    initial begin

        // Reset controller
        reset = 1'b1;

        #10;

        reset = 1'b0;

        // Run simulation
        #150;

        $finish;

    end

endmodule