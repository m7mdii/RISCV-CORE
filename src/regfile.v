module regfile #(
    parameter WIDTH = 32,
    parameter REGS  = 32
)(
    input  wire                   clk,
    input  wire                   we,
    input  wire [$clog2(REGS)-1:0] rs1_addr,
    input  wire [$clog2(REGS)-1:0] rs2_addr,
    input  wire [$clog2(REGS)-1:0] rd_addr,
    input  wire [WIDTH-1:0]        wd,
    output wire [WIDTH-1:0]        rs1_data,
    output wire [WIDTH-1:0]        rs2_data
);

    reg [WIDTH-1:0] regs [0:REGS-1];
    integer i;

    initial begin
        for (i = 0; i < REGS; i = i + 1) begin
            regs[i] = {WIDTH{1'b0}};
        end
    end

    always @(posedge clk) begin
        if (we && (rd_addr != 5'd0)) begin
            regs[rd_addr] <= wd;
        end
    end

    assign rs1_data = (rs1_addr == 5'd0) ? {WIDTH{1'b0}} : regs[rs1_addr];
    assign rs2_data = (rs2_addr == 5'd0) ? {WIDTH{1'b0}} : regs[rs2_addr];

endmodule
