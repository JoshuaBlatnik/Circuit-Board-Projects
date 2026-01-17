`timescale 1 ps / 1 ps

module notGate_tb;

  wire t_y;                           // output from the unit
  reg  t_a;                           // single input
  localparam DURATION = 30;           // thirty ps run

  notGate my_gate(                    // connect the unit
    .a(t_a),
    .y(t_y)
  );

  initial begin
    $monitor("%b%b", t_a, t_y);       // print a y
    t_a = 1'b0;                       // 0 ps
    #5  t_a = 1'b1;                   // 5 ps
    #5  t_a = 1'b0;                   // 10 ps
    #5  t_a = 1'b1;                   // 15 ps
    #5  t_a = 1'b0;                   // 20 ps
  end

  initial begin
    $dumpfile("notGate_tb.vcd");      // vcd file name
    $dumpvars(0, notGate_tb);         // dump signals
    #(DURATION);                      // wait for the duration
    $display("Finished");
    $finish;
  end

endmodule