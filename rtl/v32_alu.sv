package alu_pkg;
    typedef enum logic [3:0] {
        NONE,
        ADD,
        AND,
        OR,
        SLT,
        SLTU,
        SLL,
        SRA,
        SRL,
        SUB,
        XOR
    } alu_op;
endpackage

module v32_reg_file #(
    parameter DATA_WIDTH = 32
) (
    input logic en,
    input logic rst_n,
    input logic clk,
    input logic [3:0] alu_code,
    input logic [DATA_WIDTH-1:0] rs1,
    input logic [DATA_WIDTH-1:0] rs2,
    output logic [DATA_WIDTH-1:0] rd
);
    // Should I add an output checking whether the alu code belongs to a list of valid codes?

    logic [DATA_WIDTH-1:0] adder_out;
    logic [DATA_WIDTH-1:0] and_out;
    logic [DATA_WIDTH-1:0] or_out;
    logic slt_out;
    logic [DATA_WIDTH-1:0] xor_out; 
    logic [DATA_WIDTH-1:0] result_in;

    // The following bit definitions generated through IA
    // Opcodes
    //localparam logic [6:0] OPCODE_OP     = 7'b0110011; // R-type register-register
    //localparam logic [6:0] OPCODE_OP_IMM = 7'b0010011; // I-type register-immediate
    
    // funct3 codes (3 bits)
    //localparam logic [2:0] F3_ADD_SUB = 3'b000;
    //localparam logic [2:0] F3_SLL     = 3'b001;
    //localparam logic [2:0] F3_SLT     = 3'b010;
    //localparam logic [2:0] F3_SLTU    = 3'b011;
    //localparam logic [2:0] F3_XOR     = 3'b100;
    //localparam logic [2:0] F3_SRL_SRA = 3'b101;
    //localparam logic [2:0] F3_OR      = 3'b110;
    //localparam logic [2:0] F3_AND     = 3'b111;
    
    // funct7 codes (7 bits) for R-type and shift-immediate encodings
    //localparam logic [6:0] F7_ADD    = 7'b0000000; // ADD (also used by many ops)
    //localparam logic [6:0] F7_SUB    = 7'b0100000; // SUB (same funct3 as ADD)
    //localparam logic [6:0] F7_SRL    = 7'b0000000; // SRL
    //localparam logic [6:0] F7_SRA    = 7'b0100000; // SRA
    
    // For I-type shift-immediate instructions the top imm bits (imm[11:5]) hold the same funct7
    //localparam logic [6:0] F7_SLLI   = 7'b0000000; // SLLI uses imm[11:5]=0
    //localparam logic [6:0] F7_SRLI   = 7'b0000000; // SRLI uses imm[11:5]=0
    //localparam logic [6:0] F7_SRAI   = 7'b0100000; // SRAI uses imm[11:5]=0100000

    always_comb begin
        case (alu_code)
        4'b0000:
            begin
            adder_out = '0;
            and_out = '0;
            or_out = '0;
            slt_out = '0;
            xor_out = '0;
            result_in = rs1;
            end
        4'b0001:
            begin
            adder_out = rs1 + rs2;
            and_out = '0;
            or_out = '0;
            slt_out = '0;
            xor_out = '0;
            result_in = adder_out;
            end
        4'b0010:
            begin
            adder_out = '0;
            and_out = rs1 & rs2;
            or_out = '0;
            slt_out = '0;
            xor_out = '0;
            result_in = and_out;
            end
        4'b0011:
            begin
            adder_out = '0;
            and_out = '0;
            or_out = rs1 | rs2;
            slt_out = '0;
            xor_out = '0;
            result_in = or_out;
            end
        4'b0100:
            begin
            adder_out = '0;
            and_out = '0;
            or_out = '0;
            slt_out = (signed'(rs1) < signed'(rs2)) ? 1'b1 : 1'b0;
            xor_out = '0;
            result_in = {{(DATA_WIDTH-1){1'b0}}, slt_out};
            end
        4'b0101:
            begin
            adder_out = '0;
            and_out = '0;
            or_out = '0;
            slt_out = (rs1 < rs2) ? 1'b1 : 1'b0;
            xor_out = '0;
            result_in = {{(DATA_WIDTH-1){1'b0}}, slt_out};
            end
        4'b0110:
            begin
            adder_out = '0;
            and_out = '0;
            or_out = '0;
            slt_out = '0;
            xor_out = '0;
            result_in = rs1 << rs2;
            end
        4'b0111:
            begin
            adder_out = '0;
            and_out = '0;
            or_out = '0;
            slt_out = '0;
            xor_out = '0;
            result_in = rs1 >>> rs2;
            end
        4'b1000:
            begin
            adder_out = '0;
            and_out = '0;
            or_out = '0;
            slt_out = '0;
            xor_out = '0;
            result_in = rs1 >> rs2;
            end
        4'b1001:
            begin
            adder_out = rs1 - rs2;
            and_out = '0;
            or_out = '0;
            slt_out = '0;
            xor_out = '0;
            result_in = adder_out;
            end
        4'b1010:
            begin
            adder_out = '0;
            and_out = '0;
            or_out = '0;
            slt_out = '0;
            xor_out = rs1 ^ rs2;
            result_in = xor_out;
            end
        default:
            begin
            adder_out = '0;
            and_out = '0;
            or_out = '0;
            slt_out = '0;
            xor_out = '0;
            result_in = '0;
            end
        endcase
    end

    always_ff @(posedge clk, negedge rst_n) begin
        if (!rst_n)
            rd <= '0;
        else
            rd <= result_in;
    end

endmodule
