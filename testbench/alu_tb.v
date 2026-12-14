
module alu_tb;

reg [3:0] A, B;
reg [2:0] opcode;

wire [3:0] result;
wire carry, zero;

integer passed = 0;
integer failed = 0;

// Connect the ALU
alu uut (
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result),
    .carry(carry),
    .zero(zero)
);

// Task to automatically verify ALU outputs
task check_result;
    input [3:0] expected_result;
    input expected_carry;
    input expected_zero;

    begin
        #1;

        if ((result !== expected_result) ||
            (carry !== expected_carry) ||
            (zero !== expected_zero)) begin

            $display("FAIL | Opcode=%b | Expected=%b, Carry=%b, Zero=%b | Got=%b, Carry=%b, Zero=%b",
                opcode, expected_result, expected_carry,
                expected_zero, result, carry, zero);

            failed = failed + 1;
        end
        else begin
            $display("PASS | Opcode=%b | Result=%b Carry=%b Zero=%b",
                opcode, result, carry, zero);

            passed = passed + 1;
        end
    end
endtask

initial begin

    $dumpfile("simulation/alu.vcd");
    $dumpvars(0, alu_tb);

    $monitor("Time=%0t | A=%b B=%b | Opcode=%b | Result=%b Carry=%b Zero=%b",
             $time, A, B, opcode, result, carry, zero);

    // Test 1: Normal addition
    A = 4'b0011;
    B = 4'b0010;
    opcode = 3'b000;
    #10;
    check_result(4'b0101, 1'b0, 1'b0);

    // Test 2: Addition with carry
    A = 4'b1111;
    B = 4'b0001;
    opcode = 3'b000;
    #10;
    check_result(4'b0000, 1'b1, 1'b1);

    // Test 3: Addition resulting in zero
    A = 4'b0000;
    B = 4'b0000;
    opcode = 3'b000;
    #10;
    check_result(4'b0000, 1'b0, 1'b1);

    // Test 4: Subtraction without borrow
    A = 4'b0101;
    B = 4'b0011;
    opcode = 3'b001;
    #10;
    check_result(4'b0010, 1'b1, 1'b0);

    // Test 5: Subtraction with borrow
    A = 4'b0011;
    B = 4'b0101;
    opcode = 3'b001;
    #10;
    check_result(4'b1110, 1'b0, 1'b0);

    // Test 6: Zero result from subtraction
    A = 4'b0101;
    B = 4'b0101;
    opcode = 3'b001;
    #10;
    check_result(4'b0000, 1'b1, 1'b1);

    // Test 7: AND
    A = 4'b1010;
    B = 4'b1100;
    opcode = 3'b010;
    #10;
    check_result(4'b1000, 1'b0, 1'b0);

    // Test 8: Reserved opcode 101
    A = 4'b1010;
    B = 4'b1100;
    opcode = 3'b101;
    #10;
    check_result(4'b0000, 1'b0, 1'b1);

    // Test 9: Reserved opcode 110
    opcode = 3'b110;
    #10;
    check_result(4'b0000, 1'b0, 1'b1);

    // Test 10: Reserved opcode 111
    opcode = 3'b111;
    #10;
    check_result(4'b0000, 1'b0, 1'b1);

    // Test 11: OR
    A = 4'b1010;
    B = 4'b1100;
    opcode = 3'b011;
    #10;
    check_result(4'b1110, 1'b0, 1'b0);

    // Test 12: XOR
    A = 4'b1010;
    B = 4'b1100;
    opcode = 3'b100;
    #10;
    check_result(4'b0110, 1'b0, 1'b0);

    // Final test summary
    $display("\n========== TEST SUMMARY ==========");
    $display("Total tests : %0d", passed + failed);
    $display("Passed      : %0d", passed);
    $display("Failed      : %0d", failed);
    $display("==================================");

    $finish;

end

endmodule
