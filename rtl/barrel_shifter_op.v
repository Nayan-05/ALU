`timescale 1ns / 1ps

module barrel_shifter_op #(parameter width=8)
(   input [width-1:0] in_a,in_b,
    input [3:0] opcode ,
    input [$clog2(width)-1:0] shift_amount, 
    output reg carry_out, // carry_out will have the bit that leaves last during the shift/rotate .
    output reg [width-1:0] result
);

//LSL - Logical Shift Left
//LSR - Logical Shift Right 
//ASR - Arithemetic Shift Right 
//ROR - Rotate Right 
//ROL - Rotate Left 
//if MSB is 0 then in_a is selected else in_b is selected 
localparam LSL = 4'b0000;
localparam LSR = 4'b0001;
localparam ASR = 4'b0010;
localparam ROL = 4'b0011;
localparam ROR = 4'b0100;

reg [width-1:0] inp_select; //to select between input in_a and in_b 

always @(*) begin

    if (opcode[3]) begin
        inp_select = in_b;
        end
    else begin
        inp_select=in_a;
        end
        
    case(opcode[2:0])
        
        LSL:begin
                result = inp_select << shift_amount;
                if(shift_amount !=0)
                carry_out= inp_select[width-shift_amount] ;
            end 
        LSR:begin
                result = inp_select >> shift_amount;
                if(shift_amount !=0)
                carry_out= inp_select[shift_amount-1] ;
            end 
        ASR:begin
                result = $signed(inp_select) >>> shift_amount;
                if(shift_amount !=0)
                carry_out= inp_select[shift_amount-1] ;
            end 
        ROL:begin
                result = inp_select << shift_amount | inp_select >> (width-shift_amount) ;
                if(shift_amount !=0)
                carry_out= inp_select[width-shift_amount] ;
            end 
        ROR:begin
                result = inp_select >> shift_amount | inp_select << (width-shift_amount) ;
                if(shift_amount !=0)
                carry_out= inp_select[shift_amount-1] ;
            end 
        default:begin
            result = {width{1'b1}};
            carry_out = 1'b0;
                end
    endcase
end
endmodule
