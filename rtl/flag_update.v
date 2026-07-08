`timescale 1ns / 1ps

module flag_update #(parameter width=8)
(    input [width-1:0] in_a,in_b,result,
     input carry_art,carry_sht,
     input [4:0] opcode,
     output reg carry_flag,zero_flag,neg_flag,overflow_flag
);

//opcode for module selection
localparam art_mod = 2'b00;
localparam sht_mod= 2'b10;
// Sub-opcode for arithmetic operations [1:0]
localparam ADD = 2'b00;
localparam SUB = 2'b01;

always @(*) begin 

    zero_flag = 0;
    carry_flag = 0;
    neg_flag = 0;
    overflow_flag = 0;
    
    zero_flag = (result == {width{1'b0}});
    neg_flag = result[width-1];
    // inside arthmetic block check if ADD or SUB and update the overflow_flag and carry_flag
    if (opcode[4:3] == art_mod) begin
        carry_flag = carry_art;
        if ( opcode[1:0] == ADD) begin
            overflow_flag = ( (in_a[width-1] == in_b[width-1]) && (in_a[width-1] != result[width-1]) );
            end
        else if (opcode[1:0] == SUB) begin
            overflow_flag = ( (in_a[width-1] != in_b[width-1]) && (in_a[width-1] != result[width-1]));
            end
    end
    else if( opcode[4:3] == sht_mod) begin
        carry_flag = carry_sht;
         end
 end
endmodule
