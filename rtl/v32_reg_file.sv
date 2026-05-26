module reg_file_ff #(
    WIDTH = 32
) (
    input logic clk,
    input logic rst_n,
    input logic [WIDTH-1:0] din,
    output logic [WIDTH-1:0] dout
);

    always_ff @(posedge clk, negedge rst_n) begin
        if (!rst_n) 
            dout <= '0;
        else
            dout <= din;
    end
endmodule

module v32_reg_file #(
    parameter DATA_WIDTH = 32,
    parameter N_REGISTERS = 32,
    parameter INST_WIDTH = 32
) (
    input logic clk,
    input logic rst_n,
    input logic [INST_WIDTH-1:0] pc,
    input logic [DATA_WIDTH-1:0] regx_i [0:N_REGISTERS-1],
    output logic [DATA_WIDTH-1:0] regx_o [0:N_REGISTERS-1]
);
    
    genvar i;

    reg_file_ff rx0 (.clk(clk), .rst_n(rst_n), .din(regx_i[0]), .dout(regx_o[0]));
    generate
        for(i = 1; i < N_REGISTERS; i++) begin : int_registers
            reg_file_ff regx (.clk(clk), .rst_n(rst_n), .din(regx_i[i]), .dout(regx_o[i]));
        end
    endgenerate

endmodule
