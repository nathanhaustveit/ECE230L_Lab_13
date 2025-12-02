`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/04/2025 09:58:03 AM
// Design Name: 
// Module Name: d_flipflop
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


module d_flipflop(
    input D,
    input reset,
    input clock,
    output reg Q,
    output notQ
    
    );
    
    initial begin
        Q <= 0;
    end
    
    always @(posedge clock) begin
         Q <= reset ? 1'b0 : D;
    end
     assign notQ = ~Q;
      
endmodule

