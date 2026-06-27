`timescale 1ns / 1ps

module tb_program_counter();

    // Khai báo các tín hiệu kết nối với module PC
    reg clk;
    reg rst;
    reg ld_pc;
    reg inc_pc;
    reg [31:0] pc_in;
    wire [31:0] pc_out;

    // Khởi tạo module Program Counter (Unit Under Test - UUT)
    program_counter uut (
        .clk(clk),
        .rst(rst),
        .ld_pc(ld_pc),
        .inc_pc(inc_pc),
        .pc_in(pc_in),
        .pc_out(pc_out)
    );

    // Tạo xung Clock: chu kỳ 10ns (100MHz)
    always #5 clk = ~clk;

    initial begin
        // --- Giai đoạn 0: Khởi tạo giá trị ban đầu ---
        clk = 0;
        rst = 0;
        ld_pc = 0;
        inc_pc = 0;
        pc_in = 32'h0;

        // --- Giai đoạn 1: Kiểm tra Reset ---
        // Reset kích hoạt mức cao, bộ đếm phải về 0 [cite: 80]
        #10 rst = 1;
        #10 rst = 0;
        
        // --- Giai đoạn 2: Kiểm tra chức năng đếm lên (inc_pc) ---
        // PC phải tăng dần sau mỗi xung clk khi inc_pc = 1 [cite: 83]
        #10 inc_pc = 1;
        #30; // Chạy 3 chu kỳ clk, PC dự kiến = 3

        // --- Giai đoạn 3: Kiểm tra chức năng Load (ld_pc) ---
        // Nạp một địa chỉ bất kỳ (ví dụ: 20) vào bộ đếm [cite: 82]
        #10 ld_pc = 1; pc_in = 32'd20;
        #10 ld_pc = 0; 
        
        // --- Giai đoạn 4: Kiểm tra thứ tự ưu tiên (ld_pc ưu tiên hơn inc_pc) ---
        // Nếu bật cả 2, PC phải ưu tiên Load địa chỉ mới
        #10 ld_pc = 1; inc_pc = 1; pc_in = 32'd50;
        #10 ld_pc = 0; // Sau khi nhả ld_pc, PC sẽ tiếp tục đếm từ 50
        
        // --- Giai đoạn 5: Kiểm tra dừng đếm ---
        #10 inc_pc = 0;
        #20; // PC phải giữ nguyên giá trị không đổi

        #50 $finish; // Kết thúc mô phỏng
    end

    // Giám sát kết quả trên màn hình Console
    initial begin
        $monitor("At time %t: rst=%b, ld_pc=%b, inc_pc=%b, pc_in=%d, pc_out=%d", 
                 $time, rst, ld_pc, inc_pc, pc_in, pc_out);
    end

endmodule