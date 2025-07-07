package package_global;

parameter N = 17;
parameter addr_width = 5;

typedef struct packed {
    logic wd_rst;
    logic int_en;
    logic [3:0] window_size;
    logic [1:0] filter_type;
} reg_type;

endpackage
