import subprocess
import os

#List of all week1 scripts to run
verilog_tests = [
    ("1. D Flip-Flop",        ["rtl/d_flip_flop.sv",        "tb/tb_dff.sv"]),
    ("2. 4-Bit Shift Reg",    ["rtl/shift_reg_4bit.sv",     "tb/tb_shift_reg.sv"]),
    ("3. Moore FSM (1011)",   ["rtl/fsm_1011.sv",           "tb/tb_fsm_1011.sv"]),
    ("4. Up/Down Counter",    ["rtl/up_down_counter.sv",    "tb/tb_up_down_counter.sv"]),
    ("5. Edge Detector Sync", ["rtl/edge_detector_sync.sv", "tb/tb_edge_detector.sv"]),
]


# List of all week1 python scripts to run
python_tests = [
    ("Python D Flip-Flop", "d_ff.py"),
    ("Python Moore FSM", "fsm_1011.py"),
]

print("=" * 55)
print("       WEEK 1 AUTOMATED VERIFICATION REGRESSION")
print("=" * 55)

passed = 0
total = len(verilog_tests) + len(python_tests)

# 1. Run all Verilog/SystemVerilog simulations
for name, files in verilog_tests:
    sim_out = "temp_sim.out"
    compile_cmd = ["iverilog", "-g2012", "-o", sim_out] + files
    comp = subprocess.run(compile_cmd, capture_output=True, text=True)

    if comp.returncode != 0:
        print(f"[FAIL] {name:<22} -> Compile Error:\n{comp.stderr}")
        continue

    run = subprocess.run(["vvp", sim_out], capture_output=True, text=True)
    if "ERROR" in run.stdout or "FAIL" in run.stdout or run.returncode != 0:
        print(f"[FAIL] {name:<22} -> Simulation Failure")
    else:
        print(f"[PASS] {name:<22} -> Compiled & Simulated Cleanly")
        passed += 1

    if os.path.exists(sim_out):
        os.remove(sim_out)

# 2. Run all Python OOP reference models
for name, script in python_tests:
    run = subprocess.run(["python", script], capture_output=True, text=True)
    if run.returncode == 0:
        print(f"[PASS] {name:<22} -> Executed Cleanly")
        passed += 1
    else:
        print(f"[FAIL] {name:<22} -> Runtime Error:\n{run.stderr}")

print("=" * 55)
print(f"SUMMARY: {passed}/{total} TESTS PASSED")
print("=" * 55)