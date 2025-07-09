import package_global::*;
module top(
    input wire clk_i,
    input wire rst_n_i,
    input wire acc_en_i,
    input wire wr_en_i,
    input wire [addr_width-1:0] addr_i,
    input wire [7:0] w_data_i,
    output logic [7:0] r_data_o,
    input wire [N-1:0] data_in,
    output logic [N-1:0] data_out,
    output logic int_pulse_out
);
logic [N-1:0] int_pulse;
reg_type register[0:N-1];
regs regs_inst(
    .clk_i(clk_i),
    .rst_n_i(rst_n_i),
    .acc_en_i(acc_en_i),
    .wr_en_i(wr_en_i),
    .addr_i(addr_i),
    .w_data_i(w_data_i),
    .int_i(int_pulse),
    .r_data_o(r_data_o),
    .register(register)
);

genvar i;
generate;
    logic [N-1:0] data_in_sync;
    for (i = 0; i < N; i++) begin
        filt filt_inst(
            .clk_i(clk_i),
            .rst_n_i(rst_n_i),
            .data_i(data_in_sync[i]),
            .filt_type_i(register[i].filter_type),
            .wd_size_i(register[i].window_size),
            .int_en_i(register[i].int_en),
            .data_o(data_out[i]),
            .int_pulse_o(int_pulse[i])
        );
        sync sync_inst(
            .clk_i(clk_i),
            .rst_n_i(rst_n_i),
            .data_i(data_in[i]),
            .wd_rst_i(register[i].wd_rst),
            .data_o(data_in_sync[i])
        );
    end
endgenerate

assign int_pulse_out = |int_pulse;
endmodule
