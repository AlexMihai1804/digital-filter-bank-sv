`timescale 1ns/1ps
import package_global::*;
import package_tb_regs::*;
module tb_regs();
    logic clk_i;
    logic rst_n_i;
    logic acc_en_i;
    logic wr_en_i;
    logic [addr_width-1:0] addr_i;
    logic [7:0] data_i;
    logic [7:0] data_o;
    logic [N-1:0] int_i;

    regs regs_inst(
        .clk_i(clk_i),
        .rst_n_i(rst_n_i),
        .acc_en_i(acc_en_i),
        .wr_en_i(wr_en_i),
        .addr_i(addr_i),
        .w_data_i(data_i),
        .r_data_o(data_o),
        .int_i(int_i)
    );

    initial begin
        clk_i = 0;
        forever #(clock_period/2) clk_i = ~clk_i;
    end

    initial begin
        rst_n_i = 0;
        int_i = 0;
        #clock_period rst_n_i = 1;
        write_data(8'hFF, 5'd0, data_i, addr_i, wr_en_i, acc_en_i);
        write_data(8'hEE, 5'd1, data_i, addr_i, wr_en_i, acc_en_i);
        write_data(8'hDD, 5'd2, data_i, addr_i, wr_en_i, acc_en_i);
        write_data(8'hCC, 5'd3, data_i, addr_i, wr_en_i, acc_en_i);
        write_data(8'hBB, 5'd4, data_i, addr_i, wr_en_i, acc_en_i);
        write_data(8'hAA, 5'd5, data_i, addr_i, wr_en_i, acc_en_i);
        write_data(8'h99, 5'd6, data_i, addr_i, wr_en_i, acc_en_i);
        write_data(8'h88, 5'd7, data_i, addr_i, wr_en_i, acc_en_i);
        write_data(8'h77, 5'd8, data_i, addr_i, wr_en_i, acc_en_i);
        write_data(8'h66, 5'd9, data_i, addr_i, wr_en_i, acc_en_i);
        write_data(8'h55, 5'd10, data_i, addr_i, wr_en_i, acc_en_i);
        write_data(8'h44, 5'd11, data_i, addr_i, wr_en_i, acc_en_i);
        write_data(8'h33, 5'd12, data_i, addr_i, wr_en_i, acc_en_i);
        write_data(8'h22, 5'd13, data_i, addr_i, wr_en_i, acc_en_i);
        write_data(8'h11, 5'd14, data_i, addr_i, wr_en_i, acc_en_i);
        write_data(8'h00, 5'd15, data_i, addr_i, wr_en_i, acc_en_i);
        read_data(5'd0, addr_i, wr_en_i, acc_en_i);
        read_data(5'd1, addr_i, wr_en_i, acc_en_i);
        read_data(5'd2, addr_i, wr_en_i, acc_en_i);
        read_data(5'd3, addr_i, wr_en_i, acc_en_i);
        read_data(5'd4, addr_i, wr_en_i, acc_en_i);
        read_data(5'd5, addr_i, wr_en_i, acc_en_i);
        read_data(5'd6, addr_i, wr_en_i, acc_en_i);
        read_data(5'd7, addr_i, wr_en_i, acc_en_i);
        read_data(5'd8, addr_i, wr_en_i, acc_en_i);
        read_data(5'd9, addr_i, wr_en_i, acc_en_i);
        read_data(5'd10, addr_i, wr_en_i, acc_en_i);
        read_data(5'd11, addr_i, wr_en_i, acc_en_i);
        read_data(5'd12, addr_i, wr_en_i, acc_en_i);
        read_data(5'd13, addr_i, wr_en_i, acc_en_i);
        read_data(5'd14, addr_i, wr_en_i, acc_en_i);
        read_data(5'd15, addr_i, wr_en_i, acc_en_i);
        #clock_period wr_en_i = 1;
        #clock_period acc_en_i = 0;
        #clock_period addr_i = 5'd0; data_i = 8'h00;
        #clock_period addr_i = 5'd1; data_i = 8'h00;
        read_data(5'd0, addr_i, wr_en_i, acc_en_i);
        read_data(5'd1, addr_i, wr_en_i, acc_en_i);
        read_data(5'd2, addr_i, wr_en_i, acc_en_i);
        write_data(8'hFF, 5'd3, data_i, addr_i, wr_en_i, acc_en_i);
        write_data(8'hEE, 5'd4, data_i, addr_i, wr_en_i, acc_en_i);
        write_data(8'hDD, 5'd5, data_i, addr_i, wr_en_i, acc_en_i);
        read_data(5'd3, addr_i, wr_en_i, acc_en_i);
        read_data(5'd4, addr_i, wr_en_i, acc_en_i);
        read_data(5'd5, addr_i, wr_en_i, acc_en_i);
        #clock_period int_i = 16'h0001;
        #clock_period int_i = 16'h0000;
        read_data(5'd17, addr_i, wr_en_i, acc_en_i);
        #clock_period int_i = 16'h0300;
        #clock_period int_i = 16'h0000;
        read_data(5'd18, addr_i, wr_en_i, acc_en_i);
        #clock_period int_i = 17'h10000;
        #clock_period int_i = 17'h00000;
        read_data(5'd19, addr_i, wr_en_i, acc_en_i);
        #clock_period int_i = 17'h00001;
        #clock_period int_i = 17'h00000;
        read_data(5'd17, addr_i, wr_en_i, acc_en_i);
        #clock_period int_i = 16'h0300;
        #clock_period read_data(5'd18, addr_i, wr_en_i, acc_en_i);
        #clock_period $stop;
    end
endmodule
