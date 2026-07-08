`timescale 1ns / 1ps

class monitor;

mailbox #(transaction) mon2scrb;
virtual alu_if.MONITOR vif;

function new(virtual alu_if.MONITOR vif,mailbox #(transaction) mon2scrb);
    this.vif=vif;
    this.mon2scrb=mon2scrb;
endfunction 

task run();
    transaction pipeline_queue[$]; 
    transaction tx;
    transaction completed_tx;
    
    forever begin
        @(vif.cb);
        
        // 1. Capture the input that is ENTERING the pipeline
        tx = new();
        tx.in_a = vif.in_a;
        tx.in_b = vif.in_b;
        tx.opcode = vif.opcode;
        tx.shift_amt = vif.shift_amt;
        
        // Add to queue
        pipeline_queue.push_back(tx);
        
        // 2. When queue hits 3, the oldest transaction's result is perfectly aligned on the output pins
        if (pipeline_queue.size() == 3) begin
            
            completed_tx = pipeline_queue.pop_front();
            completed_tx.result = vif.cb.result;
            completed_tx.mult_hi = vif.cb.mult_hi;
            completed_tx.flags = vif.cb.flags;
            mon2scrb.put(completed_tx);
            completed_tx.display("[NEW MONITOR] : ");
        end
    end 
endtask

endclass