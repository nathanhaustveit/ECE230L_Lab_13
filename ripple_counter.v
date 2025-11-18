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
    input clock,
    output [2:0] stage
    );
     
     wire [7:0] divideBy2;
     
    t_flipflop first(
        .clock(clock),
        .Q(divideBy2[0])
    );
    
    t_flipflop second(
        .clock(clock),
        .Q(divideBy2[1])
    );

    t_flipflop third(
        .clock(clock),
        .Q(divideBy2[2])
    );
    
    t_flipflop fourth(
        .clock(clock),
        .Q(divideBy2[3])
    );
    
    t_flipflop fifth(
        .clock(clock),
        .Q(divideBy2[4])
    );
    
    t_flipflop sixth(
        .clock(clock),
        .Q(divideBy2[5])
    );
    
    t_flipflop seventh(
        .clock(clock),
        .Q(divideBy2[6])
    );
    
    t_flipflop eighth(
        .clock(clock),
        .Q(divideBy2[7])
    );

    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
endmodule
