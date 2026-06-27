module address_mux #(
    parameter WIDTH = 32  // Độ rộng mặc định là 32, có thể thay đổi bằng parameter
)(
    input wire sel,                     // Tín hiệu chọn từ khối Controller
    input wire [WIDTH-1:0] pc_addr,     // Địa chỉ lệnh từ Program Counter
    input wire [WIDTH-1:0] ir_addr,     // Địa chỉ toán hạng từ Instruction Register
    output wire [WIDTH-1:0] mux_out     // Địa chỉ đầu ra kết nối tới Memory
);

    // Dựa vào bảng mô tả Controller[cite: 1]:
    // sel = 1: Chọn địa chỉ từ PC (trong các pha INST_ADDR, INST_FETCH, INST_LOAD, IDLE) để nạp lệnh[cite: 1].
    // sel = 0: Chọn địa chỉ từ Instruction Register (trong các pha OP_ADDR, OP_FETCH, ALU_OP, STORE) để lấy toán hạng[cite: 1].
    
    assign mux_out = (sel) ? pc_addr : ir_addr;

endmodule