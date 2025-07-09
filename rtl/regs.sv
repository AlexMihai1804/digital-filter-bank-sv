import package_global::*;
module regs(
    input wire clk_i,
    input wire rst_n_i,
    input wire acc_en_i,
    input wire wr_en_i,
    input wire [addr_width-1:0] addr_i,
    input wire [7:0] w_data_i,
    input wire [N-1:0] int_i,
    output logic [7:0] r_data_o,
    output reg_type register[0:N-1]
);
always_ff @(posedge clk_i, negedge rst_n_i) begin
    if (!rst_n_i) begin
        for (int i = 0; i < N; i++) begin
            register[i] <= 0;
        end
    end else if (acc_en_i) begin
        if (wr_en_i) begin
            register[addr_i] <= w_data_i;
        end
    end
end

localparam S = (N-1)/8 + 1;
genvar i;
generate;
    logic [7:0] status_reg[0:S-1];
    for (i = 0; i < S; i++) begin
        always_ff @(posedge clk_i, negedge rst_n_i) begin
            if (~rst_n_i) begin
                status_reg[i] <= 0;
            end else begin
                if (acc_en_i & ~wr_en_i & (addr_i == N + i)) begin
                    status_reg[i] <= 0;
                end
                for (int j = 0; j < 8; j++) begin
                    if (int_i[8*i+j] == 1 && 8*i+j < N) begin
                        status_reg[i][j] = status_reg[i][j] | int_i[8*i+j];
                    end
                end
            end
        end
    end
endgenerate

always_comb begin
    if (~acc_en_i) begin
        r_data_o = 0;
    end else begin
        if (addr_i < N) begin
            r_data_o = register[addr_i];
        end else if (addr_i < N+S) begin
            r_data_o = status_reg[addr_i-N];
        end else begin
            r_data_o = 0;
        end
    end
end

endmodule
