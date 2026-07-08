`timescale 1ns / 1ps

module tb_top();

logic clk=0;
logic reset ;
parameter num_tx=100;
always #5 clk=~clk;

alu_if aluif(clk);

ALU #(.width(8)) dut (
        .clk(clk),          
        .reset(reset),      
        .in_a(aluif.in_a),   
        .in_b(aluif.in_b),
        .shift_amt(aluif.shift_amt),
        .opcode(aluif.opcode),
        .result(aluif.result),
        .multi_hi(aluif.mult_hi),
        .flags(aluif.flags)
    );
    
test t;
initial begin 
t=new(aluif,num_tx);
t.build();
reset=1;
#30;
reset=0;
@(posedge clk)
t.run();
#500;
$finish;
end
endmodule 
