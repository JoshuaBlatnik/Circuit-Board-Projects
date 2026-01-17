module orGate (a, b, y);             // or gate module
  input  a;                           // input a
  input  b;                           // input b
  output y;                           // output y
  assign y = a | b;                   // y equals a or b
endmodule                             // end