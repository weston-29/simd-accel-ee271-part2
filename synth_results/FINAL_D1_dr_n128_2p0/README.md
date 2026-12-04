# Final design: D1 (FoM 135.6, valid)

- Design: carry-save MAC (Weston's csmac branch, commit e8cac93) at 128 PEs
- Synthesis: C64's script (clock gating) + set_dont_retime on each PE's input register (9,472 cells)
- Clock: 2.0 ns, slack MET (0.0000)
- Area: 843,725 um^2 (limit 1,000,000)
- Power: 137.11 mW switching + 17.32 mW leakage = 154.43 mW
- Cycles: 2,071 / 1,047 / 1,047 = 4,165 (all three equivalence tests pass at 128 PEs; see tests/)
- FoM = (4,165 x 2.0)^2.3 x 843,725 x 154.43 x 1e-15 = 135.6 (baseline 734.2, -81.5%)

Folders: rtl/ = the exact RTL synthesized; reports/ = all Design Compiler reports;
dc_synth.tcl = the script used; compile.log = the full synthesis log; tests/ = 128-PE equivalence logs.
