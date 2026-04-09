`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/04/2025 11:49:54 AM
// Design Name: 
// Module Name: top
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

module top(
    input rclk, clk, rst
    ,input [1:0] ledSel, 
    input [3:0] ssdSel ,
    output [15:0] LED, 
    output [3:0] Anode,
    output [6:0] LED_out
);

wire [12:0] num;

RISC_V rv(rclk, rst
, ledSel, ssdSel, LED 
,num
);
Four_Digit_Seven_Segment_Driver_Optimized ssd_driver(clk, num, Anode, LED_out);


endmodule