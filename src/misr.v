module misr (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       enable,
    input  wire [7:0] data_in,
    output reg  [7:0] signature
);
    reg [7:0] polynomial_feedback;

    always @(*) begin
        polynomial_feedback =
            {signature[6:0], signature[7] ^ data_in[0]} ^
            {1'b0, data_in[7:1]};
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            signature <= 8'h00;
        else if (enable)
            signature <= polynomial_feedback;
    end
endmodule
