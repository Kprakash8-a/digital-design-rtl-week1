module tb_shift_reg;
  logic       clk;
  logic       rst_n;
  logic       en;
  logic       serial_in;
  logic [3:0] q;

  shift_reg_4bit dut (
    .clk(clk),
    .rst_n(rst_n),
    .en(en),
    .serial_in(serial_in),
    .q(q)
  );

  // 10ns clock (toggles every 5ns)
  initial clk = 0;
  always #5 clk = ~clk;

  initial begin
    // Step 1: Apply reset
    rst_n = 0; en = 0; serial_in = 0;
    @(posedge clk);
    @(negedge clk);
    rst_n = 1;
    en    = 1;

    // Step 2: Shift in 4 bits one per rising clock edge: 1 -> 0 -> 1 -> 1
    serial_in = 1; @(posedge clk); #1; $display("Cycle 1 (in=1): q = %04b", q);
    serial_in = 0; @(posedge clk); #1; $display("Cycle 2 (in=0): q = %04b", q);
    serial_in = 1; @(posedge clk); #1; $display("Cycle 3 (in=1): q = %04b", q);
    serial_in = 1; @(posedge clk); #1; $display("Cycle 4 (in=1): q = %04b", q);

    // Step 3: Disable shift (en=0) and verify q holds 1011 even if serial_in changes
    en = 0; serial_in = 0; @(posedge clk); #1;
    $display("Cycle 5 (en=0): q = %04b (held steady)", q);

    $finish;
  end
endmodule
