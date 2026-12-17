module bist_controller #(
    parameter [7:0] GOLDEN_SIGNATURE = 8'h00,
    parameter [15:0] TEST_CYCLES = 16'd32
) (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       bist_start,
    input  wire [7:0] generated_signature,
    output reg        test_enable,
    output reg        pass,
    output reg        done
);
    reg [15:0] cycle_count;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cycle_count <= 16'd0;
            test_enable <= 1'b0;
            pass <= 1'b0;
            done <= 1'b0;
        end else begin
            if (bist_start && !done) begin
                cycle_count <= 16'd0;
                test_enable <= 1'b1;
                pass <= 1'b0;
                done <= 1'b0;
            end else if (test_enable) begin
                if (cycle_count == TEST_CYCLES - 1) begin
                    test_enable <= 1'b0;
                    cycle_count <= cycle_count + 16'd1;
                end else begin
                    cycle_count <= cycle_count + 16'd1;
                end
            end else if (cycle_count == TEST_CYCLES && !done) begin
                pass <= (generated_signature == GOLDEN_SIGNATURE);
                done <= 1'b1;
            end
        end
    end
endmodule
