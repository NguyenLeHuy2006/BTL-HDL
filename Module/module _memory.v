module memory (
    input wire clk,
    input wire rd,      // Tín hiệu cho phép đọc (read enable)
    input wire wr,      // Tín hiệu cho phép ghi (write enable)
    input wire [31:0] address, // Địa chỉ 32-bit[cite: 1]
    inout wire [31:0] data     // Cổng dữ liệu 2 chiều 32-bit[cite: 1]
);
    reg [31:0] ram [0:31];
    assign data = (rd && !wr) ? ram[address[4:0]] : 32'hZZZZ_ZZZZ;
    always @(posedge clk) begin
        if (wr && !rd) begin
            ram[address[4:0]] <= data;
        end
    end

endmodule
