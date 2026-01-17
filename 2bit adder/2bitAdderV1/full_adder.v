// Full adder
module full_adder(            // module start
  input  wire A,              // first input bit
  input  wire B,              // second input bit
  input  wire Cin,            // carry in
  output wire S,              // sum out
  output wire Cout            // carry out
);
  wire s1;                    // inner sum
  wire c1;                    // carry from A and B
  wire c2;                    // carry from s1 and Cin

  assign s1  = A ^ B;         // first xor
  assign c1  = A & B;         // carry from first stage
  assign S   = s1 ^ Cin;      // final sum
  assign c2  = s1 & Cin;      // carry from second stage
  assign Cout = c1 | c2;      // final carry
endmodule                     // module end