`timescale 1ns/1ps

interface alu_if(input logic clk);
parameter width =8;
logic [width-1:0] in_a,in_b;
logic [$clog2(width)-1:0] shift_amt;
logic [4:0] opcode;
logic [width-1:0] result, mult_hi ;
logic [3:0] flags;

clocking cb @(posedge clk);
    default input #1 output #1;
    input mult_hi,result,flags;
    output in_a,in_b,opcode,shift_amt;
endclocking 

modport DRIVER (
    clocking cb );
// monitor only observes the signals and cannot drive or change the signals hence input .
modport MONITOR (
    clocking cb,
    input in_a, in_b, opcode, shift_amt );

endinterface
