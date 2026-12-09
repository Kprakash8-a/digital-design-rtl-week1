module tb_dff;
      logic clk, rst_n, en, d, q;

  d_flip_flop dut (
      .clk(clk),
      .rst_n(rst_n),
      .en(en),
      .d(d),
      .q(q)
  );

  // Initialize clk to 0 so ~clk toggles cleanly between 0 and 1
  initial clk = 0;
  always #5 clk = ~clk;


    initial begin
         // Step 1: Apply reset
    rst_n = 0; en = 0; d = 0;
    #12;
    $display("Time=%0t | After reset: rst_n=%0b en=%0b d=%0b -> q=%0b", $time, rst_n, en, d, q);

    // Step 2: Release reset, keep en=0, set d=1 (q should stay 0!)
    rst_n = 1; en = 0; d = 1;
    #10;
    $display("Time=%0t | en=0, d=1:   rst_n=%0b en=%0b d=%0b -> q=%0b", $time, rst_n, en, d, q);

    // Step 3: Turn on en=1 (q should capture d=1 on next rising clock edge)
    en = 1;
    #10;
    $display("Time=%0t | en=1, d=1:   rst_n=%0b en=%0b d=%0b -> q=%0b", $time, rst_n, en, d, q);

    // Step 4: Drop rst_n=0 mid-cycle (q should immediately reset to 0)
    rst_n = 0;
    #2;
    $display("Time=%0t | Mid-reset:   rst_n=%0b en=%0b d=%0b -> q=%0b", $time, rst_n, en, d, q);

    $finish;
  end
endmodule