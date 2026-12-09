class DFlipFlop():
    def __init__(self):
        self.q = 0  # Initialize the state of the flip-flop to 0

    def clock_tick(self, rst_n, en, d):
        if rst_n == 0:
            self.q = 0  # Reset the flip-flop state to 0 when reset is active
        elif en == 1:
            self.q = d  # Update the flip-flop state to the input value when enabled

        return self.q  # Return the current state of the flip-flop

dff = DFlipFlop()  # Create an instance of the DFlipFlop class
print("Reset:     q =", dff.clock_tick(rst_n=0, en=0, d=1))  # Output: 0
print("en=0, d=1: q =", dff.clock_tick(rst_n=1, en=0, d=1))  # Output: 0 (holds old value)
print("en=1, d=1: q =", dff.clock_tick(rst_n=1, en=1, d=1))  # Output: 1 (captures d)