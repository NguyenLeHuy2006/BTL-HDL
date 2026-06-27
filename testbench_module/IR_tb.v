`timescale 1ns / 1ps

module tb_instruction_register();

    // Khai báo các tín hiệu
    reg clk;
    reg rst;
    reg ld_ir;
    reg [31:0] data_in;
    wire [2:0] opcode;
    wire [4:0] operand;

    // Khởi tạo module Instruction Register (UUT)
    instruction_register uut (
        .clk(clk),
        .rst(rst),
        .ld_ir(ld_ir),
        .data_in(data_in),
        .opcode(opcode),
        .operand(operand)
    );

    // Tạo xung Clock
    always #5 clk = ~clk;

    initial begin
        // --- Giai đoạn 0: Khởi tạo ---
        clk = 0;
        rst = 0;
        ld_ir = 0;
        data_in = 32'h0;

        // --- Giai đoạn 1: Reset hệ thống ---
        #10 rst = 1;
        #10 rst = 0;

        // --- Giai đoạn 2: Nạp lệnh LDA 20 (Mã máy giả định: 8'b10110100) ---
        // Opcode: 101 (LDA), Operand: 10100 (20)
        #10;
        data_in = 32'b00000000_00000000_00000000_10110100; 
        ld_ir = 1;
        #10; // Đợi sườn lên clk để nạp
        ld_ir = 0;

        // Kiểm tra kết quả tách bit
        if (opcode == 3'b101 && operand == 5'b10100)
            $display("Test 1 Pass: LDA 20 - Opcode: %b, Operand: %d", opcode, operand);
        else
            $display("Test 1 Fail: Opcode: %b, Operand: %d", opcode, operand);

        // --- Giai đoạn 3: Nạp lệnh ADD 21 (Mã máy giả định: 8'b01010101) ---
        // Opcode: 010 (ADD), Operand: 10101 (21)
        #20;
        data_in = 32'b00000000_00000000_00000000_01010101;
        ld_ir = 1;
        #10;
        ld_ir = 0;

        if (opcode == 3'b010 && operand == 5'b10101)
            $display("Test 2 Pass: ADD 21 - Opcode: %b, Operand: %d", opcode, operand);
        else
            $display("Test 2 Fail: Opcode: %b, Operand: %d", opcode, operand);

        // --- Giai đoạn 4: Kiểm tra tính giữ giá trị ---
        // Thay đổi data_in nhưng không bật ld_ir, output không được đổi
        #20;
        data_in = 32'hFFFF_FFFF;
        #10;
        if (opcode == 3'b010)
            $display("Test 3 Pass: Giu nguyen gia tri lenh cu khi ld_ir = 0");

        #50 $finish;
    end

endmodule