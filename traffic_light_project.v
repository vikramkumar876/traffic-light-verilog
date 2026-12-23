`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.11.2026 09:26:48
// Design Name: 
// Module Name: traffic_light_project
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




module traffic_light_project #(
    parameter integer CLK_HZ = 12_000_000
)(
    input wire clk,
    input wire reset,

    output reg [2:0] traffic_led,

    output reg [7:0] seg_n,
    output reg [3:0] an_n
);

 
    localparam RED    = 2'b00;
    localparam GREEN  = 2'b01;
    localparam YELLOW = 2'b10;

    reg [1:0] state;


    reg [31:0] state_count;
    reg [31:0] flash_count;

    reg flash_on;

    reg [15:0] scan_count;
    reg [1:0] digit_sel;

    localparam integer SCAN_DIV = 3000;
    localparam integer FLASH_DIV = CLK_HZ / 4;

    reg [7:0] char_pattern;

    always @(posedge clk or posedge reset) begin

        if (reset) begin
            state <= RED;
            state_count <= 0;
        end

        else begin

            case (state)

                RED: begin
                    if (state_count == 5*CLK_HZ-1) begin
                        state_count <= 0;
                        state <= GREEN;
                    end
                    else
                        state_count <= state_count + 1;
                end

                GREEN: begin
                    if (state_count == 5*CLK_HZ-1) begin
                        state_count <= 0;
                        state <= YELLOW;
                    end
                    else
                        state_count <= state_count + 1;
                end

                YELLOW: begin
                    if (state_count == 2*CLK_HZ-1) begin
                        state_count <= 0;
                        state <= RED;
                    end
                    else
                        state_count <= state_count + 1;
                end

                default: begin
                    state <= RED;
                    state_count <= 0;
                end

            endcase
        end
    end

   
    always @(posedge clk or posedge reset) begin

        if (reset) begin
            flash_count <= 0;
            flash_on <= 1'b1;
        end

        else if (state != YELLOW) begin
            flash_count <= 0;
            flash_on <= 1'b1;
        end

        else begin

            if (flash_count == FLASH_DIV-1) begin
                flash_count <= 0;
                flash_on <= ~flash_on;
            end

            else
                flash_count <= flash_count + 1;

        end
    end

   
    always @(*) begin

        case (state)

            RED:
                traffic_led = 3'b100;

            GREEN:
                traffic_led = 3'b010;

            YELLOW:
                traffic_led = 3'b001;

            default:
                traffic_led = 3'b100;

        endcase
    end

   

    always @(*) begin

        case (state)

            RED:
                char_pattern = 8'b10101111; // r

            GREEN:
                char_pattern = 8'b10000010; // G

            YELLOW:
                char_pattern = 8'b10010001; // y

            default:
                char_pattern = 8'b10101111;

        endcase
    end

   
    always @(posedge clk or posedge reset) begin

        if (reset) begin
            scan_count <= 0;
            digit_sel <= 0;
        end

        else begin

            if (scan_count == SCAN_DIV-1) begin

                scan_count <= 0;
                digit_sel <= digit_sel + 1'b1;

            end

            else
                scan_count <= scan_count + 1;

        end
    end

   
    always @(*) begin

     
        an_n = 4'b1111;

      
        seg_n = 8'b11111111;

       
        an_n[digit_sel] = 1'b0;

        
        if (digit_sel == 2'b00) begin

            if ((state != YELLOW) || flash_on)
                seg_n = char_pattern;
            else
                seg_n = 8'b11111111;

        end

    end

endmodule



