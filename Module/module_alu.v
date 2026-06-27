module alu (
    input wire [31:0] inA,     // Toán hạng A (từ Accumulator Register)
    input wire [31:0] inB,     // Toán hạng B (dữ liệu từ Memory)[cite: 1]
    input wire [2:0] opcode,   // Mã lệnh 3-bit[cite: 1]
    output reg [31:0] alu_out, // Kết quả tính toán 32-bit[cite: 1]
    output wire is_zero        // Cờ báo inA bằng 0 (bất đồng bộ)[cite: 1]
);

    // is_zero bất đồng bộ kiểm tra inA có bằng 0 hay không[cite: 1]
    assign is_zero = (inA == 32'b0) ? 1'b1 : 1'b0;

    // ALU thực thi phép toán dựa trên opcode[cite: 1]
    always @(*) begin
        case (opcode)
            3'b000: alu_out = inA;         // HLT: Output inA[cite: 1]
            3'b001: alu_out = inA;         // SKZ: Output inA[cite: 1]
            3'b010: alu_out = inA + inB;   // ADD: inA + inB[cite: 1]
            3'b011: alu_out = inA & inB;   // AND: inA and inB[cite: 1]
            
            // Lưu ý: Tài liệu ghi "Thực hiện XOR" nhưng cột Output ghi "inA or inB"[cite: 1]. 
            // Ở đây hiện thực phép XOR (^) theo đúng tên gọi và mô tả của lệnh.
            3'b100: alu_out = inA ^ inB;   // XOR: inA xor inB 
            
            3'b101: alu_out = inB;         // LDA: Output inB[cite: 1]
            3'b110: alu_out = inA;         // STO: Output inA[cite: 1]
            3'b111: alu_out = inA;         // JMP: Output inA[cite: 1]
            default: alu_out = 32'b0;      // Trạng thái mặc định an toàn
        endcase
    end

endmodule