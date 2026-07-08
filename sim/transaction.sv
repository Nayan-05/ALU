`timescale 1ns / 1ps
class transaction ;
rand bit [7:0] in_a,in_b;
rand bit [4:0] opcode;
rand bit [2:0] shift_amt;
bit [7:0] result , mult_hi;
bit [3:0] flags;

// constrain to avoid opocde radndomizing to 11 since it is unallocated .
constraint valid_opcode { opcode [4:3] != 2'b11; }

function void display(input string tag);
        $display("[%s] Time=%0t | IN_A=%0b | IN_B=%0b | Opcode=%5b | Shift=%0d | Result=0x%h | MultiHi=0x%h | Flags=4'b%b",
                 tag, $time, in_a, in_b, opcode, shift_amt, result, mult_hi, flags);
    endfunction
endclass

