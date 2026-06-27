`timescale 1ns / 1ps

module tb_alu();

    // Khai báo các tín hiệu kết nối
    reg [31:0] inA;
    reg [31:0] inB;
    reg [2:0] opcode;
    wire [31:0] alu_out;
    wire is_zero;

    // Khởi tạo Unit Under Test (UUT)
    alu uut (
        .inA(inA),
        .inB(inB),
        .opcode(opcode),
        .alu_out(alu_out),
        .is_zero(is_zero)
    );

    initial begin
        // --- Khởi tạo giá trị ban đầu ---
        inA = 32'd10;
        inB = 32'd5;
        opcode = 3'b000;

        // --- Kiểm tra cờ is_zero bất đồng bộ ---
        #10 inA = 32'd0; // is_zero phải lên 1 ngay lập tức
        #10 inA = 32'd10; // is_zero về 0

        // --- Kiểm tra 8 Opcode ---
        
        // 1. HLT (000): Output = inA
        #10 opcode = 3'b000; 
        
        // 2. SKZ (001): Output = inA
        #10 opcode = 3'b001; 

        // 3. ADD (010): Output = inA + inB (10 + 5 = 15)
        #10 opcode = 3'b010; 

        // 4. AND (011): Output = inA & inB
        #10 opcode = 3'b011; 

        // 5. XOR (100): Output = inA ^ inB
        #10 opcode = 3'b100; 

        // 6. LDA (101): Output = inB (Lấy dữ liệu từ Memory)
        #10 opcode = 3'b101; 

        // 7. STO (110): Output = inA (Chuẩn bị ghi AC vào Memory)
        #10 opcode = 3'b110; 

        // 8. JMP (111): Output = inA
        #10 opcode = 3'b111; 

        #20 $finish;
    end

    // Giám sát kết quả trên Console
    initial begin
        $monitor("Time: %t | Op: %b | inA: %d | inB: %d | Out: %d | Zero: %b", 
                 $time, opcode, inA, inB, alu_out, is_zero);
    end

endmodule