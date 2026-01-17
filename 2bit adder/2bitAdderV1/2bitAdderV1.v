// Two bit adder top
module two_bit_adder(         // module start
  input  wire A1, A0,         // input A bits
  input  wire B1, B0,         // input B bits
  output wire S2, S1, S0      // sum bits with carry out
);

  wire c0;                    // carry from bit zero

  // least significant bit uses a half adder
  half_adder ha0 (            // instance of half adder
    .A(A0),                   // connect A0
    .B(B0),                   // connect B0
    .S(S0),                   // sum bit zero
    .C(c0)                    // carry to next stage
  );

  // most significant bit uses a full adder
  full_adder fa1 (            // instance of full adder
    .A(A1),                   // connect A1
    .B(B1),                   // connect B1
    .Cin(c0),                 // carry from first stage
    .S(S1),                   // sum bit one
    .Cout(S2)                 // final carry out
  );

endmodule                     // module end