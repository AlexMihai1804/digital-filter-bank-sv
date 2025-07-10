`timescale 1ns/1ps
module tb_filt();
    logic clk_i;
    logic rst_n_i;
    logic data_i;
    logic [1:0] filt_type_i;
    logic [3:0] wd_size_i;
    logic int_en_i;
    logic data_o;
    logic int_pulse_o;

    filt filt_inst(
        .clk_i(clk_i),
        .rst_n_i(rst_n_i),
        .data_i(data_i),
        .filt_type_i(filt_type_i),
        .wd_size_i(wd_size_i),
        .int_en_i(int_en_i),
        .data_o(data_o),
        .int_pulse_o(int_pulse_o)
    );

    initial begin
        clk_i = 0;
        forever #5 clk_i = ~clk_i;
    end

    initial begin
        rst_n_i = 1;
        data_i = 0;
        filt_type_i = 2'b01;
        wd_size_i = 4'b0000;
        int_en_i = 0;
        #10 rst_n_i = 0;
        #5 rst_n_i = 1;
        #10 data_i = 1;
        #20 data_i = 0;
        #10 data_i = 1;
        #80 data_i = 0;
        #30 int_en_i = 1;
        #50 data_i = 1;
        #20 data_i = 0;
        #30 data_i = 1;
        #60 data_i = 0;
        #10 filt_type_i = 2'b10;
        #20 data_i = 1;
        #30 data_i = 0;
        #20 data_i = 1;
        #30 data_i = 0;
        #70 data_i = 1;
        #20 data_i = 0;
        #30 filt_type_i = 2'b11;
        #20 data_i = 1;
        #60 data_i = 0;
        #50 data_i = 1;
        #20 data_i = 0;
        #30 data_i = 1;
        #60 data_i = 0;
        #20 data_i = 1;
        #30 $stop;
    end
endmodule
