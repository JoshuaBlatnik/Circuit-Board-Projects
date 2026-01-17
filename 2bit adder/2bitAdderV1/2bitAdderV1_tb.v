`timescale 1 ps / 1 ps        // time unit and precision

module two_bit_adder_tb;      // testbench start

  reg  A1, A0;                // A inputs
  reg  B1, B0;                // B inputs
  wire S2, S1, S0;            // sum outputs

  // device under test
  two_bit_adder dut (         // connect the top module
    .A1(A1), .A0(A0),         // A bits
    .B1(B1), .B0(B0),         // B bits
    .S2(S2), .S1(S1), .S0(S0) // sum bits
  );

  integer i;                  // loop index

  initial begin               // main test process
    $dumpfile("2bitAdderV1_tb.vcd");
    $dumpvars(0, two_bit_adder_tb); // record all signals

    // try every input case
    // i holds A1 A0 B1 B0 packed in four bits
    for (i = 0; i < 16; i = i + 1) begin
      {A1, A0, B1, B0} = i[3:0]; // assign bits from i
      #10;                       // wait ten ps per case
    end

    #10;                         // small tail time
    $finish;                     // stop sim
  end

endmodule                       // testbench end