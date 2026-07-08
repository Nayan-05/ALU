`timescale 1ns / 1ps

 module arithemetic_op #(parameter width=8)
// port connection with changable width for the ALU 
( input [width-1:0] in_a,in_b,
  input [1:0] opcode,
  output reg [width-1:0] result,
  output reg carry_out,
  output reg [width-1:0] mult_hi // to store the higher 8 bits of multiplication
);

// internal signal 
reg [(2*width)-1:0]temp;
wire carry_in;

// local parameter declaration 
localparam ADD = 2'b00;
localparam SUB = 2'b01;
localparam MUL = 2'b10;
 
// opcode[0] =1 for subtraction( using 2's compliment addition ) and 0 for direct addition 
assign carry_in = opcode[0] ;

// Logic inside case statement  
always @(*) begin 

    case(opcode) 
    
        ADD:begin
            {carry_out,result} = in_a + in_b+ carry_in;
            mult_hi=0;
        end
    
        SUB:begin
             {carry_out,result} = in_a + carry_in + (~in_b) ;
            mult_hi=0;
        end
    
        MUL:begin
            temp = in_a * in_b ;
            result = temp[width-1:0];
            mult_hi = temp[(2*width)-1:width];
            carry_out =0;
        end
        
        default: begin
             result = {width{1'b0}};
             carry_out=0;
             mult_hi=0;
             temp=0;
        end
    endcase
end
endmodule
