`timescale 1 ps / 1 ps

module orGate_tb;

  wire t_y;                           // output from the unit
  reg  t_a, t_b;                      // inputs for the unit
  localparam DURATION = 30;           // thirty ps total run

  orGate my_gate(                     // connect the unit
    .a(t_a),
    .b(t_b),
    .y(t_y)
  );

  initial begin
    $monitor("%b%b%b", t_a, t_b, t_y); // print a b y
    t_a = 1'b0;  t_b = 1'b0;          // 0 ps
    #5  t_a = 1'b1; t_b = 1'b0;       // 5 ps
    #5  t_a = 1'b0; t_b = 1'b1;       // 10 ps
    #5  t_a = 1'b1; t_b = 1'b1;       // 15 ps
    #5  t_a = 1'b0; t_b = 1'b0;       // 20 ps
  end

  initial begin
    $dumpfile("orGate_tb.vcd");       // vcd file name
    $dumpvars(0, orGate_tb);          // dump signals
    #(DURATION);                      // wait for the duration
    $display("Finished");
    $finish;
  end

endmodule