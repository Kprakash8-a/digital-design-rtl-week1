module d_flip_flop (
  input  logic clk,     // Clock signal
  input  logic rst_n,   // Active-low reset (0 = clear output, 1 = run)
  input  logic en,      // Enable (1 = capture d on clock edge, 0 = hold q)
  input  logic d,       // Data input
  output logic q        // Stored output
);

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n)
      q <= 1'b0;        // Asynchronous reset: clears immediately when rst_n drops to 0
    else if (en)
      q <= d;           // Synchronous capture: updates on rising clock edge when en=1
  end

endmodule
