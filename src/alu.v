module alu (
    input wire [3:0] A,
    input wire [3:0] B,
    input wire [2:0] opcode,

    output reg [3:0] result,
    output reg carry,
    output reg zero
);

reg [4:0] temp; //temporary variable

always @(*) begin

    // Default assignments
    result = 4'b0000;
    carry = 1'b0;
    zero = 1'b0;
    temp = 5'b00000;

    if (opcode == 3'b000) begin
        // Addition
        temp = {1'b0, A} + {1'b0, B};
        result = temp[3:0];
        carry = temp[4];
    end

    else if (opcode == 3'b001) begin
        // Subtraction
        temp = {1'b0, A} - {1'b0, B};
        result = temp[3:0];
        carry = ~temp[4];
    end

    else if (opcode == 3'b010) begin
        // AND
        result = A & B;
    end

    else if (opcode == 3'b011) begin
        // OR
        result = A | B;
    end

    else if (opcode == 3'b100) begin
        // XOR
        result = A ^ B;
    end

    else begin
        // Reserved opcodes
        result = 4'b0000;
        carry = 1'b0;
    end

    // Zero flag
    zero = (result == 4'b0000);

end

endmodule
