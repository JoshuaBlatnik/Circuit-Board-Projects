// Half adder
module half_adder(            // module start
  input  wire A,              // first input bit
  input  wire B,              // second input bit
  output wire S,              // sum bit
  output wire C               // carry bit
);
  assign S = A ^ B;           // sum is xor
  assign C = A & B;           // carry is and
endmodule                     // module end