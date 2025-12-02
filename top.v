`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/18/2025 09:26:30 AM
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
    input btnU, btnC,
    output [6:0] led
    );
     
    modulo_counter first (
        .reset(btnU),
        .clock(btnC),
        .coutOutput(led[6]),
        .countStateBit(led[5:3])
    );
    
    ripple_counter second (
        .stage(led[2:0]),
        .clock(btnC),
        .reset(btnU)
    );
        
endmodule
