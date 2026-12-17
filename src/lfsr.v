module lfsr #(
    parameter [7:0] SEED = 8'h09
) (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       enable,
    output reg  [7:0] q
);
    wire feedback;

    // Fibonacci-style LFSR. Taps 8, 6, 5 and 4 provide a maximal-length polynomial.
    assign feedback = q[7] ^ q[5] ^ q[4] ^ q[3];

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            q <= SEED;
        else if (enable)
            q <= {q[6:0], feedback};
    end
endmodule
