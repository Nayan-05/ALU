`timescale 1ns / 1ps

class driver;
 mailbox #(transaction) gen2driv;
 virtual alu_if.DRIVER vif;
 
 function new(virtual alu_if.DRIVER vif ,mailbox #(transaction) gen2driv);
    this.vif=vif;
    this.gen2driv=gen2driv;
 endfunction 
 
 task run();
    transaction tx;
     forever begin
        gen2driv.get(tx);
        @(vif.cb)
            vif.cb.in_a<=tx.in_a;
            vif.cb.in_b<=tx.in_b;
            vif.cb.opcode<=tx.opcode;
            vif.cb.shift_amt<=tx.shift_amt;
        tx.display("Driver : ");
     end
 endtask
endclass