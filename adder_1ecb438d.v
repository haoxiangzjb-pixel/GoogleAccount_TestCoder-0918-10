module adder_4bit (
    input  [3:0] a,
    input  [3:0] b,
    input        cin,
    output [3:0] sum,
    output       cout
);

    wire [4:0] carry;

    assign carry[0] = cin;

    assign sum[0]   = a[0] ^ b[0] ^ carry[0];
    assign carry[1] = (a[0] & b[0]) | (carry[0] & (a[0] ^ b[0]));

    assign sum[1]   = a[1] ^ b[1] ^ carry[1];
    assign carry[2] = (a[1] & b[1]) | (carry[1] & (a[1] ^ b[1]));

    assign sum[2]   = a[2] ^ b[2] ^ carry[2];
    assign carry[3] = (a[2] & b[2]) | (carry[2] & (a[2] ^ b[2]));

    assign sum[3]   = a[3] ^ b[3] ^ carry[3];
    assign carry[4] = (a[3] & b[3]) | (carry[3] & (a[3] ^ b[3]));

    assign cout = carry[4];

endmodule
