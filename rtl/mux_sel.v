`timescale 1ns / 1ps

module mux_sel #(parameter width=8)
(    input [1:0] sel, 
     input [width-1:0] inp_art,inp_log,inp_sht,
     output reg [width-1:0] y
 );
 
 // 00 for arthemetic module
 // 01 for logical module
 // 10 for barrel shifter module 
 // 11 defaults to 0
 
 always @(*) begin
   case(sel) 
    2'b00: begin
        y = inp_art;
            end
    2'b01: begin
        y = inp_log;
            end
    2'b10: begin
        y = inp_sht;
            end
    default: begin
        y={width{1'b0}};
            end  
    endcase  
end  
endmodule
