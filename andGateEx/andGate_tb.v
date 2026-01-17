`timescale 1 ps / 1 ps               // set time unit and time step to picoseconds

module andGate_tb;                   // start the testbench module

  wire t_y;                          // wire to read the output from the unit
  reg  t_a, t_b;                     // regs to drive inputs a and b
  localparam DURATION = 30;          // run the sim for thirty ps total

  andGate my_gate(                   // make one unit under test named my_gate
    .a(t_a),                         // connect testbench a to unit a
    .b(t_b),                         // connect testbench b to unit b
    .y(t_y)                          // connect testbench y wire to unit y
  );

  initial begin                      // drive input changes and print values
    $monitor("%b%b%b", t_a, t_b, t_y); // print a b y whenever any one changes
    t_a = 1'b0;  t_b = 1'b0;         // time 0 ps
    #5  t_a = 1'b1; t_b = 1'b0;      // time 5 ps
    #5  t_a = 1'b0; t_b = 1'b1;      // time 10 ps
    #5  t_a = 1'b1; t_b = 1'b1;      // time 15 ps
    #5  t_a = 1'b0; t_b = 1'b0;      // time 20 ps
  end

  initial begin                      // set up the wave dump and stop time
    $dumpfile("andGate_tb.vcd");     // name of the vcd file
    $dumpvars(0, andGate_tb);        // dump all signals in this testbench
    #(DURATION);                     // wait for the full duration
    $display("Finished");            // print a final message
    $finish;                         // end the sim
  end

endmodule                            // end of testbench