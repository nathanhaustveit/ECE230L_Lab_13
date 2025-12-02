`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/04/2025 10:48:02 AM
// Design Name: 
// Module Name: t_flipflop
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


module t_flipflop(
    input T, clock, reset,
    output Q, notQ
);
    
    jk_flipflop first(
        .J(T),
        .K(T),
        .clock(clock),
        .Q(Q),
        .notQ(notQ),
        .reset(reset)
    );
    
endmodule
