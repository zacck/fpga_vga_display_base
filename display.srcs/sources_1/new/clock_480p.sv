`default_nettype none
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Gaiaochos
// Engineer: Zacck Osiemo
// 
// Create Date: 06/16/2026 12:46:33 PM
// Design Name: 
// Module Name: clock_480p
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


module clock_480p(
    input wire logic clk_100m,      // input from the crystal 
    input wire logic rst,           // reset signal
    output     logic clk_pix,       // pixel clock 
    output     logic clk_pix_5x,    // 5x clock for 10:1 DDR Serdes
    output     logic clk_pix_locked     // pixel clock locked check
    );
    
    localparam MULT_MASTER=31.5;    // master clock multiplier 
    localparam DIV_MASTER=5;        // master clock divider
    localparam DIV_5X=5.0;          // 5x pixel clock divider 
    localparam DIV_1X=25;           // pixel clock divider
    localparam IN_PERIOD=10.0;      // period of master clock in ns 
    
    logic feedback;
    logic clk_pix_unbuf;
    logic clk_pix_5x_unbuf;
    logic locked;
    
    //MMCM mixed mode cloclk management
    //Used here for clock synthesis
    //
    MMCME2_BASE #(
        .CLKFBOUT_MULT_F(MULT_MASTER), 
        .CLKIN1_PERIOD(IN_PERIOD), 
        .CLKOUT0_DIVIDE_F(DIV_5X),
        .CLKOUT1_DIVIDE(DIV_1X),
        .DIVCLK_DIVIDE(DIV_MASTER)
    ) MMCME2_BASE_inst (
        .CLKIN1(clk_100m), 
        .RST(rst),
        .CLKOUT0(clk_pix_5x_unbuf),
        .CLKOUT1(clk_pix_unbuf),
        .LOCKED(locked),
        .CLKFBOUT(feedback), 
        .CLKFBIN(feedback),
        /* verilator lint_off PINCONNECTEMPTY */
        .CLKOUT0B(),
        .CLKOUT1B(), 
        .CLKOUT2(),
        .CLKOUT2B(),
        .CLKOUT3(), 
        .CLKOUT3B(),
        .CLKOUT4(),
        .CLKOUT5(), 
        .CLKOUT6(), 
        .CLKFBOUTB(),
        .PWRDWN()
        /* verilator lint_on PINCONNECTEMPTY */
     );
     
     
     // buffer output clocks this is necessary from UG472
     // used here to access global clock lines
     BUFG bufg_clk(.I(clk_pix_unbuf), .O(clk_pix));
     BUFG bufg_clk_5x(.I(clk_pix_5x_unbuf), .O(clk_pix_5x));
     
     // ensure clock lock is synced  with pixel clock 
     logic locked_sync_0;
     always_ff @(posedge clk_pix) begin
        locked_sync_0  <= locked;
        clk_pix_locked <= locked_sync_0;
     end
endmodule
