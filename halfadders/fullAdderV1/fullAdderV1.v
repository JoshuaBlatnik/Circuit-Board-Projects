/* Verilog file for fullAdderV1 */             // file header
module fullAdderV1(a1, b1, c1_in, s1, c1_out); // declare module and ports
  input  a1, b1, c1_in;                         // two data bits and carry in
  output s1, c1_out;                            // sum and carry out

  wire p;                                       // helper wire for partial sum
  wire g;                                       // helper wire for generate

  assign p      = a1 ^ b1;                      // partial sum
  assign g      = a1 & b1;                      // generate carry from a and b
  assign s1     = p ^ c1_in;                    // final sum
  assign c1_out = g | (p & c1_in);              // final carry
endmodule                                       // end of module