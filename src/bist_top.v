module bist_top #(
    parameter [7:0] SEED_A = 8'h09,
    parameter [7:0] SEED_B = 8'h0A,
    parameter [7:0] GOLDEN_SIGNATURE = 8'h00,
    parameter [15:0] TEST_CYCLES = 16'd32
) (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       bist_start,
    input  wire [7:0] normal_a,
    input  wire [7:0] normal_b,
    input  wire       normal_cin,
    input  wire       bit_fault,
    input  wire       carry_fault,
    output wire [7:0] normal_sum,
    output wire       normal_cout,
    output wire [7:0] generated_signature,
    output wire       pass,
    output wire       done
);
    wire test_enable;
    wire [7:0] lfsr_a;
    wire [7:0] lfsr_b;
    wire [7:0] cut_a;
    wire [7:0] cut_b;
    wire       cut_cin;
    wire [7:0] cut_sum;
    wire       cut_cout;

    assign cut_a = test_enable ? lfsr_a : normal_a;
    assign cut_b = test_enable ? lfsr_b : normal_b;
    assign cut_cin = test_enable ? 1'b0 : normal_cin;
    assign normal_sum = cut_sum;
    assign normal_cout = cut_cout;

    bist_controller #(
        .GOLDEN_SIGNATURE(GOLDEN_SIGNATURE),
        .TEST_CYCLES(TEST_CYCLES)
    ) controller (
        .clk(clk),
        .rst_n(rst_n),
        .bist_start(bist_start),
        .generated_signature(generated_signature),
        .test_enable(test_enable),
        .pass(pass),
        .done(done)
    );

    lfsr #(.SEED(SEED_A)) lfsr_a_block (
        .clk(clk), .rst_n(rst_n), .enable(test_enable), .q(lfsr_a)
    );

    lfsr #(.SEED(SEED_B)) lfsr_b_block (
        .clk(clk), .rst_n(rst_n), .enable(test_enable), .q(lfsr_b)
    );

    ripple_carry_adder cut (
        .a(cut_a),
        .b(cut_b),
        .cin(cut_cin),
        .bit_fault(test_enable ? bit_fault : 1'b0),
        .carry_fault(test_enable ? carry_fault : 1'b0),
        .sum(cut_sum),
        .cout(cut_cout)
    );

    misr response_analyzer (
        .clk(clk),
        .rst_n(rst_n),
        .enable(test_enable),
        .data_in(cut_sum ^ {7'b0, cut_cout}),
        .signature(generated_signature)
    );
endmodule
