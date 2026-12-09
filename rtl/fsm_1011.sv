module fsm_1011 (
  input  logic clk,
  input  logic rst_n,
  input  logic in,
  output logic detected
);

  typedef enum logic [2:0] {
    S_IDLE = 3'd0,
    S_1    = 3'd1,
    S_10   = 3'd2,
    S_101  = 3'd3,
    S_1011 = 3'd4    // No comma after the last item!
  } state_t;

  state_t current_state, next_state;


//Part 1: State Register (Flip-Flop)
always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        current_state <= S_IDLE;  // Reset to initial state
    else
        current_state <= next_state;  // Transition to next state
end

  // Part 2: Next-State Logic (Combinational)
  always_comb begin
    next_state = current_state; // Default prevents accidental latches
    case (current_state)
      S_IDLE:  if (in) next_state = S_1;    else next_state = S_IDLE;
      S_1:     if (in) next_state = S_1;    else next_state = S_10;
      S_10:    if (in) next_state = S_101;  else next_state = S_IDLE;
      S_101:   if (in) next_state = S_1011; else next_state = S_10;
      S_1011:  if (in) next_state = S_1;    else next_state = S_10;
      default: next_state = S_IDLE;
    endcase
  end


// Part 3: Moore Output Logic (Depends only on current state)
assign detected = (current_state == S_1011);  // Output high when in final state

endmodule