`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02/25/2025 03:30:59 PM
// Design Name: 
// Module Name: RegFile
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


module RegFile(
input clk, rst, write_signal, input [4:0] read_address_1, read_address_2, write_address, output [31:0] read_data_1, read_data_2, input [31:0] write_data  
    );
    reg [31:0] regFile [31:0];
    integer i = 0;
    always @(negedge clk or posedge rst) begin
        if (rst)
            for (i = 0; i < 32; i = i + 1)
                regFile[i] = 0;
        else if (write_signal)
            if(write_address == 0)
                regFile[write_address] = 0;
            else 
                regFile[write_address] = write_data;
       end 
    assign read_data_1 = regFile [read_address_1];
    assign read_data_2 = regFile [read_address_2];
endmodule
