module edge_detector_sync (
    input logic clk,        // Clock signal
    input logic rst_n,      // Active-low reset (0 = clear output, 1 = run)
    input logic async_in,   // Asynchronous input signal to detect edges on
    output logic synced_out, // Synchronized output signal (1 clock cycle delayed)
    output logic rise_edge  
);

logic sync_ff1, sync_ff2, prev_sync; 

always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        sync_ff1 <= 1'b0;
        sync_ff2 <= 1'b0;
        prev_sync <= 1'b0;
    end else begin
        sync_ff1 <= async_in;
        sync_ff2 <= sync_ff1;
        prev_sync <= sync_ff2;
    end
end

assign synced_out = sync_ff2;
assign rise_edge = !prev_sync && sync_ff2;

endmodule