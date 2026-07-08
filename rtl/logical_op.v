`timescale 1ns / 1ps

module logical_op #(parameter width=8)
(    input [width-1:0] in_a,in_b,
     input [2:0] opcode,
     output reg [width-1:0] result
);

localparam AND = 3'b000;
localparam OR = 3'b001;
localparam NOT_A = 3'b010;
localparam NOT_B = 3'b011;
localparam XOR = 3'b100;

always @(*) begin
    case(opcode) 
    
        AND: begin
            result = in_a & in_b;
            end
        OR: begin
            result = in_a | in_b ;
            end
        XOR: begin
            result = in_a ^ in_b ;
             end
        NOT_A: begin
            result = ~in_a ;
               end
        NOT_B: begin
            result = ~in_b ;
               end
        
        default: begin
            result = {width{1'b0}};
                 end
    endcase
end
endmodule
