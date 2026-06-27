module instruction_register (
    input wire clk,
    input wire rst,          // Reset đồng bộ, kích hoạt mức cao[cite: 1]
    input wire ld_ir,        // Tín hiệu cho phép nạp lệnh từ Controller[cite: 1]
    input wire [31:0] data_in, // Lệnh 32-bit đọc từ Memory[cite: 1]
    
    // Các output được tách ra từ instruction word
    output wire [2:0] opcode,  // 3-bit opcode đưa tới Controller và ALU[cite: 1]
    output wire [4:0] operand  // 5-bit địa chỉ/toán hạng[cite: 1]
);

    // Thanh ghi nội bộ lưu toàn bộ instruction word 32-bit[cite: 1]
    reg [31:0] ir_reg;

    always @(posedge clk) begin
        if (rst) begin
            ir_reg <= 32'b0;
        end else if (ld_ir) begin
            ir_reg <= data_in; // Nạp lệnh mới khi có tín hiệu ld_ir[cite: 1]
        end
        // Giữ nguyên giá trị nếu không có tín hiệu load[cite: 1]
    end

    // Tách các trường dữ liệu (Bit-slicing)
    // Đề bài quy định 3-bit opcode và 5-bit toán hạng[cite: 1].
    // Giả định chuẩn thiết kế phổ biến: operand nằm ở 5 bit cuối [4:0], opcode nằm ở 3 bit tiếp theo [7:5].
    // Bạn hãy điều chỉnh lại các index này (ví dụ opcode [2:0], operand [7:3]) 
    // cho khớp với quy ước gán bit (Instruction Format) mà nhóm bạn đã thống nhất.
    assign operand = ir_reg[4:0];
    assign opcode  = ir_reg[7:5];

endmodule