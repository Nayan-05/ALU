`timescale 1ns / 1ps

class generator;

mailbox #(transaction) gen2driv;
int num_tx;

function new(input mailbox #(transaction) gen2driv,input int num_tx);
    this.gen2driv=gen2driv;
    this.num_tx=num_tx;
endfunction

task run();
    transaction tx;
    repeat ( num_tx) begin
        tx=new();
        assert(tx.randomize());
        tx.display("Generator : ");
        gen2driv.put(tx);
        #10;
    end
endtask
endclass