`timescale 1ns/1ps

module bist_top_tb;
    reg clk;
    reg rst_n;
    reg bist_start;
    reg [7:0] normal_a;
    reg [7:0] normal_b;
    reg normal_cin;
    reg bit_fault;
    reg carry_fault;
    wire [7:0] normal_sum;
    wire normal_cout;
    wire [7:0] generated_signature;
    wire pass;
    wire done;

    bist_top #(
        .SEED_A(8'h09),
        .SEED_B(8'h0A),
        .GOLDEN_SIGNATURE(8'h37),
        .TEST_CYCLES(16'd32)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .bist_start(bist_start),
        .normal_a(normal_a),
        .normal_b(normal_b),
        .normal_cin(normal_cin),
        .bit_fault(bit_fault),
        .carry_fault(carry_fault),
        .normal_sum(normal_sum),
        .normal_cout(normal_cout),
        .generated_signature(generated_signature),
        .pass(pass),
        .done(done)
    );

    always #5 clk = ~clk;

    task run_test;
        input [8*20-1:0] label;
        begin
            @(posedge clk);
            bist_start = 1'b1;
            @(posedge clk);
            bist_start = 1'b0;
            wait(done);
            @(posedge clk);
            $display("%0s: signature=%02X pass=%0b", label,
                     generated_signature, pass);
        end
    endtask

    initial begin
        clk = 1'b0;
        rst_n = 1'b0;
        bist_start = 1'b0;
        normal_a = 8'h00;
        normal_b = 8'h00;
        normal_cin = 1'b0;
        bit_fault = 1'b0;
        carry_fault = 1'b0;

        #12 rst_n = 1'b1;
        run_test("fault-free");

        rst_n = 1'b0;
        #12 rst_n = 1'b1;
        bit_fault = 1'b1;
        run_test("bit-fault");

        rst_n = 1'b0;
        #12 rst_n = 1'b1;
        bit_fault = 1'b0;
        carry_fault = 1'b1;
        run_test("carry-fault");

        $finish;
    end
endmodule
