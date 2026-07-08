`timescale 1ns / 1ps

class scoreboard ;

mailbox #(transaction) mon2scrb;

function new (mailbox #(transaction) mon2scrb);
    this.mon2scrb=mon2scrb;
endfunction

task run();
transaction tx ;
bit [7:0] exp_res,exp_multhi;
bit [3:0] exp_flags;
bit z_flag,n_flag,o_flag,c_flag;

forever begin
    exp_res=8'h00;
    exp_multhi=8'h00;
    exp_flags=4'h0;
    z_flag=0;n_flag=0;o_flag=0;c_flag=0;
    mon2scrb.get(tx); 
    case(tx.opcode[4:3])
    2'b00: begin
        case (tx.opcode[2:0])
            3'b000: begin // ADD Operation
                {c_flag, exp_res} = tx.in_a + tx.in_b;
                o_flag = (tx.in_a[7] == tx.in_b[7]) && (exp_res[7] != tx.in_a[7]);
                    end
                        
            3'b001: begin // SUB Operation
                {c_flag, exp_res} = tx.in_a - tx.in_b;
                o_flag = (tx.in_a[7] != tx.in_b[7]) && (exp_res[7] != tx.in_a[7]);
                    end
                        
            3'b010: begin // MULTIPLY Operation
                {exp_multhi, exp_res} = tx.in_a * tx.in_b;
                    end
        endcase
        z_flag = (exp_res == 8'h00) && (exp_multhi == 8'h00); // Zero Flag
        n_flag = exp_res[7];
           end //end for arithmetic module case 

    2'b01: begin // logical module
        case (tx.opcode[2:0])
            3'b000: exp_res = tx.in_a & tx.in_b;  // AND
            3'b001: exp_res = tx.in_a | tx.in_b;  // OR
            3'b100: exp_res = tx.in_a ^ tx.in_b;  // XOR
            3'b010: exp_res = ~tx.in_a;           // NOT A
            3'b011: exp_res = ~tx.in_b;           // NOT B
        endcase
        z_flag = (exp_res == 8'h00); // Zero Flag
        n_flag = exp_res[7];
           end // end for logical module case

    2'b10: begin
       bit [7:0] inp_sel;
       inp_sel = (tx.opcode[3]) ? tx.in_b : tx.in_a;
       case (tx.opcode[2:0])
            3'b000: begin //(LSL)
                exp_res = inp_sel << tx.shift_amt;
                if (tx.shift_amt != 0) begin
                    c_flag = inp_sel[8 - tx.shift_amt];
                end
            end
       
            3'b001: begin   //(LSR)
                exp_res = inp_sel >> tx.shift_amt;
                if (tx.shift_amt != 0) begin
                    c_flag = inp_sel[tx.shift_amt - 1];
                end
            end

            3'b010: begin  //(ASR)
                exp_res = $unsigned($signed(inp_sel) >>> tx.shift_amt);
                if (tx.shift_amt != 0) begin
                    c_flag = inp_sel[tx.shift_amt - 1];
                end
            end
            
            3'b011: begin //(ROL)
                exp_res = (inp_sel << tx.shift_amt) | (inp_sel >> (8 - tx.shift_amt));
                if (tx.shift_amt != 0) begin
                    c_flag = inp_sel[8 - tx.shift_amt];
                end
            end

            3'b100: begin //ROR
                exp_res = (inp_sel >> tx.shift_amt) | (inp_sel << (8 - tx.shift_amt));
                if (tx.shift_amt != 0) begin
                    c_flag = inp_sel[tx.shift_amt - 1];
                end
            end
            default: begin
                exp_res = 8'hFF;
                c_flag   = 1'b0;
        end 
    endcase
            z_flag = (exp_res == 8'h00) && (exp_multhi == 8'h00); // Zero Flag
            n_flag = exp_res[7];
    end
    endcase
    exp_flags = {z_flag, o_flag, n_flag, c_flag};

    if ((tx.result == exp_res) && 
    ((tx.opcode[4:3] != 2'b00 || tx.opcode[2:0] != 3'b010) || (tx.mult_hi == exp_multhi)) && 
    (tx.flags[3] == c_flag) && 
    (tx.flags[2] == z_flag) && 
    (tx.flags[1] == n_flag) && 
    (tx.flags[0] == o_flag)) begin
        $display("[SCOREBOARD PASS] Opcode: 5'b%b | InA: 0x%h | InB: 0x%h | Result Matches: 0x%h | Flags Match: 4'b%b", tx.opcode, tx.in_a, tx.in_b, tx.result, tx.flags);
    end else begin
        $error("[SCOREBOARD FAIL] Opcode: 5'b%b | Result: 0x%h (Exp: 0x%h) | Flags: 4'b%b (Exp: 4'b%b) | Z=%b, N=%b, O=%b, C=%b", 
                tx.opcode, tx.result, exp_res, tx.flags, exp_flags, z_flag, n_flag, o_flag, c_flag);
    end                          
end
endtask
endclass