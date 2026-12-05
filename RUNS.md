# Synthesis run log
Add a line BEFORE starting a run (status: running); fill in results when it finishes.

| Run | Owner | Design | PEs | Target (ns) | Status | Slack | Area (um^2) | Switch+Leak (mW) | Notes |
|---|---|---|---|---|---|---|---|---|---|
| A  | Weston | Stage 1  | 16 | 2.0  | done | -0.562 | 162,642 | 23.23 | |
| B  | Weston | Stage 1  | 4  | 0.5  | done | -1.735 | 42,896  |       | timing probe |
| C  | Weston | Stage 2  | 4  | 0.7  | done | -0.714 | 50,073  |       | timing probe |
| C2 | Weston | Stage 2b | 4  | 0.9  | done | -0.307 | 52,003  |       | |
| C3 | Weston | Stage 2c | 4  | 1.0  | done | -0.330 | 49,142  |       | |
| C4 | Weston | Stage 2d | 4  | 1.0  | done | -0.162 | 54,445  | 17.92 | |
| D  | Weston | Stage 2b | 64 | 1.5  | done | -0.066 | 700,457 |       | |
| E  | Weston | Stage 2c | 64 | 1.65 | done | -0.560 | 654,768 |       | retiming failed |
| K1 | Kai | Stage 2d + RND merge + one-hot execute | 4 | 1.0 | done | -0.084 | 52,916 | 18.79 | vs C4: ~7% better FoM score; branch kai/rnd-merge |
| K2 | Kai | Stage 2d + RND merge + one-hot execute | 64 | 1.6 | done | -0.011 | 700,883 | 181.58 | missed by 0.011 ns; ~FoM 290-300 at a met clock; critical path is feed-forward (multiplier to adder), not the loop |
| K4 | Kai | Stage 2d + RND merge + operand pre-select + 3-input product sum | 64 | 1.6 | running | | | | compare with K2 |
| K3 | Kai | Stage 2d + RND merge (K2 rerun) | 64 | 1.65 | done | -0.111 | 700,284 | | reached 1.761 ns; looser target came out slower than K2 |
| K5 | Kai | Stage 2d + RND merge + 5th stage (combined-product reg) | 64 | 1.5 | done | -0.054 | 765,148 | | reached 1.554 ns, fastest 64-PE clock so far; branch kai/5stage |
| K6 | Kai | Redesign B + mid register (PE_MID_STAGE=1) | 4 | 2.0 | done | | | | compare with B1; branch kai/b8mid |
| K7 | Kai | Redesign B + mid register | 64 | 2.0 | running | | | | branch kai/b8mid |
| K8 | Kai | Redesign B + mid register | 128 | 2.0 | done | | | | branch kai/b8mid; area must stay < 1M |
| K9 | Kai | Redesign B + mid register, K7 + incremental fix (keep unloaded flops) | 64 | 2.0 | done | 0.0000 (MET) | 431,219 | | VALID - new final candidate | K7 missed by 0.0031 ns; branch kai/b8mid |
| K10 | Kai | carry-save MAC + mid register | 4 | 2.0 | done | | | | vs M4cg; branch kai/csmac-mid |
| C128 | Kai | carry-save MAC (C64 design) + clock gating | 128 | 2.0 | done | 0.0000 (MET) | 846,069 | | VALID - new final candidate | | | | C64 at 128 PEs; area must stay < 1M |
| K13 | Kai | Redesign B + mid register (K8) + incremental fix | 128 | 2.0 | done | -0.1026 | 850,445 | | incremental recovered only ~14 ps vs K8 | | | | K8 missed by 0.117 ns |
| E0 | Kai | carry-save MAC + mid register + dont_retime | 4 | 1.0 | done | | | | timing-floor probe vs CF4 (1.30 ns) |
| F3 | Kai | carry-save MAC + mid register + dont_retime | 128 | 1.4 | done | | | | aiming for FoM <= 100 |
| K12 | Kai | C64 area breakdown (DesignWare blocks kept separate) | 4 | 2.0 | done | | | | measurement only: multipliers 44%, tree 6%, adder 7% of PE |
| D0 | Kai | C64 design + set_dont_retime on PE input regs | 4 | 2.0 | done | +0.0003 (MET) | 27,196 | | 296 regs matched; ~5% less power than M4cg |
| D1 | Kai | C128 design + set_dont_retime | 128 | 2.0 | done | | | | does the ~5% power saving hold at 128 PEs? |
| D2 | Kai | C128 design + set_dont_retime | 128 | 1.6 | done | | | | compare with D3: is the broadcast fixed? |
| D3 | Kai | C128 design, no change (comparison run) | 128 | 1.6 | done | | | | baseline for D2 |
| F4 | Kai | carry-save MAC + mid register + dont_retime (input) | 128 | 1.55 | done | | | | just above F3 reached clock |
| F5 | Kai | carry-save MAC + mid register + dont_retime (input) | 128 | 1.6 | done | | | | safety margin |
| F6 | Kai | carry-save MAC + mid register + dont_retime (input) | 128 | 1.5 | done | | | | stretch |
| F3b | Kai | F3 + dont_retime on mid register too | 128 | 1.4 | done | | | | keeps stage boundaries as written; vs F3 |
| G1 | Kai | F3 design + guard band (clock 1.53, margin 0.13) | 128 | 1.53 | done | -0.0231 | 950,299 | | netlist meets ~1.553 ns |
| G2 | Kai | F3 design + guard band (clock 1.55, margin 0.15) | 128 | 1.55 | done | -0.0031 | 950,299 | | identical netlist to G1; meets ~1.553 ns |
| G3 | Kai | F3 design + guard band (clock 1.57, margin 0.17) | 128 | 1.57 | done | | | | same netlist as G1/G2 expected: +0.017 |
| G4 | Kai | F3 design + guard band (clock 1.60, margin 0.20) | 128 | 1.6 | done | | | | safety margin |
| G2i | Kai | G2 + incremental fix | 128 | 1.55 | done | | | | close G2 3 ps miss |
| G64 | Kai | F3 design + guard band (clock 1.30, margin 0.15) | 64 | 1.3 | done | | | | only shot below FoM 100 |
| G6 | Kai | G2i at 1.48 ns (margin 0.08, effective 1.40) + incremental | 128 | 1.48 | done | +0.0063 (MET) | 956,092 | | same netlist as G2i; FoM ~99.6 |
