`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/17/2025 07:36:28 PM
// Design Name: 
// Module Name: CPU_tb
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

module RISC_V_Testbench;

    reg btn_clk;
    reg ssd_clk;
    reg rst;
//    reg [1:0] ledSel;
//    reg [3:0] ssdSel;

//    wire [15:0] LED;
//    wire [3:0] Anode;
//    wire [6:0] LED_out;

    top uut (
        .rclk(btn_clk),
        .clk(ssd_clk),
        .rst(rst)
//        .ledSel(ledSel),
//        .ssdSel(ssdSel),
//        .LED(LED),
//        .Anode(Anode),
//        .LED_out(LED_out)
    );

    initial begin
        btn_clk = 0;
        forever begin
            #10 btn_clk = 1;
            #10 btn_clk = 0;
        end
    end

    initial begin
        rst = 1;
        #20;
        rst = 0;
        ssd_clk = 0;
        forever #5 ssd_clk = ~ssd_clk;
//        ledSel = 2'b00;
//        ssdSel = 4'b0000;

        
        #1000;
        
        $finish;
    end

endmodule

