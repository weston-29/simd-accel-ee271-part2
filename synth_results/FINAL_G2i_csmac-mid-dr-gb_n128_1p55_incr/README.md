# Final design: G2i (FoM 106.3, valid)

- Design: carry-save MAC (Weston, csmac) + mid register (PE_MID_STAGE = 1, latency 3), branch kai/csmac-mid, 128 PEs
- Synthesis (dc_synth.tcl):
  - clock gating (compile_ultra -retime -gate_clock)
  - set_dont_retime on each PE's input register (9,472 cells)
  - guard band: set_clock_uncertainty -setup 0.15 during optimization (effective target 1.40 ns), set back to 0 before all reports
  - compile_ultra -incremental after the main compile, with compile_delete_unloaded_sequential_cells false set just before it
- Clock: 1.55 ns, slack +0.0763 (MET), 0 violating paths; all reports at the real 1.55 ns clock
- Area: 956,092 um^2 (limit 1,000,000)
- Power: 172.10 mW switching + 19.49 mW leakage = 191.59 mW
- Cycles: 2,072 / 1,048 / 1,048 = 4,168 (all three equivalence tests pass at 128 PEs; see tests/)
- FoM = (4,168 x 1.55)^2.3 x 956,092 x 191.59 x 1e-15 = 106.3 (baseline 734.2: -85.5%; previous best D1 135.6: -21.6%)
