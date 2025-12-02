`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/04/2025 10:37:07 AM
// Design Name: 
// Module Name: jk_flipflop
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


module jk_flipflop(
    input J, K, clock, reset,
    output Q, notQ
    );
    wire D;
    assign D = (notQ & J) | (Q & ~K);
    
    d_flipflop first(
    .D(D),
    .clock(clock),
    .Q(Q),
    .notQ(notQ),
    .reset(reset)
    );
    
    
endmodule
