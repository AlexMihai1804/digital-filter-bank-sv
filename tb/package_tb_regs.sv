package package_tb_regs;
import package_global::*;
localparam time clock_period = 10;

task automatic write_data(
    input logic [7:0] write_data,
    input logic [addr_width-1:0] write_addr,
    ref logic [7:0] data_i,
    ref logic [addr_width-1:0] addr_i,
    ref logic wr_en_i,
    ref logic acc_en_i
);
acc_en_i = 1;
wr_en_i = 1;
data_i = write_data;
addr_i = write_addr;
#clock_period;
endtask

task automatic read_data(
    input logic [addr_width-1:0] write_addr,
    ref logic [addr_width-1:0] addr_i,
    ref logic wr_en_i,
    ref logic acc_en_i
);
acc_en_i = 1;
wr_en_i = 0;
addr_i = write_addr;
#clock_period;
endtask
endpackage
