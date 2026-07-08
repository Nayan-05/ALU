`timescale 1ns / 1ps

class environment ;

agent agt;
scoreboard scb;
virtual alu_if vif; 
mailbox #(transaction) mon2scrb;
int num_tx;

function new(input virtual alu_if vif,input int num_tx);
this.vif=vif;
this.num_tx=num_tx;
endfunction

function build();
mon2scrb=new();
agt=new(vif.DRIVER,vif.MONITOR,mon2scrb,num_tx);
scb=new(mon2scrb);
agt.build();
endfunction

task run();
fork
    agt.run();
    scb.run();
join_none
endtask

endclass