`timescale 1ns/1ps

module tb_alu;
    reg  [31:0] a;
    reg  [31:0] b;
    reg  [3:0]  alu_op;
    wire [31:0] result;
    wire        zero;

    alu #(.WIDTH(32)) dut (
        .a(a),
        .b(b),
        .alu_op(alu_op),
        .result(result),
        .zero(zero)
    );

    initial begin
        // ADD: 10 + 25 = 35
        a = 32'd10; b = 32'd25; alu_op = 4'b0000; #10;
        if (result !== 32'd35 || zero !== 1'b0) $fatal(1, "ADD failed");

        // SUB to zero: 15 - 15 = 0 (zero = 1)
        a = 32'd15; b = 32'd15; alu_op = 4'b0001; #10;
        if (result !== 32'd0 || zero !== 1'b1) $fatal(1, "SUB zero failed");

        // AND: 0xFF00 & 0x0FF0 = 0x0F00
        a = 32'h0000_FF00; b = 32'h0000_0FF0; alu_op = 4'b0010; #10;
        if (result !== 32'h0000_0F00) $fatal(1, "AND failed");

        // OR: 0xF000 | 0x00F0 = 0xF0F0
        a = 32'h0000_F000; b = 32'h0000_00F0; alu_op = 4'b0011; #10;
        if (result !== 32'h0000_F0F0) $fatal(1, "OR failed");

        // XOR: 0xAAAA ^ 0xFFFF = 0x5555
        a = 32'h0000_AAAA; b = 32'h0000_FFFF; alu_op = 4'b0100; #10;
        if (result !== 32'h0000_5555) $fatal(1, "XOR failed");

        // SLT (signed): -5 < 3 => 1
        a = -32'sd5; b = 32'sd3; alu_op = 4'b0101; #10;
        if (result !== 32'd1) $fatal(1, "SLT failed");

        $display("ALL ALU TESTS PASSED");
        $finish;
    end
endmodule
