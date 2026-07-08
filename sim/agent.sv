`timescale 1ns / 1ps

class agent ;

monitor mon;
driver drv;
generator gen; 

virtual alu_if.DRIVER vifd;
virtual alu_if.MONITOR vifm;
mailbox #(transaction) gen2driv;
mailbox #(transaction) mon2scrb;
int num_tx;

function new (input virtual alu_if.DRIVER vifd ,input  virtual alu_if.MONITOR vifm,input mailbox #(transaction) mon2scrb,input int num_tx);
this.mon2scrb=mon2scrb;
this.vifd=vifd;
this.vifm=vifm;
this.num_tx=num_tx;
endfunction 

function void build();
gen2driv=new();
gen=new(gen2driv, num_tx);
drv=new(vifd ,gen2driv);
mon=new(vifm,mon2scrb);
endfunction

task run();
fork
    gen.run();
    drv.run();
    mon.run();
join_any
endtask

endclass