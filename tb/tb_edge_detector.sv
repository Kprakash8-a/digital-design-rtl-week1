module tb_edge_detector;
logic clk, rst_n, async_in;
logic synced_out, rise_edge;
int pulse_count = 0;

edge_detector_sync dut (
    .clk(clk), .rst_n(rst_n), .async_in(async_in),
    .synced_out(synced_out), .rise_edge(rise_edge)
);

initial clk = 0;
always #5 clk = ~clk;

always @(posedge clk) begin
    #1; // Wait 1ns to allow outputs to settle
    if (rise_edge) pulse_count++;
end

initial begin
    rst_n = 0; async_in = 0;
    #12 rst_n = 1;
    #1 async_in = 1; // Rising edge
    #44 async_in = 0; // Falling edge
    #25;

if (pulse_count == 1)
    $display(" === PASS: Detected 1 rising edge as expected ===");
else
    $error(" === FAIL: Expected 1 pulse, got %0d ===", pulse_count);

    $finish;
end     
endmodule