/* Testbench for fullAdderV1 */                               // file header
module fullAdderV1_tb;                                        // begin testbench module

  wire t_s1;                                                  // observed sum
  wire t_c1_out;                                              // observed carry out
  reg  t_a1, t_b1, t_c1_in;                                   // driven inputs

  localparam DURATION = 40;                                   // total sim time in ps

  fullAdderV1 my_adder(.a1(t_a1), .b1(t_b1),
                       .c1_in(t_c1_in), .s1(t_s1), .c1_out(t_c1_out));  // instantiate UUT

  initial begin                                               // start stimulus block
    $monitor(t_a1, t_b1, t_c1_in, t_s1, t_c1_out);            // print values on change

    t_a1 = 1'b0; t_b1 = 1'b0; t_c1_in = 1'b0;                 // 000  expect sum 0 carry 0
    #5 t_a1 = 1'b1; t_b1 = 1'b0; t_c1_in = 1'b0;              // 100  expect sum 1 carry 0
    #5 t_a1 = 1'b0; t_b1 = 1'b1; t_c1_in = 1'b0;              // 010  expect sum 1 carry 0
    #5 t_a1 = 1'b1; t_b1 = 1'b1; t_c1_in = 1'b0;              // 110  expect sum 0 carry 1
    #5 t_a1 = 1'b0; t_b1 = 1'b0; t_c1_in = 1'b1;              // 001  expect sum 1 carry 0
    #5 t_a1 = 1'b1; t_b1 = 1'b0; t_c1_in = 1'b1;              // 101  expect sum 0 carry 1
    #5 t_a1 = 1'b0; t_b1 = 1'b1; t_c1_in = 1'b1;              // 011  expect sum 0 carry 1
    #5 t_a1 = 1'b1; t_b1 = 1'b1; t_c1_in = 1'b1;              // 111  expect sum 1 carry 1
  end                                                         // end stimulus block

  initial begin                                               // start dump block
    $dumpfile("fullAdderV1_tb.vcd");                          // vcd output file
    $dumpvars(0, fullAdderV1_tb);                             // record all testbench signals
    #(DURATION) $display("Finished!");                        // report at end of run
    $finish;                                                  // stop simulation
  end                                                         // end dump block
endmodule