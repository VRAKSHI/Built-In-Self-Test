module ripple_carry_adder (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin,
    input  wire       bit_fault,
    input  wire       carry_fault,
    output wire [7:0] sum,
    output wire       cout
);
    wire [7:0] carry;
    wire [7:0] stage_sum;

    full_adder fa0 (.a(a[0]), .b(b[0]), .cin(cin),
                    .sum(stage_sum[0]), .cout(carry[0]));
    full_adder fa1 (.a(a[1]), .b(b[1]), .cin(carry[0]),
                    .sum(stage_sum[1]), .cout(carry[1]));
    full_adder fa2 (.a(a[2]), .b(b[2]), .cin(carry[1]),
                    .sum(stage_sum[2]), .cout(carry[2]));
    full_adder fa3 (.a(a[3]), .b(b[3]), .cin(carry[2]),
                    .sum(stage_sum[3]), .cout(carry[3]));
    full_adder fa4 (.a(a[4]), .b(b[4]), .cin(carry[3]),
                    .sum(stage_sum[4]), .cout(carry[4]));
    full_adder fa5 (.a(a[5]), .b(b[5]), .cin(carry[4]),
                    .sum(stage_sum[5]), .cout(carry[5]));
    full_adder fa6 (.a(a[6]), .b(b[6]), .cin(carry[5]),
                    .sum(stage_sum[6]), .cout(carry[6]));
    full_adder fa7 (.a(a[7]), .b(b[7]), .cin(carry[6]),
                    .sum(stage_sum[7]), .cout(carry[7]));

    assign sum = stage_sum ^ (bit_fault ? 8'h01 : 8'h00);
    assign cout = carry[7] ^ carry_fault;
endmodule
