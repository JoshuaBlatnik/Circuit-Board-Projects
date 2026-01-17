/* Verilog file for halfAdderV1 */           // file header
module halfAdderV1(a1, b1, s1, c1_out);      // declare module and its ports
  input  a1, b1;                              // two one bit inputs
  output s1, c1_out;                          // one bit sum and one bit carry

  assign s1     = a1 ^ b1;                    // sum is XOR of inputs
  assign c1_out = a1 & b1;                    // carry is AND of inputs
endmodule                                      // end of module