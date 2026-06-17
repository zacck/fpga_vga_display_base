`default_nettype none
`timescale 1ns / 1ps

//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/17/2026 08:26:46 AM
// Design Name: 
// Module Name: clock_tb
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


module clock_tb();
    parameter  CLK_PERIOD = 10;
    
    logic rst, clk_100m;
    
    logic clk_480p, clk_480p_5x;
    logic clk_locked_480p;
    
    clock_480p clock_480p_inst (
        .clk_100m,
        .rst,
        .clk_pix(clk_480p),
        .clk_pix_5x(clk_480p_5x),
        .clk_pix_locked(clk_locked_480p)
    );
    
    always #(CLK_PERIOD / 2) clk_100m = ~clk_100m;
    
    initial begin 
        clk_100m  = 1;
        rst = 1;
        #100
        rst = 0;
        
        #12000
        $finish;
    end 
endmodule
