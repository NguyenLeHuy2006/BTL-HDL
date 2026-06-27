module program_counter (
    input wire clk,
    input wire rst,          // Reset đồng bộ kích hoạt mức cao
    input wire ld_pc,        // Tín hiệu load địa chỉ mới[cite: 1]
    input wire inc_pc,       // Tín hiệu đếm lên[cite: 1]
    input wire [31:0] pc_in, // Giá trị địa chỉ được load vào (từ lệnh JMP)
    output reg [31:0] pc_out // Địa chỉ chương trình hiện tại (32-bit)[cite: 1]
);

    // Hoạt động khi có xung lên của clk[cite: 1]
    always @(posedge clk) begin
        if (rst) begin
            pc_out <= 32'b0;          // Reset mức cao, bộ đếm trở về 0[cite: 1]
        end else if (ld_pc) begin
            pc_out <= pc_in;          // Load một số bất kì vào bộ đếm[cite: 1]
        end else if (inc_pc) begin
            pc_out <= pc_out + 1'b1;  // Hoạt động bình thường (đếm lên)[cite: 1]
        end
    end

endmodule