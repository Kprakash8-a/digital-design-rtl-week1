module tb_up_down_counter;
  localparam int WIDTH = 4;

  logic             clk, rst_n, en, up;
  logic [WIDTH-1:0] count;
  logic [WIDTH-1:0] expected_count;
  int               errors = 0;

  // Instantiate parameterized DUT
  up_down_counter #(.WIDTH(WIDTH)) dut (
    .clk(clk),
    .rst_n(rst_n),
    .en(en),
    .up(up),
    .count(count)
  );

  // 10ns clock
  initial clk = 0;
  always #5 clk = ~clk;

  // Golden Reference Model (Predicts expected count on every clock edge)
  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n)
      expected_count <= '0;
    else if (en)
      expected_count <= up ? (expected_count + 1'b1) : (expected_count - 1'b1);
  end

  // Automated Scoreboard Checker
  always @(posedge clk) begin
    #1; // Wait 1ns for flip-flop outputs to settle
    if (count !== expected_count) begin
      $error("[FAIL] Time=%0t: expected=%0d, got=%0d", $time, expected_count, count);
      errors++;
    end else begin
      $display("[PASS] Time=%0t | en=%0b up=%0b | count=%0d", $time, en, up, count);
    end
  end

  // Stimulus sequence
  initial begin
    rst_n = 0; en = 0; up = 1;
    repeat (2) @(posedge clk);
    @(negedge clk);
    rst_n = 1;

    // 1. Count UP for 5 cycles (0 -> 5)
    en = 1; up = 1;
    repeat (5) @(posedge clk);

    // 2. Hold for 2 cycles (stays at 5)
    @(negedge clk); en = 0;
    repeat (2) @(posedge clk);

    // 3. Count DOWN for 7 cycles (5 -> 0 -> wraps to 15 -> 14)
    @(negedge clk); en = 1; up = 0;
    repeat (7) @(posedge clk);

    #2;
    if (errors == 0)
      $display("=== ALL UP/DOWN COUNTER TESTS PASSED ===");
    else
      $display("=== FAILED WITH %0d ERRORS ===", errors);

    $finish;
  end
endmodule
