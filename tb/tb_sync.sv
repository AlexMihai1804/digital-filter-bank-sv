`timescale 1ns/1ps

module tb_sync();
logic clk_i;
logic rst_n_i;
logic data_i;
logic wd_rst_i;
logic data_o;
sync sync_inst(
    .clk_i(clk_i),
    .rst_n_i(rst_n_i),
    .data_i(data_i),
    .wd_rst_i(wd_rst_i),
    .data_o(data_o)
);

initial begin
    clk_i = 0;
    forever #5 clk_i = ~clk_i;
end

initial begin
    rst_n_i = 0;
    data_i = 0;
    wd_rst_i = 0;
    #10 rst_n_i = 1;
    #10 data_i = 1;
    #100 data_i = 0;
    #100 data_i = 1;
    #50 data_i = 1;
    #100 $stop;
end
endmodule
