module filt(
    input wire clk_i,
    input wire rst_n_i,
    input wire data_i,
    input wire [1:0] filt_type_i,
    input wire [3:0] wd_size_i,
    input wire int_en_i,
    output logic data_o,
    output logic int_pulse_o
);
logic [11:0] window_size;
always_comb begin
    case (wd_size_i)
        4'b0000: window_size = 4;
        4'b0001: window_size = 8;
        4'b0010: window_size = 16;
        4'b0011: window_size = 32;
        4'b0100: window_size = 48;
        4'b0101: window_size = 64;
        4'b0110: window_size = 128;
        4'b0111: window_size = 256;
        4'b1000: window_size = 512;
        4'b1001: window_size = 640;
        4'b1010: window_size = 768;
        4'b1011: window_size = 896;
        4'b1100: window_size = 1024;
        4'b1101: window_size = 1280;
        4'b1110: window_size = 1536;
        4'b1111: window_size = 2048;
    endcase
end

logic [11:0] counter_rise;
logic data_o_rise;
logic int_pulse_o_rise;
always_ff @(posedge clk_i, negedge rst_n_i) begin
    if (!rst_n_i) begin
        counter_rise <= 0;
        data_o_rise <= 0;
        int_pulse_o_rise <= 0;
    end else begin
        if (data_i) begin
            if (counter_rise < window_size - 1) begin
                counter_rise <= counter_rise + 1;
                data_o_rise <= 0;
            end else begin
                data_o_rise <= 1;
                if (!data_o_rise) begin
                    int_pulse_o_rise <= 1;
                end else begin
                    int_pulse_o_rise <= 0;
                end
            end
        end else begin
            counter_rise <= 0;
            if (counter_rise < window_size - 1) begin
                data_o_rise <= 0;
            end
        end
    end
end

logic [11:0] counter_fall;
logic data_o_fall;
logic int_pulse_o_fall;
always_ff @(posedge clk_i, negedge rst_n_i) begin
    if (!rst_n_i) begin
        counter_fall <= 0;
        data_o_fall <= 0;
        int_pulse_o_fall <= 0;
    end else begin
        if (~data_i) begin
            if (counter_fall < window_size - 1) begin
                counter_fall <= counter_fall + 1;
                data_o_fall <= 1;
            end else begin
                data_o_fall <= 0;
                if (data_o_fall) begin
                    int_pulse_o_fall <= 1;
                end else begin
                    int_pulse_o_fall <= 0;
                end
            end
        end else begin
            counter_fall <= 0;
            if (counter_fall < window_size - 1) begin
                data_o_fall <= 1;
            end
        end
    end
end

logic [11:0] counter_rise_and_fall_r;
logic [11:0] counter_rise_and_fall_f;
logic data_o_rise_and_fall;
logic int_pulse_o_rise_and_fall;
always_ff @(posedge clk_i, negedge rst_n_i) begin
    if (!rst_n_i) begin
        counter_rise_and_fall_r <= 0;
        counter_rise_and_fall_f <= 0;
        data_o_rise_and_fall <= 0;
        int_pulse_o_rise_and_fall <= 0;
    end else begin
        if (data_i) begin
            if (counter_rise_and_fall_r < window_size - 1) begin
                counter_rise_and_fall_r <= counter_rise_and_fall_r + 1;
            end
            if (counter_rise_and_fall_r == window_size - 1) begin
                data_o_rise_and_fall <= 1;
                if (!data_o_rise_and_fall) begin
                    int_pulse_o_rise_and_fall <= 1;
                end else begin
                    int_pulse_o_rise_and_fall <= 0;
                end
            end
            counter_rise_and_fall_f <= 0;
        end else begin
            if (counter_rise_and_fall_f < window_size - 1) begin
                counter_rise_and_fall_f <= counter_rise_and_fall_f + 1;
            end
            if (counter_rise_and_fall_f == window_size - 1) begin
                data_o_rise_and_fall <= 0;
                if (data_o_rise_and_fall) begin
                    int_pulse_o_rise_and_fall <= 1;
                end else begin
                    int_pulse_o_rise_and_fall <= 0;
                end
            end
            counter_rise_and_fall_r <= 0;
        end
    end
end

always_comb begin
    case (filt_type_i)
        2'b00: begin
            data_o = data_i;
            int_pulse_o = 0;
        end
        2'b01: begin
            data_o = data_o_rise;
            int_pulse_o = int_pulse_o_rise & int_en_i;
        end
        2'b10: begin
            data_o = data_o_fall;
            int_pulse_o = int_pulse_o_fall & int_en_i;
        end
        2'b11: begin
            data_o = data_o_rise_and_fall;
            int_pulse_o = int_pulse_o_rise_and_fall & int_en_i;
        end
    endcase
end
endmodule
