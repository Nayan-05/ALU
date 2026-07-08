`timescale 1ns / 1ps

class test;

environment env;
virtual alu_if vif;
int num_tx;

function new (input virtual alu_if vif,input int num_tx);
this.vif=vif;
this.num_tx=num_tx;
endfunction 

function void build();
env=new(vif,num_tx);
env.build();
endfunction

task run();
env.run();
endtask

endclass