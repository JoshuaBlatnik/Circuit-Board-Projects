// simple and gate module
module andGate (a, b, y);           // declare the module with ports a b y
  input  a;                          // a is an input bit
  input  b;                          // b is an input bit
  output y;                          // y is an output bit
  assign y = a & b;                  // y equals a and b
endmodule                            // end