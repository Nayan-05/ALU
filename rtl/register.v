`timescale 1ns / 1ps

module register #(parameter width=8)
(   input clk,reset,
    input [width-1:0] data_in,
    output reg [width-1:0] data_out        
    );
    
always @(posedge clk or posedge reset) begin 
    if ( reset) begin
        data_out <= {width{1'b0}};
    end
    else begin
    data_out <= data_in;
    end
end
endmodule
