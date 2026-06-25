`default_nettype none
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Gaiaochos
// Engineer: Zacck Osiemo
// 
// Create Date: 06/17/2026 09:56:40 AM
// Design Name: 
// Module Name: display_timing_tb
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


module display_timing_tb();
    parameter CLK_PERIOD = 10;
    parameter CORDW = 10;
    
    logic rst;
    logic clk_100m;
    
    //generate pixel clock 
    logic clk_pix;
    logic clk_pix_5x;
    logic clk_pix_locked;
    
    clk_480p clk_pix_inst (
        .clk_100m,
        .rst(rst), 
        .clk_pix,
        .clk_pix_5x,
        .clk_pix_locked
    );
    
    //display synch and coordinates
    logic [CORDW - 1:0] sx, sy;
    logic hsync, vsync, de;
    
    simple_480p display_inst (
        .clk_pix, 
        .rst_pix(!clk_pix_locked),
        .sx,
        .sy,
        .hsync,
        .vsync,
        .de
    );
    
    
    //generate clock 
    always #(CLK_PERIOD / 2) clk_100m = ~clk_100m;
    
    initial begin
        rst = 1;
        clk_100m = 1;
        
        #100 rst = 0;
        #20_000_000 $finish;
     end
endmodule
