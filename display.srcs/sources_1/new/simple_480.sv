`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Gaiaochos
// Engineer: Zacck Osiemo
// 
// Create Date: 06/17/2026 07:59:54 AM
// Design Name: 
// Module Name: simple_480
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


module simple_480(
    input wire logic clk_pix,
    input wire logic rst_pix,
    output     logic [9:0] sx,
    output     logic [9:0] sy,
    output     logic hsync,
    output     logic vsync,
    output     logic de
    );
    
    //horizontal timings 
    parameter  HA_END = 639;            // end of active pixels
    parameter  HS_STA = HA_END + 16;    // start after front porch
    parameter  HS_END = HS_STA + 96;    // sync ends
    parameter  LINE   = 799;            // last pixel on line after back porch
    
    //vertical timings 
    parameter   VA_END  = 479;          //end of active pixels
    parameter   VS_STA  = VA_END + 10;  // sycn starts
    parameter   VS_END  = VS_STA + 2;   // sync ends
    parameter   SCREEN  = 524;          // last line after back porch
    
    
    always_comb begin 
        hsync = ~(sx >= HS_STA && sx < HS_END);
        vsync = ~(sy >= VS_STA && sy < VS_END);
        de    = ( sx <= HA_END && sy <= VA_END);
    end
    
    // find screen position
    // if not at end of horizontal line increment line else start from 0
    // if not at bottom of vertical screen increment height else start from 0
    always_ff @(posedge clk_pix) begin
        if (sx == LINE) begin 
            sx <= 0;
            sy <= (sy == SCREEN) ? 0 : sy + 1;
        end else begin 
            sx <= sx + 1;
        end 
        
        if (rst_pix) begin
            sx <= 0;
            sy <= 0;
        end
     end 
endmodule
