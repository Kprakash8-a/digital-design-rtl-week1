class SequenceDetector1011:
    def __init__(self):
        self.state = "S_IDLE"

    def step(self, bit_in):
        transitions = {
            "S_IDLE": {1: "S_1",    0: "S_IDLE"},
            "S_1":    {1: "S_1",    0: "S_10"},
            "S_10":   {1: "S_101",  0: "S_IDLE"},
            "S_101":  {1: "S_1011", 0: "S_10"},
            "S_1011": {1: "S_1",    0: "S_10"},
        }
        self.state = transitions[self.state][bit_in]
        detected = 1 if self.state == "S_1011" else 0
        return self.state, detected


fsm = SequenceDetector1011()
stream = [1, 0, 1, 1, 0, 1, 1]

for idx, bit in enumerate(stream):
    state, det = fsm.step(bit)
    print(f"Bit {idx} (in={bit}) | State={state:<6} -> detected={det}")
