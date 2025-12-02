`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/18/2025 09:35:31 AM
// Design Name: 
// Module Name: ripple_counter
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


module ripple_counter(
    input clock, reset,
    output [2:0] stage
    );
     
    t_flipflop first(
        .T(1),
        .clock(clock),
        .Q(stage[0]),
        .reset(reset)
    );
    
    t_flipflop second(
        .T(1),
        .clock(stage[0]),
        .Q(stage[1]),
        .reset(reset)
    );

    t_flipflop third(
        .T(1),
        .clock(stage[1]),
        .Q(stage[2]),
        .reset(reset)
    );
  
endmodule
