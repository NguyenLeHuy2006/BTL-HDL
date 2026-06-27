`timescale 1ns / 1ps

module tb_memory();

    reg clk;
    reg rd;
    reg wr;
    reg [31:0] address;
    
    // Cổng inout cần một dây nối chung (wire)
    wire [31:0] data;
    
    // Đăng ký một biến reg để lái dữ liệu vào cổng inout khi ghi
    reg [31:0] data_in;

    // Khởi tạo module Memory
    memory uut (
        .clk(clk),
        .rd(rd),
        .wr(wr),
        .address(address),
        .data(data)
    );

    // Kỹ thuật lái cổng inout trong Testbench:
    // Khi wr=1, ta đẩy dữ liệu từ data_in ra bus 'data'.
    // Khi wr=0, ta nhả bus (Z) để Memory có thể đẩy dữ liệu ra.
    assign data = (wr) ? data_in : 32'hZZZZ_ZZZZ;

    // Tạo xung Clock
    always #5 clk = ~clk;

    initial begin
        // Khởi tạo
        clk = 0;
        rd = 0;
        wr = 0;
        address = 0;
        data_in = 0;

        #10;

        // --- Giai đoạn 1: Ghi dữ liệu vào Memory ---
        // Ghi giá trị 32'hAABBCCDD vào địa chỉ số 5
        address = 32'd5;
        data_in = 32'hAABBCCDD;
        wr = 1; rd = 0;
        #10; // Đợi sườn lên clk để ghi
        
        // Ghi giá trị 32'h12345678 vào địa chỉ số 10
        address = 32'd10;
        data_in = 32'h12345678;
        #10;
        
        wr = 0; // Kết thúc ghi, nhả bus

        #20;

        // --- Giai đoạn 2: Đọc dữ liệu từ Memory ---
        // Đọc từ địa chỉ số 5
        address = 32'd5;
        rd = 1; wr = 0;
        #10; // Dữ liệu sẽ xuất hiện trên bus 'data' qua lệnh assign
        
        // Đọc từ địa chỉ số 10
        address = 32'd10;
        #10;
        
        rd = 0; // Kết thúc đọc

        // --- Giai đoạn 3: Kiểm tra tính an toàn (Không đọc/ghi cùng lúc) ---
        #10;
        wr = 1; rd = 1; // Theo code của bạn, data sẽ về Z
        #10;

        #50 $finish;
    end

    initial begin
        $monitor("Time: %t | Addr: %d | rd: %b | wr: %b | Data: %h", 
                 $time, address, rd, wr, data);
    end

endmodule