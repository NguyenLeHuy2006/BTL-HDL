module controller (
    input wire clk,
    input wire rst,
    input wire [2:0] opcode,
    input wire is_zero,
    output reg sel, rd, ld_ir, halt, inc_pc, ld_ac, ld_pc, wr, data_e
);

    // Khai báo 8 trạng thái hoạt động 
    localparam INST_ADDR  = 3'd0;
    localparam INST_FETCH = 3'd1;
    localparam INST_LOAD  = 3'd2;
    localparam IDLE       = 3'd3;
    localparam OP_ADDR    = 3'd4;
    localparam OP_FETCH   = 3'd5;
    localparam ALU_OP     = 3'd6;
    localparam STORE      = 3'd7;

    reg [2:0] current_state, next_state;

    // Khối 1: State Register - Hoạt động khi có xung lên của clk 
    always @(posedge clk) begin
        if (rst) current_state <= INST_ADDR; // Trạng thái reset là INST_ADDR 
        else current_state <= next_state;
    end

    // Khối 2: Next State Logic - Hoạt động liên tục theo thứ tự 
    always @(*) begin
        case (current_state)
            INST_ADDR:  next_state = INST_FETCH;
            INST_FETCH: next_state = INST_LOAD;
            INST_LOAD:  next_state = IDLE;
            IDLE:       next_state = OP_ADDR;
            OP_ADDR:    next_state = OP_FETCH;
            OP_FETCH:   next_state = ALU_OP;
            ALU_OP:     next_state = STORE;
            STORE:      next_state = INST_ADDR;
            default:    next_state = INST_ADDR;
        endcase
    end

    // Khối 3: Output Logic - Dựa theo trạng thái và opcode 
    always @(*) begin
        // Mặc định tất cả bằng 0 để tránh sinh ra latch ngoài ý muốn
        sel = 0; rd = 0; ld_ir = 0; halt = 0; 
        inc_pc = 0; ld_ac = 0; ld_pc = 0; wr = 0; data_e = 0;

        case (current_state)
            INST_ADDR: begin
                sel = 1;
            end
            INST_FETCH: begin
                sel = 1; rd = 1;
            end
            INST_LOAD: begin
                sel = 1; rd = 1; ld_ir = 1;
            end
            IDLE: begin
                sel = 1; rd = 1; ld_ir = 1;
            end
            OP_ADDR: begin
                if (opcode == 3'b000) halt = 1; // HLT: opcode 000 
                inc_pc = 1;                     // inc_pc = 1 ở pha OP_ADDR 
            end
            OP_FETCH: begin
                // ALUOP = 1 nếu opcode là ADD (010), AND (011), XOR (100), LDA (101) 
                if (opcode == 3'b010 || opcode == 3'b011 || opcode == 3'b100 || opcode == 3'b101) rd = 1;
            end
            ALU_OP: begin
                if (opcode == 3'b010 || opcode == 3'b011 || opcode == 3'b100 || opcode == 3'b101) begin
                    rd = 1;
                    ld_ac = 1;
                end
                if (opcode == 3'b001 && is_zero) inc_pc = 1; // Lệnh SKZ: cờ is_zero 
                if (opcode == 3'b111) ld_pc = 1;             // Lệnh JMP 
                if (opcode == 3'b110) data_e = 1;            // Lệnh STO 
            end
            STORE: begin
                if (opcode == 3'b010 || opcode == 3'b011 || opcode == 3'b100 || opcode == 3'b101) rd = 1;
                if (opcode == 3'b111) ld_pc = 1;
                if (opcode == 3'b110) begin
                    data_e = 1;
                    wr = 1;                                  // Ghi dữ liệu 
                end
            end
        endcase
    end
endmodule