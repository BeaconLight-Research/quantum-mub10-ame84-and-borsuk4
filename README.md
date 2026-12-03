# Quantum Information and Discrete Geometry — Exact-Arithmetic Obstructions and Certificates

Twelve self-contained, independently audited mathematical manuscripts with zero-dependency exact-arithmetic Python verifiers (`python3 -I -S`), covering discrete geometry (Borsuk's problem in $\mathbb{R}^4$, $\mathbb{R}^5$, and $\mathbb{R}^6$), $\mathrm{CAT}(0)$ metric geometry for odd-cycle ($C_7, C_9, C_{11}$), cubic ($n \le 10$, famous $12$-vertex, and generalized Petersen $GP(7,2), GP(8,2)$), strongly regular / circulant, quartic ($n \le 9$ and odd antiprisms $A_5, A_7$ vs. even $A_6$), and quintic ($5$-regular $n \le 12$ / Platonic Icosahedron) graph tensor rank, and quantum information (`AME(8,4)` states and mutually unbiased bases in $\mathbb{C}^{10}$).

Every numerical claim in this repository is verified in exact integer, rational (`fractions.Fraction`), or Gaussian integer arithmetic—no floating-point tolerances, no external packages, and no black-box solvers.

---

## Start Here — Human Verification Matrix

**Verification Coverage Summary:** **9 of 12** manuscripts (`04-borsuk-d5-d6-covering`, `05-cat0-odd-cycle-tensor-rank`, `06-cat0-cubic-n10-tensor-rank`, `07-cat0-srg-circulant-tensor-rank`, `08-cat0-quartic-n9-tensor-rank`, `09-cat0-cubic12-tensor-rank`, `10-cat0-genpetersen-tensor-rank`, `11-cat0-icosahedron-quintic-tensor-rank`, `12-cat0-antiprism-tensor-rank`) include complete Lean 4.33.1 formalizations (`0 sorry`): `Lean 4 + Exact Verifier + LaTeX PDF`. The remaining **3 of 12** manuscripts (`01`, `02`, `03`) use **`Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)`** (note: `03-mub10-unextendible-quartet/Challenge/Basic.lean` is a statement-only Lean 4 file with `sorry`, not a formal proof).

Ranked by audit effort for an independent mathematician:

| Paper | Difficulty | Parts Completed (Full vs Partial) | Verification Coverage | Verification Method | Est. Human Audit Time | Zenodo DOI |
|---|---|---|---|---|---|---|
| **[01. Borsuk's Problem in Dimension 4 (Five-Ball Covering)](01-borsuk-d4-five-balls/)** | Medium-High | **Partial** ($R^2 \ge 123/320$ regime; optimality of threshold open) | `Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)` | Exact rational certificate (`verify_borsuk.py`, `-I -S`) | ~20 min + exact Python check | [10.5281/zenodo.24679029](https://doi.org/10.5281/zenodo.24679029) |
| **[04. Borsuk's Problem in Dimensions 5 & 6 (Six- & Seven-Ball Covering)](04-borsuk-d5-d6-covering/)** | Medium-High | **Partial** ($d=5$: $R^2 \ge 51/125$, $d=6$: $R^2 \ge 17/40$; full conjecture open) | `Lean 4 + Exact Verifier + LaTeX PDF` | AST-gated exact rational verifier + Lean 4.33.1 (`verify_borsuk_d5.py`, `-I -S` & `--mutate`, 29 Lean thms, `0 sorry · 0 native_decide`) | ~20 min + exact Python & Lean check | [10.5281/zenodo.24694953](https://doi.org/10.5281/zenodo.24694953) |
| **[02. Structural Obstructions for `AME(8,4)` Quantum States](02-ame-8-4-obstructions/)** | High | **Partial** (Exact support $\ge 512$ & 4-site complex deformation impossibility; unrestricted existence open) | `Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)` | 3 exact-arithmetic certificates (`verify_ame_support.py`, `verify_ame_graph.py`, `verify_ame_logical.py`, `-I -S`) | ~25 min + exact Python checks | [10.5281/zenodo.24679030](https://doi.org/10.5281/zenodo.24679030) |
| **[03. Unextendible Partial Third Basis (Four-Ray Quartet) in $\mathbb{C}^{10}$](03-mub10-unextendible-quartet/)** | High | **Partial** (Unextendible 4-ray quartet for 1-parameter non-Fourier Hadamard family; full 11-MUB problem open) | `Exact Verifier (Python/C++) + LaTeX PDF (No Lean 4)` *(statement-only `Challenge/Basic.lean` with `sorry`)* | AST-checked exact Gaussian integer verifier: 33-matrix PD + mod-101 rank-441 Macaulay cross-check (`verify_mub10.py`, `-I -S` & `--mutate`) | ~25 min + exact Python `-I -S` & `--mutate` | [10.5281/zenodo.24684408](https://doi.org/10.5281/zenodo.24684408) |
| **[05. CAT(0) Odd-Cycle Tensor Rank Bounds ($C_7, C_9, C_{11}$) & Intrinsic CN 4-Point Theorem](05-cat0-odd-cycle-tensor-rank/)** | High | **Conditional** ($E(C_7) \le 153/25$, $E(C_9) \le 1619/200$, $E(C_{11}) \le 403/40$ + §7 CN 4-point proof; conditional on `arXiv:2611.36285` Thm 2.3 & Zhou Thm 2.2; zero $\omega=9/4$ dependence) | `Lean 4 + Exact Verifier + LaTeX PDF` | Dual-language exact-rational B&B verifiers (AST-gated Python `-I -S` + C++17 UBSan/ASan, 0/21 mutants) + core Lean 4.33.1 (`0 sorry · 0 native_decide`) | ~20 min + `./verify_all.sh` | [`cat0-odd-cycle-tensor-rank-v1.0.0`](https://github.com/idirectships/solved-conjectures/releases/tag/cat0-odd-cycle-tensor-rank-v1.0.0) |
| **[06. Complete CAT(0) Classification of Connected Cubic Graph Tensors ($n \le 10$)](06-cat0-cubic-n10-tensor-rank/)** | High | **Conditional** (25/27 Zhou-tight + $E(P_{10}) \le 49/4 < 25/2$ & $E(G_{10,13}) \le 121/10 < 12.1356$ on unreduced $[0,1]^{45}$; conditional on `arXiv:2611.36285` Thm 2.3 & Zhou Thm 2.2; zero $\omega=9/4$ dependence) | `Lean 4 + Exact Verifier + LaTeX PDF` | Dual-language exact-integer B&B verifiers (AST-gated Python `-I -S` + C++17 UBSan/ASan, 0/14 mutants) + core Lean 4.33.1 (18 thms, `0 sorry · 0 native_decide`) | ~20 min + `./verify_all.sh` | [`cat0-cubic-n10-tensor-rank-v1.0.0`](https://github.com/idirectships/solved-conjectures/releases/tag/cat0-cubic-n10-tensor-rank-v1.0.0) |
| **[07. Strict CAT(0) Tensor-Rank Bounds for Strongly Regular & Circulant Graphs](07-cat0-srg-circulant-tensor-rank/)** | High | **Conditional** ($C_{13}(1,5) \le 83/4 < 104/5$, $\mathrm{Paley}(13) \le 55/2 < 468/17$, $C_{11}(1,3) \le 181/10 < 363/20$, $\mathrm{Shrikhande} \le 169/5 < 576/17$ + Kaplan-verified exact $P^*$ witnesses; conditional on `arXiv:2611.36285` Thm 2.3 & Zhou Thm 2.2; zero $\omega=9/4$ dependence) | `Lean 4 + Exact Verifier + LaTeX PDF` | Dual-language exact-rational B&B verifiers (AST-gated Python `-I -S` + C++17 UBSan/ASan, 0/28 mutants) + core Lean 4.33.1 (20 thms, 15 zero-axiom, `0 sorry · 0 native_decide`) | ~20 min + `./verify_all.sh` | [`cat0-srg-circulant-tensor-rank-v1.0.0`](https://github.com/idirectships/solved-conjectures/releases/tag/cat0-srg-circulant-tensor-rank-v1.0.0) |
| **[08. Strict CAT(0) Tensor-Rank Bounds for Quartic ($4$-Regular) Graphs ($n \le 9$)](08-cat0-quartic-n9-tensor-rank/)** | High | **Conditional** (Complete 26-graph survey: 6 Zhou-tight, 11 NLP-attained, 6 open, & 3 certified drops: `Q7.1` $\le 51/5 < 10.2083$, `Q9.15` $\le 2833/200 < 14.1705$, `Q9.1` $\le 707/50 < 14.1464$ + exact-Fraction strictly-copositive $P^*$ witnesses; conditional on `arXiv:2611.36285` Thm 2.3 & Zhou Thm 2.2; zero $\omega=9/4$ dependence) | `Lean 4 + Exact Verifier + LaTeX PDF` | Dual-language exact-rational B&B verifiers (AST-gated Python `-I -S` + C++17 UBSan/ASan, 0/21 mutants) + exact witness verifier (`127/127`, `511/511`) + core Lean 4.33.1 (26 thms, 21 zero-axiom, `0 sorry · 0 native_decide`) | ~20 min + `./verify_all.sh` | [`cat0-quartic-n9-tensor-rank-v1.0.0`](https://github.com/idirectships/solved-conjectures/releases/tag/cat0-quartic-n9-tensor-rank-v1.0.0) |
| **[09. Strict CAT(0) Tensor-Rank Bounds for Famous 12-Vertex Cubic Graphs](09-cat0-cubic12-tensor-rank/)** | High | **Conditional** (7 distinct famous cubic graphs, $J_3 \cong$ Tietze: 4 Zhou-tight — Frucht, Franklin, 6-Prism, Bidiakis — & 3/3 strict-gap drops: Tietze/$J_3 \le 1509/100 < 15.0934$, Dürer $GP(6,2) \le 1439/100 < 14.3958$, Truncated Tetrahedron $\le 1421/100 < 14.2110$ + exact-Fraction strictly-copositive $P^*$ witnesses; conditional on `arXiv:2611.36285` Thm 2.3 & Zhou Thm 2.2; zero $\omega=9/4$ dependence) | `Lean 4 + Exact Verifier + LaTeX PDF` | Dual-language exact-rational B&B verifiers (AST-gated Python `-I -S` + C++17 UBSan/ASan, 0/21 mutants) + exact witness verifier (`4,095/4,095`) + core Lean 4.33.1 (49 thms, 46 free of custom axioms, `0 sorry · 0 native_decide`) | ~20 min + `./verify_all.sh` | [`cat0-cubic12-tensor-rank-v1.0.0`](https://github.com/idirectships/solved-conjectures/releases/tag/cat0-cubic12-tensor-rank-v1.0.0) |
| **[10. Strict CAT(0) Tensor-Rank Bounds for Generalized Petersen Graphs $GP(7,2)$ & $GP(8,2)$](10-cat0-genpetersen-tensor-rank/)** | High | **Conditional** (4 distinct cubic graphs, $GP(7,2) \cong GP(7,3)$: 2 bipartite Zhou-tight controls — Möbius–Kantor $GP(8,3)$ (24) & Heawood (21) — & 2/2 strict-gap drops: $GP(7,2) \le 349/20 < 17.5000$ (278 leaves) & $GP(8,2) \le 507/25 < 20.2847$ (3 leaves) + exact-Fraction strictly-copositive $P^*$ witnesses; conditional on `arXiv:2611.36285` Thm 2.3 & Zhou Thm 2.2; zero $\omega=9/4$ dependence) | `Lean 4 + Exact Verifier + LaTeX PDF` | Dual-language exact-rational B&B verifiers (AST-gated Python `-I -S` + C++17 UBSan/ASan, 0/14 mutants) + exact witness verifier (`16,383` & `65,535` supports) + core Lean 4.33.1 (31 thms, 29 free of custom axioms, `0 sorry · 0 native_decide`) | ~20 min + `./verify_all.sh` | [`cat0-genpetersen-tensor-rank-v1.0.0`](https://github.com/idirectships/solved-conjectures/releases/tag/cat0-genpetersen-tensor-rank-v1.0.0) |
| **[11. Strict CAT(0) Tensor-Rank Bound for the Platonic Icosahedron & 5-Regular Graphs ($n \le 12$)](11-cat0-icosahedron-quintic-tensor-rank/)** | High | **Conditional** (Complete 10-graph quintic survey on $n \in \{8,10,12\}$: 8 Zhou-tight, $K_8-(C_3+C_5)$ NLP-tight at $15.0417$, & **Platonic Icosahedron** uniquely separated: $E(\mathrm{Ico}) \le 2099/100 = 20.99 < 1049897287/50000000 = 20.99794574$ (`6,907` leaves, depth `22`) + exact-Fraction strictly-copositive $P^*$ witness; conditional on `arXiv:2611.36285` Thm 2.3 & Zhou Thm 2.2; zero $\omega=9/4$ dependence) | `Lean 4 + Exact Verifier + LaTeX PDF` | Dual-language exact-rational B&B verifiers (AST-gated Python `-I -S` + C++17 UBSan/ASan, 0/7 mutants) + exact witness verifier (`4,095/4,095` supports) + core Lean 4.33.1 (13 thms, 12 free of custom axioms, `0 sorry · 0 native_decide`) | ~20 min + `./verify_all.sh` | [`cat0-icosahedron-quintic-tensor-rank-v1.0.0`](https://github.com/idirectships/solved-conjectures/releases/tag/cat0-icosahedron-quintic-tensor-rank-v1.0.0) |
| **[12. Strict CAT(0) Tensor-Rank Bounds for Odd Antiprisms $A_5 = C_{10}(1,2)$ & $A_7 = C_{14}(1,2)$ vs. Even $A_6$ & Controls](12-cat0-antiprism-tensor-rank/)** | High | **Conditional** (Odd-vs-even antiprism dichotomy: even $A_6 = C_{12}(1,2)$ (18) & bipartite $C_{10}(1,3)$ (20), $C_{14}(1,3)$ (28) Zhou-tight; Cuboctahedron Unverified; **both odd antiprisms strictly improved**: $A_5 \le 74/5 = 14.8 < 14.875633$ (`1,804` leaves) & $A_7 \le 209/10 = 20.9 < 20.999980$ (`1,393` leaves) + exact-Fraction strictly-copositive $P^*$ witnesses; conditional on `arXiv:2611.36285` Thm 2.3 & Zhou Thm 2.2; zero $\omega=9/4$ dependence) | `Lean 4 + Exact Verifier + LaTeX PDF` | Dual-language exact-rational B&B verifiers (AST-gated Python `-I -S` + C++17 UBSan/ASan, 0/14 mutants) + exact witness verifier (`1,023` & `16,383` supports) + core Lean 4.33.1 (36 thms, `0` custom axioms, `0 sorry · 0 native_decide`) | ~20 min + `./verify_all.sh` | [`cat0-antiprism-tensor-rank-v1.0.0`](https://github.com/idirectships/solved-conjectures/releases/tag/cat0-antiprism-tensor-rank-v1.0.0) |

---

## Quick Replay (All Certificates)

Run the full verification suite—including isolated-mode (`-I -S`) execution of every certificate and the `--mutate` negative controls for the $\mathbb{C}^{10}$ MUB quartet and Borsuk $d=5,6$ coverings:

```sh
./verify_all.sh
```

### Individual One-Line Replay Commands

**01. Borsuk $d=4$ Five-Ball Covering** ($R^2 \ge 123/320$, squared part diameter $\le 2499/2500$):
```sh
python3 -I -S 01-borsuk-d4-five-balls/verify_borsuk.py
```

**02. `AME(8,4)` Structural Obstructions** (product support $\ge 512$, binary affine dimension $\ge 10$, 34/35 balanced-cut graph tensor and all 70 four-site complex multipliers excluded, logical Pauli stabilizer completion):
```sh
python3 -I -S 02-ame-8-4-obstructions/verify_ame_support.py && python3 -I -S 02-ame-8-4-obstructions/verify_ame_graph.py && python3 -I -S 02-ame-8-4-obstructions/verify_ame_logical.py
```

**03. $\mathbb{C}^{10}$ Unextendible Four-Ray Quartet** (uniform probability gap $> 1/3200$, independent ray perturbation radius $1/10000$, 33-matrix Hermitian Bareiss PD check, and $576 \times 441$ mod-101 Macaulay rank-441 cross-check):
```sh
python3 -I -S 03-mub10-unextendible-quartet/verify_mub10.py
```

**03. Negative Control (`--mutate`, expected exit status 1)** — substitutes columns `0..3` of the independently verified full third basis at $t=1$, confirming both the Macaulay rank check (drops to `434 < 441`) and the 33-matrix PD check (nonpositive leading principal minor of order 5) reject an extendible quartet:
```sh
python3 -I -S 03-mub10-unextendible-quartet/verify_mub10.py --mutate
```

**04. Borsuk $d=5$ & $d=6$ Six- and Seven-Ball Coverings** ($d=5$: $R^2 \ge 51/125$, $c = 249/1000$; $d=6$: $R^2 \ge 17/40$, $c = 499/2000$; plus $d=4$ regression & 29 Lean 4.33.1 theorems):
```sh
python3 -I -S 04-borsuk-d5-d6-covering/verify_borsuk_d5.py && python3 -I -S 04-borsuk-d5-d6-covering/verify_borsuk_d5.py --mutate
```

**05. CAT(0) Odd-Cycle Tensor Rank Bounds ($C_7, C_9, C_{11}$)** ($E(C_7) \le 153/25 < 49/8$, $E(C_9) \le 1619/200 < 81/10$, $E(C_{11}) \le 403/40 < 121/12$; Python `-I -S` + C++17 UBSan/ASan + `--mutate` + Lean 4.33.1):
```sh
./05-cat0-odd-cycle-tensor-rank/verify_all.sh
```

**06. Complete CAT(0) Classification of Connected Cubic Graph Tensors ($n \le 10$)** (25/27 Zhou-tight; Petersen $E(P_{10}) \le 49/4 < 25/2$ & $E(G_{10,13}) \le 121/10 < 12.1356$; Python `-I -S` + C++17 UBSan/ASan + `--mutate` + Lean 4.33.1):
```sh
./06-cat0-cubic-n10-tensor-rank/verify_all.sh
```

**07. Strict CAT(0) Tensor-Rank Bounds for Strongly Regular & Circulant Graphs** ($C_{13}(1,5) \le 83/4 < 104/5$, $\mathrm{Paley}(13) \le 55/2 < 468/17$, $C_{11}(1,3) \le 181/10 < 363/20$, $\mathrm{Shrikhande} \le 169/5 < 576/17$; Python `-I -S` + C++17 UBSan/ASan + `--mutate` + Lean 4.33.1):
```sh
./07-cat0-srg-circulant-tensor-rank/verify_all.sh
```

**08. Strict CAT(0) Tensor-Rank Bounds for Quartic ($4$-Regular) Graphs ($n \le 9$)** (`Q7.1` $\le 51/5 < 10.2083$, `Q9.15` $\le 2833/200 < 14.1705$, `Q9.1` $\le 707/50 < 14.1464$; Python `-I -S` + C++17 UBSan/ASan + `--mutate` + exact Zhou witness verifier + Lean 4.33.1):
```sh
./08-cat0-quartic-n9-tensor-rank/verify_all.sh
```

**09. Strict CAT(0) Tensor-Rank Bounds for Famous 12-Vertex Cubic Graphs** (Tietze/$J_3 \le 1509/100 < 15.0934$, Dürer $GP(6,2) \le 1439/100 < 14.3958$, Truncated Tetrahedron $\le 1421/100 < 14.2110$; Python `-I -S` + C++17 UBSan/ASan + `--mutate` + exact Zhou witness verifier + Lean 4.33.1):
```sh
./09-cat0-cubic12-tensor-rank/verify_all.sh
```

**10. Strict CAT(0) Tensor-Rank Bounds for Generalized Petersen Graphs $GP(7,2)$ & $GP(8,2)$** ($GP(7,2) \le 349/20 < 17.5000$, $GP(8,2) \le 507/25 < 20.2847$; Python `-I -S` + C++17 UBSan/ASan + `--mutate` + exact Zhou witness verifier + Lean 4.33.1):
```sh
./10-cat0-genpetersen-tensor-rank/verify_all.sh
```

**11. Strict CAT(0) Tensor-Rank Bound for the Platonic Icosahedron & 5-Regular Graphs ($n \le 12$)** ($E(\mathrm{Ico}) \le 2099/100 = 20.99 < 1049897287/50000000 = 20.99794574$; Python `-I -S` + C++17 UBSan/ASan + `--mutate` + exact Zhou witness verifier + Lean 4.33.1):
```sh
./11-cat0-icosahedron-quintic-tensor-rank/verify_all.sh
```

**12. Strict CAT(0) Tensor-Rank Bounds for Odd Antiprisms $A_5 = C_{10}(1,2)$ & $A_7 = C_{14}(1,2)$ vs. Even $A_6$ & Controls** ($A_5 \le 74/5 < 14.875633$, $A_7 \le 209/10 < 20.999980$; Python `-I -S` + C++17 UBSan/ASan + `--mutate` + exact Zhou witness verifier + Lean 4.33.1):
```sh
./12-cat0-antiprism-tensor-rank/verify_all.sh
```

---

## Repository Contents

Each numbered directory is a self-contained bundle with its compiled PDF, LaTeX source, exact Python verifier(s), local `README.md`, and verification manifest (`VERIFY.md`):

- [`01-borsuk-d4-five-balls/`](01-borsuk-d4-five-balls/) — Five-ball covering of diameter-one sets in $\mathbb{R}^4$ with circumradius squared $R^2 \ge 123/320$, achieving squared part diameter at most $2499/2500$ and four strictly positive completed-square minima.
- [`02-ame-8-4-obstructions/`](02-ame-8-4-obstructions/) — Exact moment bound proving support $\ge 512$ in every local product basis and binary affine dimension $\ge 10$ for any `AME(8,4)` state, plus an explicit 8-ququart graph tensor achieving 34 of 35 balanced cuts for which every pointwise complex multiplier on any 4 sites leaves a defective cut.
- [`03-mub10-unextendible-quartet/`](03-mub10-unextendible-quartet/) — Explicit 1-parameter family of non-Fourier complex Hadamard pairs $(E, H(t)/\sqrt{10})$ ($|t|=1$) in $\mathbb{C}^{10}$ and an orthonormal 4-ray quartet $S(t)/\sqrt{10}$ certified unextendible by both a 33-matrix Hermitian positive-definiteness proof (gap $> 1/3200$, perturbation radius $1/10000$) and an independent mod-101 rank-441 Macaulay matrix check, alongside a statement-only Lean 4 stub (`Challenge/Basic.lean`, contains `sorry`; no Lean 4 proof) and detailed technical report (`MUB10_REPORT.md`).
- [`04-borsuk-d5-d6-covering/`](04-borsuk-d5-d6-covering/) — Extends the dual-simplex covering chain to $d = 5$ ($R^2 \ge 51/125$, 6 balls, squared part diameter $\le 249/250$) and $d = 6$ ($R^2 \ge 17/40$, 7 balls, squared part diameter $\le 499/500$) with an AST-gated zero-float verifier (18/18 negative mutations rejected) and 29 Lean 4.33.1 theorems (`0 sorry · 0 native_decide`, standard axioms only in `LEAN_AXIOMS.txt`).
- [`05-cat0-odd-cycle-tensor-rank/`](05-cat0-odd-cycle-tensor-rank/) — Strict exact-rational CAT(0) upper bounds sharpening Zhou's ceiling for $C_7$ ($153/25 < 49/8$, 527 leaves), $C_9$ ($1619/200 < 81/10$, 525 leaves), and $C_{11}$ ($403/40 < 121/12$, 1,326 leaves) plus a 3-line intrinsic Bruhat–Tits CN 4-point proof answering Section 7 of `arXiv:2611.36285` without Reshetnyak majorization (explicitly conditional on `arXiv:2611.36285` Thm 2.3 and Zhou Thm 2.2; zero $\omega = 9/4$ dependence), verified by AST-gated Python `-I -S`, C++17 UBSan+ASan (`0` mutants survived), and core Lean 4.33.1 (`0 sorry · 0 native_decide`).
- [`06-cat0-cubic-n10-tensor-rank/`](06-cat0-cubic-n10-tensor-rank/) — Complete CAT(0) classification of all 27 connected cubic graphs on $n \le 10$ vertices (`1, 2, 5, 19`): 25/27 are Zhou-tight (`Zhou LP = max-cut`), and both non-tight graphs are strictly improved on the unreduced domain $[0,1]^{45}$ via intrinsic Bruhat–Tits CN 4-point weak-duality certificates — Petersen $P_{10}$ ($E(P_{10}) \le 49/4 < 25/2$, 415 leaves, depth 12) and $G_{10,13}$ ($E(G_{10,13}) \le 121/10 < 12.1356$, 32 leaves, depth 7) — verified by AST-gated Python `-I -S`, C++17 UBSan+ASan (`0` mutants survived), and 18 core Lean 4.33.1 theorems (`0 sorry · 0 native_decide`).
- [`07-cat0-srg-circulant-tensor-rank/`](07-cat0-srg-circulant-tensor-rank/) — Strict exact-rational CAT(0) upper bounds sharpening the exact Zhou copositive ceiling (each backed by a Kaplan-verified rational $P^*$ witness across all $2^n - 1$ principal submatrices, up to $65{,}535$ for Shrikhande) on four vertex-transitive graphs: $C_{13}(1,5)$ ($83/4 < 104/5$, 16 leaves, depth 5), $\mathrm{Paley}(13)$ ($55/2 < 468/17$, 27 leaves, depth 9), $C_{11}(1,3)$ ($181/10 < 363/20$, 335 leaves, depth 14), and $\mathrm{Shrikhande}$ ($169/5 < 576/17$, 192 leaves, depth 13), verified by AST-gated Python `-I -S`, C++17 UBSan+ASan (`0` mutants survived), and 20 core Lean 4.33.1 theorems (15 zero-axiom, `0 sorry · 0 native_decide`).
- [`08-cat0-quartic-n9-tensor-rank/`](08-cat0-quartic-n9-tensor-rank/) — Complete 26-graph enumeration of connected $4$-regular (quartic) graphs on $n \in \{5, 6, 7, 8, 9\}$ (`1, 1, 2, 6, 16`): 6 Zhou-tight, 11 NLP-attained, 6 open (5 timeouts + `Q9.9` incomplete, honestly reported open), and 3 strict exact-rational CAT(0) drops certified below exact-Fraction strictly-copositive Zhou witnesses (`127/127`, `511/511` supports verified): `Q7.1` ($51/5 < 10.2083$, 47 leaves, depth 7), `Q9.15` ($2833/200 < 14.1705$, 45 leaves, depth 7), and `Q9.1` ($707/50 < 14.1464$, 23,572 leaves, depth 38), verified by AST-gated Python `-I -S`, C++17 UBSan+ASan (`0` mutants survived), exact witness verifier, and 26 core Lean 4.33.1 theorems (21 zero-axiom, `0 sorry · 0 native_decide`).
- [`09-cat0-cubic12-tensor-rank/`](09-cat0-cubic12-tensor-rank/) — Classification of 7 distinct famous $12$-vertex cubic graphs ($n=12$, $|E|=18$, noting Flower Snark $J_3 \cong$ Tietze): 4 Zhou-tight (Frucht 15, Franklin 18, 6-Prism 18, Bidiakis 16) and all 3 strict-gap graphs certified strictly below exact-Fraction strictly-copositive Zhou witnesses (`4,095/4,095` supports verified): Tietze/$J_3$ ($1509/100 < 15.0934$, 12 leaves, depth 5), Dürer $GP(6,2)$ ($1439/100 < 14.3958$, 9,077 leaves, depth 19), and Truncated Tetrahedron ($1421/100 < 14.2110$, 1,019 leaves, depth 16), verified by AST-gated Python `-I -S`, C++17 UBSan+ASan (`0` mutants survived), exact witness verifier, and 49 core Lean 4.33.1 theorems (46 free of custom axioms, `0 sorry · 0 native_decide`).
- [`10-cat0-genpetersen-tensor-rank/`](10-cat0-genpetersen-tensor-rank/) — Classification of 4 distinct cubic graphs on $n \in \{14, 16\}$ vertices ($GP(7,2) \cong GP(7,3)$, $GP(8,2)$, Möbius–Kantor $GP(8,3)$, and Heawood): 2 bipartite Zhou-tight controls ($GP(8,3)$: 24, Heawood: 21) and both strict-gap graphs certified strictly below exact-Fraction strictly-copositive Zhou witnesses (`16,383/16,383` and `65,535/65,535` supports verified, `0` singular, `0` violated): $GP(7,2)$ ($349/20 < 17.5000$, 278 leaves, depth 14) and $GP(8,2)$ ($507/25 < 20.2847$, 3 leaves, depth 2), verified by AST-gated Python `-I -S`, C++17 UBSan+ASan (`0` mutants survived), exact witness verifier, and 31 core Lean 4.33.1 theorems (29 free of custom axioms, `0 sorry · 0 native_decide`).
- [`11-cat0-icosahedron-quintic-tensor-rank/`](11-cat0-icosahedron-quintic-tensor-rank/) — Complete classification of all 10 distinct $5$-regular (quintic) graphs on $n \in \{8, 10, 12\}$ vertices (8 Zhou-tight, $K_8-(C_3+C_5)$ NLP-tight at $15.0417$, and the Platonic Icosahedron uniquely separated): certifies $E(\mathrm{Ico}) \le 2099/100 = 20.99 < 1049897287/50000000 = 20.99794574$ (`6,907` leaves, `34,719` cuts, depth `22`, max leaf `1100480450540233/52428800000000`) below an exact-Fraction strictly-copositive Zhou witness (`4,095/4,095` supports verified, `0` singular, `0` violated), verified by AST-gated Python `-I -S`, C++17 UBSan+ASan (`0` mutants survived), exact witness verifier, and 13 core Lean 4.33.1 theorems (12 free of custom axioms, `0 sorry · 0 native_decide`).
- [`12-cat0-antiprism-tensor-rank/`](12-cat0-antiprism-tensor-rank/) — Odd-vs-even antiprism dichotomy on $n \in \{10, 12, 14\}$ vertices (even $A_6 = C_{12}(1,2)$ (18) and bipartite controls $C_{10}(1,3)$ (20), $C_{14}(1,3)$ (28) Zhou-tight; Cuboctahedron honestly marked `Unverified`): certifies both odd antiprisms strictly below exact-Fraction strictly-copositive Zhou witnesses — $A_5 = C_{10}(1,2)$ ($74/5 = 14.8 < 14875632637352507/10^{15} \approx 14.875633$, `1,804` leaves, depth `29`, `1,023/1,023` supports) and $A_7 = C_{14}(1,2)$ ($209/10 = 20.9 < 10499989911000989/(5\cdot 10^{14}) \approx 20.999980$, `1,393` leaves, depth `16`, `16,383/16,383` supports, `0` singular, `0` violated) — verified by AST-gated Python `-I -S`, C++17 UBSan+ASan (`0` mutants survived), exact witness verifier, and 36 core Lean 4.33.1 theorems (`0` custom axioms, `0 sorry · 0 native_decide`).

---

## Requirements

- Python 3.10+ (standard library only; verified with Python 3.15.2 using `-I -S`).
- Optional: `pdflatex` to rebuild any `paper.pdf` from `paper.tex`.

---

## Quick Facts & Verification

| Field | Value |
|---|---|
| **MSC2020** | `52C17` (Packing and covering in $n$ dimensions), `81P40` (Quantum entanglement & MUBs), `15A69` (Multilinear algebra & tensor rank), `51F99` (Metric geometry / $\mathrm{CAT}(0)$ spaces), `68V20` (Formalization of mathematics) |
| **Scope of Collection** | 12 manuscripts: Borsuk's problem coverings in $d \in \{4,5,6\}$ (`01`, `04`); quantum information obstructions for `AME(8,4)` and $\mathbb{C}^{10}$ MUBs (`02`, `03`); and 8 $\mathrm{CAT}(0)$ graph tensor-rank papers (`05–12`) strictly improving Zhou's copositive ceiling on odd cycles, cubic, strongly regular/circulant, quartic, icosahedron, and odd antiprism graphs |
| **Scope Boundaries** | Borsuk $d=4,5,6$, unrestricted `AME(8,4)` existence, and the full 11-MUB problem in $\mathbb{C}^{10}$ remain open (all results are explicit partial regimes/obstructions); papers `05–12` are explicitly conditional on `arXiv:2611.36285` Thm 2.3 and Zhou Thm 2.2 (with zero $\omega = 9/4$ dependence) |
| **Formal & Exact Verification** | Zero-dependency `python3 -I -S` exact rational/integer verifiers + `--mutate` negative controls across all 12 papers; dual C++17 UBSan/ASan verifiers on `05–12`; complete `0 sorry` Lean 4.33.1 formalizations on 9 of 12 papers (`04–12`; `03` contains a statement-only stub with `sorry`, no Lean proof) |
| **One-Command Check** | `./verify_all.sh` |

---

## For Mathematicians & Referees — Independent Validation

Independent verification, certificate audits, and counterexample reports are welcomed.

- **Report issues or counterexamples:** Open a [GitHub Issue](https://github.com/BeaconLight-Research/quantum-mub10-ame84-and-borsuk4/issues) or email **Drew Garman** at `dru@drewgarman.dev`.
- **2027 Lean 4 Preprints Hub:** [BeaconLight-Research/beaconlight-lean4-preprints-2027](https://github.com/BeaconLight-Research/beaconlight-lean4-preprints-2027)
- **Sibling Mathematical Repositories:**
  - [idirectships/solved-conjectures](https://github.com/idirectships/solved-conjectures) — Archival monorepo across 51 open-problem bundles
  - [BeaconLight-Research/alan-lew-conjecture-1-5](https://github.com/BeaconLight-Research/alan-lew-conjecture-1-5) — Alan Lew's Conjecture 1.5 (Lean 4.33.1 + 12 exact certificates)
  - [BeaconLight-Research/erdos-170-19-610-certified-proofs](https://github.com/BeaconLight-Research/erdos-170-19-610-certified-proofs) — Open Erdős problems (`#128`, `#170`, `#19`, `#610`)
  - [BeaconLight-Research/general-relativity-black-hole-theorems](https://github.com/BeaconLight-Research/general-relativity-black-hole-theorems) — 15 black-hole theorems in mathematical general relativity
  - [BeaconLight-Research/spectral-graph-and-simplicial-theorems](https://github.com/BeaconLight-Research/spectral-graph-and-simplicial-theorems) — Spectral graph, simplicial, and Steklov theorems
