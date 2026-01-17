module notGate (a, y);                // not gate module
  input  a;                           // input a
  output y;                           // output y
  assign y = ~a;                      // y equals not a
endmodule                             // end