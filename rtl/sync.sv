module sync(
    input wire clk_i,
    input wire rst_n_i,
    input wire data_i,
    input wire wd_rst_i,
    output logic data_o
);
logic bist1_s, bist2_s;
always_ff @(posedge clk_i, negedge rst_n_i) begin
    if (!rst_n_i) begin
        bist1_s <= 0;
        bist2_s <= 0;
    end else begin
        bist1_s <= data_i;
        bist2_s <= bist1_s;
    end
end

logic bist1_a, bist2_a;
logic rst_2 = rst_n_i & data_i;
always_ff @(posedge clk_i, negedge rst_2) begin
    if (!rst_2) begin
        bist1_a <= 0;
    end else begin
        bist1_a <= data_i;
    end
end

always_ff @(posedge clk_i, negedge rst_n_i) begin
    if (!rst_n_i) begin
        bist2_a <= 0;
    end else begin
        bist2_a <= bist1_a;
    end
end

assign data_o = wd_rst_i ? bist2_s : bist2_a;

endmodule
