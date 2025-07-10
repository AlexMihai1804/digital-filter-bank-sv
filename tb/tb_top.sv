`timescale 1ns / 1ps
import package_global::*;
import package_tb_regs::*;
module tb_top();
logic clk_i;
logic rst_n_i;
logic acc_en_i;
logic wr_en_i;
logic [addr_width-1:0] addr_i;
logic [7:0] w_data_i;
logic [7:0] r_data_o;
logic [N-1:0] data_in;
logic [N-1:0] data_out;
logic int_pulse_out;

top top_inst(
    .clk_i(clk_i),
    .rst_n_i(rst_n_i),
    .acc_en_i(acc_en_i),
    .wr_en_i(wr_en_i),
    .addr_i(addr_i),
    .w_data_i(w_data_i),
    .r_data_o(r_data_o),
    .data_in(data_in),
    .data_out(data_out),
    .int_pulse_out(int_pulse_out)
);

initial begin
    clk_i = 0;
    forever #5 clk_i = ~clk_i;
end

initial begin
    rst_n_i = 1;
    acc_en_i = 0;
    wr_en_i = 0;
    addr_i = 0;
    w_data_i = 0;
    data_in = 0;
    #1 rst_n_i = 0;
    #10 rst_n_i = 1;
    write_data(8'hFF, 5'd0, w_data_i, addr_i, wr_en_i, acc_en_i);
    write_data(8'hEE, 5'd1, w_data_i, addr_i, wr_en_i, acc_en_i);
    write_data(8'hDD, 5'd2, w_data_i, addr_i, wr_en_i, acc_en_i);
    write_data(8'hCC, 5'd3, w_data_i, addr_i, wr_en_i, acc_en_i);
end
endmodule
