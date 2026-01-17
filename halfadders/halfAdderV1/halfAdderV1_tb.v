/* Testbench for halfAdderV1 */                              // file header
module halfAdderV1_tb;                                       // begin testbench module

  // wires for outputs from the unit under test
  wire t_s1;                                                 // observed sum
  wire t_c1_out;                                             // observed carry

  // regs for driving inputs
  reg  t_a1, t_b1;                                           // driven inputs

  localparam DURATION = 40;                                  // total sim time in ps

  // instantiate the unit under test with named connections
  halfAdderV1 my_adder(.a1(t_a1), .b1(t_b1), .s1(t_s1), .c1_out(t_c1_out));

  // drive the inputs over time
  initial begin                                              // start stimulus block
    $monitor(t_a1, t_b1, t_s1, t_c1_out);                    // print values on change

    t_a1 = 1'b0; t_b1 = 1'b0;                                // time 0  expect 00  sum 0 carry 0
    #5 t_a1 = 1'b1; t_b1 = 1'b0;                             // time 5  expect 10  sum 1 carry 0
    #5 t_a1 = 1'b0; t_b1 = 1'b1;                             // time 10 expect 01  sum 1 carry 0
    #5 t_a1 = 1'b1; t_b1 = 1'b1;                             // time 15 expect 11  sum 0 carry 1
  end                                                        // end stimulus block

  // dumping and finish
  initial begin                                              // start dump block
    $dumpfile("halfAdderV1_tb.vcd");                         // vcd output file
    $dumpvars(0, halfAdderV1_tb);                            // record all testbench signals
    #(DURATION) $display("Finished!");                       // report at end of run
    $finish;                                                 // stop simulation
  end                                                        // end dump block
endmodule                                                    // end testbench