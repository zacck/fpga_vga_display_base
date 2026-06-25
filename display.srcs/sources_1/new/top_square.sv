`default_nettype none
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/17/2026 10:58:43 AM
// Design Name: 
// Module Name: top_square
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


module top_square(
    input wire logic clk_100m, 
    input wire logic btn_rst_n,
    output     logic vga_hsync,
    output     logic vga_vsync,
    output     logic [3:0] vga_r,
    output     logic [3:0] vga_g,
    output     logic [3:0] vga_b
);

    logic clk_pix;
    logic clk_pix_locked;
    clock_480p clock_pix_inst (
        .clk_100m,
        .rst(btn_rst_n),
        .clk_pix,
        .clk_pix_5x(),
        .clk_pix_locked
    );
    
    
    localparam CORDW = 10;
    logic [CORDW-1:0] sx, sy;
    logic hsync, vsync, de;
    simple_480 display_inst (
        .clk_pix, 
        .rst_pix(!clk_pix_locked),
        .sx,
        .sy,
        .hsync,
        .vsync,
        .de
    );
    
    logic square; 
    always_comb begin 
        square = (sx > 220 && sx < 420) && (sy > 140 && sy < 340);
    end
    
    
    logic [3:0] paint_r, paint_g, paint_b;
    always_comb begin
        paint_r = (square) ? 4'hF : 4'h69;
        paint_g = (square) ? 4'hF : 4'h0C;
        paint_b = (square) ? 4'hF : 4'h2A;
    end
    
    logic [3:0] display_r, display_g, display_b;
    always_comb begin
        display_r = (de) ? paint_r : 4'h0;
        display_g = (de) ? paint_g : 4'h0;
        display_b = (de) ? paint_b : 4'h0;
    end
    
    
    always_ff @(posedge clk_pix) begin
        vga_hsync <= hsync;
        vga_vsync <= vsync;
        vga_r <= display_r;
        vga_b <= display_b;
        vga_g <= display_g;
    end  

    
endmodule
