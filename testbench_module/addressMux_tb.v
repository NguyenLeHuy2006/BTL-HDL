`timescale 1ns / 1ps

module tb_address_mux();

    // Khai báo tham số độ rộng để test
    parameter WIDTH = 32;

    // Khai báo các tín hiệu kết nối
    reg sel;
    reg [WIDTH-1:0] pc_addr;
    reg [WIDTH-1:0] ir_addr;
    wire [WIDTH-1:0] mux_out;

    // Khởi tạo module Address Mux (UUT)
    address_mux #(
        .WIDTH(WIDTH)
    ) uut (
        .sel(sel),
        .pc_addr(pc_addr),
        .ir_addr(ir_addr),
        .mux_out(mux_out)
    );

    initial begin
        // --- Giai đoạn 0: Khởi tạo giá trị ---
        sel = 0;
        pc_addr = 32'hAAAA_AAAA; // Địa chỉ giả lập từ PC
        ir_addr = 32'hBBBB_BBBB; // Địa chỉ giả lập từ IR (sau zero_ext)
        
        #10;

        // --- Giai đoạn 1: Kiểm tra chọn PC (Pha nạp lệnh) ---
        // Theo yêu cầu: sel = 1 chọn PC 
        sel = 1;
        #10;
        if (mux_out == pc_addr) 
            $display("Test Pass: sel=1, mux_out = PC_ADDR");
        else 
            $display("Test Fail: sel=1, mux_out != PC_ADDR");

        // --- Giai đoạn 2: Kiểm tra chọn IR (Pha thực thi) ---
        // Theo yêu cầu: sel = 0 chọn IR 
        sel = 0;
        #10;
        if (mux_out == ir_addr) 
            $display("Test Pass: sel=0, mux_out = IR_ADDR");
        else 
            $display("Test Fail: sel=0, mux_out != IR_ADDR");

        // --- Giai đoạn 3: Kiểm tra thay đổi dữ liệu đầu vào ---
        pc_addr = 32'h1234_5678;
        #5; // Mux là mạch tổ hợp (assign), kết quả phải thay đổi ngay lập tức
        if (mux_out == ir_addr) $display("Dung: Dang chon IR nen thay doi PC khong anh huong");
        
        sel = 1;
        #5;
        if (mux_out == pc_addr) $display("Dung: Da cap nhat theo PC moi");

        #20 $finish;
    end

endmodule