module shift_reg_4bit (
  input  logic       clk,        // Clock signal
  input  logic       rst_n,      // Active-low reset (0 = clear, 1 = run)
  input  logic       en,         // Shift enable (1 = shift left, 0 = hold)
  input  logic       serial_in,  // 1-bit serial data input
  output logic [3:0] q           // 4-bit parallel output
);

  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n)
      q <= 4'b0000;
    else if (en)
      q <= {q[2:0], serial_in};  // Shifts existing bits left and inserts serial_in at bit 0
  end

endmodule
