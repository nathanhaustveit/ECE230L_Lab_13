`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/18/2025 10:38:16 AM
// Design Name: 
// Module Name: modulo_counter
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


module modulo_counter(
    input reset,
    input clock,
    output [2:0] countStateBit, 
    output coutOutput
    );
    
    wire [2:0] storage;
    wire [2:0] carry;
    
    wire at_count; //when 110 is the state
    assign at_count = countStateBit[2] & countStateBit[1] & ~countStateBit[0];
    full_adder first (
        .cin(0),
        .B(1),
        .Y(storage[0]),
        .A(countStateBit[0]),
        .cout(carry[0])
    );
    
    d_flipflop ff_fisrt (
        .clock(clock),
        .D(storage[0]),
        .Q(countStateBit[0]),
        .reset(at_count | reset)
    );
    
    full_adder second (
        .cin(carry[0]),
        .B(0),
        .Y(storage[1]),
        .A(countStateBit[1]),
        .cout(carry[1])
    );
    
    d_flipflop ff_second (
        .clock(clock),
        .D(storage[1]),
        .Q(countStateBit[1]),
        .reset(at_count | reset)
    );
    
    full_adder third (
        .cin(carry[1]),
        .B(0),
        .Y(storage[2]),
        .A(countStateBit[2]),
        .cout(carry[2])
    );
    
    d_flipflop ff_third (
        .clock(clock),
        .D(storage[2]),
        .Q(countStateBit[2]),
        .reset(at_count | reset)
    );
    

    //u want some logic in here to reset ur d ffs when at_count = 1 OR ur regular reset = 1
    t_flipflop ff_fourth (
        .T(at_count),
        .Q(coutOutput),
        .clock(clock),
        .reset(reset)
    );
    
endmodule
