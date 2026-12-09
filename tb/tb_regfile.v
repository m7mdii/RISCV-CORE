`timescale 1ns/1ps

module tb_regfile;
    reg         clk;
    reg         we;
    reg  [4:0]  rs1_addr;
    reg  [4:0]  rs2_addr;
    reg  [4:0]  rd_addr;
    reg  [31:0] wd;
    wire [31:0] rs1_data;
    wire [31:0] rs2_data;

    regfile #(.WIDTH(32), .REGS(32)) dut (
        .clk(clk),
        .we(we),
        .rs1_addr(rs1_addr),
        .rs2_addr(rs2_addr),
        .rd_addr(rd_addr),
        .wd(wd),
        .rs1_data(rs1_data),
        .rs2_data(rs2_data)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        we = 0; rs1_addr = 0; rs2_addr = 0; rd_addr = 0; wd = 0;
        #12;

        // Write 0x12345678 into x1 on posedge clk
        we = 1; rd_addr = 5'd1; wd = 32'h1234_5678;
        @(posedge clk);
        #2;
        we = 0;
        rs1_addr = 5'd1;
        #2;
        if (rs1_data !== 32'h1234_5678) $fatal(1, "Write/Read x1 failed");

        // Attempt to write non-zero into x0 (must stay 0)
        we = 1; rd_addr = 5'd0; wd = 32'hFFFF_FFFF;
        @(posedge clk);
        #2;
        we = 0;
        rs2_addr = 5'd0;
        #2;
        if (rs2_data !== 32'd0) $fatal(1, "x0 modified");

        $display("ALL REGFILE TESTS PASSED");
        $finish;
    end
endmodule
