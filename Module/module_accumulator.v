module accumulator (
    input wire clk,
    input wire rst,          // Tín hiệu rst đồng bộ và kích hoạt mức cao
    input wire ld_ac,        // Tín hiệu load từ Controller
    input wire [31:0] data_in, // Tín hiệu đầu vào có độ rộng 32 bits (từ ALU)[cite: 1]
    output reg [31:0] data_out // Dữ liệu đầu ra 32-bit
);

    // Register phải hoạt động khi có xung lên của clk[cite: 1]
    always @(posedge clk) begin
        if (rst) begin
            data_out <= 32'b0;
        end else if (ld_ac) begin
            data_out <= data_in; // Khi có tín hiệu load, giá trị đầu vào sẽ chuyển đến đầu ra[cite: 1]
        end
        // Ngược lại giá trị đầu ra sẽ không đổi (giữ nguyên state cũ)[cite: 1]
    end

endmodule