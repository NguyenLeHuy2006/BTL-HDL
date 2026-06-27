module risc_cpu (
    input wire clk,
    input wire rst
);

    // Khai báo các dây nối (wires) nội bộ
    wire [31:0] pc_out, mux_out, ac_out, alu_out, data_bus;
    wire [2:0] opcode;
    wire [4:0] operand;
    wire is_zero;
    
    // Dây điều khiển từ Controller
    wire sel, rd, ld_ir, halt, inc_pc, ld_ac, ld_pc, wr, data_e;

    // Mở rộng operand 5-bit thành 32-bit (Zero-padding)
    wire [31:0] ir_addr_ext = {27'b0, operand};

    // 1. Controller
    controller ctrl_inst (
        .clk(clk), .rst(rst), .opcode(opcode), .is_zero(is_zero),
        .sel(sel), .rd(rd), .ld_ir(ld_ir), .halt(halt),
        .inc_pc(inc_pc), .ld_ac(ld_ac), .ld_pc(ld_pc), .wr(wr), .data_e(data_e)
    );

    // 2. Program Counter
    program_counter pc_inst (
        .clk(clk), .rst(rst), .ld_pc(ld_pc), .inc_pc(inc_pc),
        .pc_in(ir_addr_ext), // Load địa chỉ đích từ câu lệnh JMP
        .pc_out(pc_out)
    );

    // 3. Address Mux
    address_mux mux_inst (
        .sel(sel),
        .pc_addr(pc_out),
        .ir_addr(ir_addr_ext),
        .mux_out(mux_out)
    );

    // 4. Memory (Sử dụng inout data port) 
    memory mem_inst (
        .clk(clk), .rd(rd), .wr(wr),
        .address(mux_out),
        .data(data_bus)
    );

    // Tri-state buffer cho cổng inout của Memory:
    // Nếu data_e = 1 (Lệnh STO), cho phép ghi dữ liệu từ ALU ra data_bus.
    // Nếu không, nhả bus ra (High-Z) để Memory có thể đọc dữ liệu.
    assign data_bus = (data_e) ? alu_out : 32'hZZZZ_ZZZZ;

    // 5. Instruction Register
    instruction_register ir_inst (
        .clk(clk), .rst(rst), .ld_ir(ld_ir),
        .data_in(data_bus),
        .opcode(opcode),
        .operand(operand)
    );

    // 6. Accumulator
    accumulator ac_inst (
        .clk(clk), .rst(rst), .ld_ac(ld_ac),
        .data_in(alu_out),
        .data_out(ac_out)
    );

    // 7. ALU
    alu alu_inst (
        .inA(ac_out),
        .inB(data_bus),
        .opcode(opcode),
        .alu_out(alu_out),
        .is_zero(is_zero)
    );

endmodule