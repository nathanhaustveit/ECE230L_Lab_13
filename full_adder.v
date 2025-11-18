module full_adder(
    input A, B, cin,
    output Y, cout
);
    wire Sum;
    assign Sum = A ^ B;
    assign Y = Sum ^ cin;
    assign cout = (Sum & cin) | (A & B);

endmodule