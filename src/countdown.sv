
module countdown (
    input  logic clk,
    input  logic reset,
    input  logic start,
    output logic [3:0] count
);

    always_ff @(posedge clk) begin
        if (reset) begin
            count <= 4'd10;
        end
        else if (start && count > 0) begin
            count <= count - 1'b1;
        end
    end

endmodule
