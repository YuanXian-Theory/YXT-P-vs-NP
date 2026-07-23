# YXT-PvsNP

**Topological Decision of P vs NP**  
via YuanXian Theory (YD-T64 + TCSC + CCH Framework)

This repository contains the topological proof of P ≠ NP using the compact 64-torus T⁶⁴ and the True-Circle Self-Consistency (TCSC) axioms.

### Papers
- **paper 1**: *Topological Decision of P vs NP* (May 10, 2026)
- **paper 2**: *P vs NP Topological Proof: T⁶⁴ Rigidity and Computational Complexity Stratification* (July 23, 2026)

### Core Ideas
- Computational problems as path-finding on T⁶⁴ manifold
- P: Construction (global homotopy search)
- NP: Verification (local cycle check)
- π₁(T⁶⁴) ≅ ℤ⁶⁴ implies exponential growth in homotopy classes
- TCSC involution enforces parity constraints (NP-complete)
- CCH framework unifies with other Millennium Problems

### Repository Contents

YXT-PvsNP/
├── README.md                    # Updated README
├── main.tex                     # Latest full paper (LaTeX)
├── main_v1.tex                  # Early version (optional)
├── sage/
│   ├── sat_encoder.py           # SAT to topological encoding
│   └── complexity_scan.py       # Complexity separation simulation
├── lean/
│   ├── Topology.lean            # T^64 topology foundations
│   ├── TCSC_Laws.lean           # TCSC axioms
│   ├── CCH_Framework.lean       # Closed Chain Homotopy
│   └── PvsNPTopologicalProof.lean  # Core P ≠ NP topological proof
├── scripts/
│   └── verify.sh                # One-click verification
├── figures/                     # Generated plots
├── .gitignore
└── LICENSE

### Quick Start
```bash
git clone https://github.com/YuanXian-Theory/YXT-PvsNP.git
cd YXT-PvsNP

# Numerical simulation
sage -python sage/complexity_scan.py

# Lean 4 formalization
cd lean && lake build


# Run numerical simulation
sage -python sage/complexity_scan.py

# Build Lean 4 formalization
cd lean && lake build
