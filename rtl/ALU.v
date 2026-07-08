`timescale 1ns / 1ps

module ALU #(parameter width=8)
(   input clk,reset,
    input [width-1:0] in_a,in_b,
    input [$clog2(width)-1:0] shift_amt,
    input [4:0] opcode,
    output [width-1:0] result,multi_hi,
    output [3:0] flags
    );
 
 // wires to connect the signal from other modules  
 wire [width-1:0] art_res,wmult_hi,sht_res,log_res; // arithmetic module result ,shifting module result,logical module result
 wire [width-1:0] mux_out,reg_multhi,reg_result; // reg_res is to drive the output from the register to stage 2 ( flag module )
 wire carry_art,carry_sht,reg_carry_art,reg_carry_sht;
 wire wzero_flag,woverflow_flag,wneg_flag,wcarry_flag; // wire for the flag module 
 wire [4:0] reg_opcode;
 wire [width-1:0] regin_a,regin_b;
 
 //stage 1 - Operations
 
 arithemetic_op #(.width(width)) a1(
    .in_a(in_a),
    .in_b(in_b),
    .opcode(opcode[1:0]),
    .result(art_res),
    .carry_out(carry_art),
    .mult_hi(wmult_hi));
 barrel_shifter_op #(.width(width))b1(
    .in_a(in_a),
    .in_b(in_b),
    .opcode(opcode[3:0]),
    .shift_amount(shift_amt),
    .carry_out(carry_sht),
    .result(sht_res) );
 logical_op #(.width(width)) l1(
    .in_a(in_a),
    .in_b(in_b),
    .opcode(opcode[2:0]),  
    .result(log_res) );
  mux_sel #(.width(width)) m1(
    .sel(opcode[4:3]),
    .inp_art(art_res),
    .inp_sht(sht_res),
    .inp_log(log_res),
    .y(mux_out) );
    
// Storing the result from stage 1 into pipeline registers 

  register #(.width(width)) r_mux(
    .clk(clk),.reset(reset),.data_in(mux_out),.data_out(reg_result)
  );
  register #(.width(width)) r_multhi(
    .clk(clk),.reset(reset),.data_in(wmult_hi),.data_out(reg_multhi)
  );
  register #(.width(5)) r_opcode(
    .clk(clk),.reset(reset),.data_in(opcode),.data_out(reg_opcode)
  );
  register #(.width(1)) r_carry_art(
    .clk(clk),.reset(reset),.data_in(carry_art),.data_out(reg_carry_art)
  );
  register #(.width(1)) r_carry_sht(
    .clk(clk),.reset(reset),.data_in(carry_sht),.data_out(reg_carry_sht)
  );
  register #(.width(width)) r_ina(
    .clk(clk),.reset(reset),.data_in(in_a),.data_out(regin_a)
  );
  register #(.width(width)) r_inb(
    .clk(clk),.reset(reset),.data_in(in_b),.data_out(regin_b)
  );
  
// Stage 2 - updating the flags
  
  flag_update #(.width(width)) f1(
    .in_a(regin_a),
    .in_b(regin_b),
    .result(reg_result),
    .carry_art(reg_carry_art),
    .carry_sht(reg_carry_sht),
    .opcode(reg_opcode),
    .carry_flag(wcarry_flag),
    .zero_flag(wzero_flag),
    .neg_flag(wneg_flag),
    .overflow_flag(woverflow_flag) );

//Stage 3  - Final output 

  register #(.width(4)) r_flags(
    .clk(clk),.reset(reset),.data_in({wcarry_flag,wzero_flag,wneg_flag,woverflow_flag}),
    .data_out(flags)
  );
  register #(.width(width)) r_final_mulhi(
    .clk(clk),.reset(reset),.data_in(reg_multhi),.data_out(multi_hi)
  );
  register #(.width(width)) r_result(
    .clk(clk),.reset(reset),.data_in(reg_result),.data_out(result)
  );
  
endmodule
