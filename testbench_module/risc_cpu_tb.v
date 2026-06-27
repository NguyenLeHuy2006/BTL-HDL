module tb_risc_cpu;
    reg clk;
    reg rst;

    // Khởi tạo Top Module
    risc_cpu uut (
        .clk(clk),
        .rst(rst)
    );

    // Xung nhịp 10ns (100MHz)
    always #5 clk = ~clk;

    initial begin
        // --- 1. KHỞI TẠO HỆ THỐNG ---
        clk = 0;
        rst = 1; // Kích hoạt reset để FSM về INST_ADDR
        
        // --- 2. NẠP CHƯƠNG TRÌNH VÀO MEMORY ---
        // Cấu trúc 32-bit: 24 bit 0 + 3-bit Opcode + 5-bit Operand
        
        // Addr 0: LDA 20 (Opcode: 101, Operand: 10100 -> 8'hB4)
        uut.mem_inst.ram[0] = 32'h000000B4; 
        
        // Addr 1: ADD 21 (Opcode: 010, Operand: 10101 -> 8'h55)
        uut.mem_inst.ram[1] = 32'h00000055;
        
        // Addr 2: AND 22 (Opcode: 011, Operand: 10110 -> 8'h76)
        uut.mem_inst.ram[2] = 32'h00000076;
        
        // Addr 3: XOR 23 (Opcode: 100, Operand: 10111 -> 8'h97)
        uut.mem_inst.ram[3] = 32'h00000097;
        
        // Addr 4: SKZ 0  (Opcode: 001, Operand: 00000 -> 8'h20)
        uut.mem_inst.ram[4] = 32'h00000020;
        
        // Addr 5: JMP 8  (Opcode: 111, Operand: 01000 -> 8'hE8) -> Lệnh này sẽ bị SKIP
        uut.mem_inst.ram[5] = 32'h000000E8;
        
        // Addr 6: LDA 21 (Opcode: 101, Operand: 10101 -> 8'hB5)
        uut.mem_inst.ram[6] = 32'h000000B5;
        
        // Addr 7: JMP 9  (Opcode: 111, Operand: 01001 -> 8'hE9) -> Nhảy qua Addr 8
        uut.mem_inst.ram[7] = 32'h000000E9;
        
        // Addr 8: HLT    (Opcode: 000, Operand: 00000 -> 8'h00) -> Trap: Nếu lọt vào đây là test fail
        uut.mem_inst.ram[8] = 32'h00000000;
        
        // Addr 9: STO 25 (Opcode: 110, Operand: 11001 -> 8'hD9)
        uut.mem_inst.ram[9] = 32'h000000D9;
        
        // Addr 10: HLT   (Opcode: 000, Operand: 00000 -> 8'h00)
        uut.mem_inst.ram[10] = 32'h00000000;
        
        // --- 3. NẠP DỮ LIỆU ĐẦU VÀO ---
        uut.mem_inst.ram[20] = 32'd10; // Gia tri ban dau
        uut.mem_inst.ram[21] = 32'd5;  // Toan hang cong
        uut.mem_inst.ram[22] = 32'd15; // Toan hang AND (15 = 4 bit 1)
        uut.mem_inst.ram[23] = 32'd15; // Toan hang XOR
        
        // --- 4. BẮT ĐẦU CHẠY MÔ PHỎNG ---
        #15 rst = 0; // Nhả reset
        
        // Đợi đủ chu kỳ máy cho 9 lệnh thực thi (Mỗi lệnh 8 chu kỳ clk = 80ns)
        #800;
        
        // --- 5. ĐÁNH GIÁ KẾT QUẢ TỰ ĐỘNG ---
        $display("---------------------------------------------------");
        $display("Ket qua Testbench 8 Lenh RISC CPU:");
        if (uut.mem_inst.ram[25] == 32'd5)
            $display(">> TEST PASS! Lenh SKZ, JMP va cac phep tinh hoat dong hoan hao. RAM[25] = %d", uut.mem_inst.ram[25]);
        else
            $display(">> TEST FAIL! RAM[25] = %d (Expected: 5). Kiem tra lai logic JMP hoac SKZ.", uut.mem_inst.ram[25]);
        $display("---------------------------------------------------");
$finish;
    end
endmodule