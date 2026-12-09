module tb_fsm_1011;
    logic clk, rst_n, in, detected;

    fsm_1011 dut (
        .clk(clk),
        .rst_n(rst_n),
        .in(in),
        .detected(detected)
    );

// 10ns clock 
initial clk = 0;
always #5 clk = ~clk;

//Overlapping stream: 1,0,1,1 (Match #1), 0,1,1 (Match #2)
logic [0:6] stream = 7'b1011011;

initial begin
    //Apply reset
    rst_n = 0; in = 0;
    @(posedge clk);
    @(negedge clk);
    rst_n = 1;

// Feed all 7 bits one clock cycle at a time
for (int i = 0; i < 7; i++) begin
    in = stream[i];
    @(posedge clk);
    #1; // Wait 1ns to allow outputs to settle
    $display("Bit %0d (in=%0b) | State=%0d -> detected=%0b", i, in, dut.current_state, detected);
end

    $finish;
end
endmodule