`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.11.2026 09:28:48
// Design Name: 
// Module Name: traffic_light_project_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////




`timescale 1ns/1ps

module traffic_light_project_tb;

    // Testbench signals
    reg clk;
    reg reset;

    wire [2:0] traffic_led;
    wire [7:0] seg_n;
    wire [3:0] an_n;

    // Reduced clock frequency for simulation
    // CLK_HZ = 100 means:
    // RED    = 500 clock cycles
    // GREEN  = 500 clock cycles
    // YELLOW = 200 clock cycles
    // FLASH  = 25 clock cycles

    localparam CLK_HZ = 100;

    // Instantiate DUT
    traffic_light_project #(
        .CLK_HZ(CLK_HZ)
    ) DUT (
        .clk(clk),
        .reset(reset),
        .traffic_led(traffic_led),
        .seg_n(seg_n),
        .an_n(an_n)
    );

    // Clock generation: 10 ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test sequence
    initial begin

        $display("--------------------------------");
        $display("TRAFFIC LIGHT TEST STARTED");
        $display("--------------------------------");

        // Apply reset
        reset = 1;
        #20;

        reset = 0;

        // RED state
        $display("RED state started");

        wait (traffic_led == 3'b100);

        $display("RED LED = %b", traffic_led);

        #5000;

        // GREEN state
        wait (traffic_led == 3'b010);

        $display("GREEN LED = %b", traffic_led);

        #5000;

        // YELLOW state
        wait (traffic_led == 3'b001);

        $display("YELLOW LED = %b", traffic_led);

        // Observe flashing display
        repeat (6) begin

            #250;

            $display("Time = %0t | SEG = %b | AN = %b",
                     $time, seg_n, an_n);

        end

        // Wait for RED again
        wait (traffic_led == 3'b100);

        $display("RED state again");

        #100;

        $display("--------------------------------");
        $display("TEST COMPLETED");
        $display("--------------------------------");

        $finish;

    end

    // Monitor output changes
    initial begin

        $monitor("Time=%0t | LED=%b | SEG=%b | AN=%b",
                  $time, traffic_led, seg_n, an_n);

    end

endmodule



