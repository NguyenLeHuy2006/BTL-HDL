`timescale 1ns / 1ps

module tb_accumulator();

    // Khai báo các tín hiệu kết nối
    reg clk;
    reg rst;
    reg ld_ac;
    reg [31:0] data_in;
    wire [31:0] data_out;

    // Khởi tạo Unit Under Test (UUT)
    accumulator uut (
        .clk(clk),
        .rst(rst),
        .ld_ac(ld_ac),
        .data_in(data_in),
        .data_out(data_out)
    );

    // Tạo xung Clock (10ns chu kỳ)
    always #5 clk = ~clk;

    initial begin
        // --- Khởi tạo giá trị ---
        clk = 0;
        rst = 0;
        ld_ac = 0;
        data_in = 32'h0;

        // --- Kiểm tra Reset ---
        #10 rst = 1;
        #10 rst = 0;

        // --- Kiểm tra nạp dữ liệu (Load) ---
        // Nạp giá trị 32'h5555_AAAA
        #10 data_in = 32'h5555_AAAA; ld_ac = 1;
        #10 ld_ac = 0; // Nhả tín hiệu load
        
        // --- Kiểm tra tính giữ dữ liệu (Data Retention) ---
        // Thay đổi data_in nhưng ld_ac = 0, data_out phải giữ nguyên
        #10 data_in = 32'hFFFF_FFFF;
        #20;

        // --- Nạp giá trị mới ---
        #10 ld_ac = 1;
        #10 ld_ac = 0;

        #30 $finish;
    end

    // Giám sát kết quả
    initial begin
        $monitor("Time: %t | rst: %b | ld_ac: %b | In: %h | Out: %h", 
                 $time, rst, ld_ac, data_in, data_out);
    end

endmodule