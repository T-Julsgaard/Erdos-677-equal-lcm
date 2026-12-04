# Timed verifier output

These logs record runs of the longest length-five steps on 4 December 2026. Each log gives the command, run from `src/verification`, the full output, the exit status and the wall time.

The runs used PARI/GP 2.19.1 (the 64-bit WebAssembly build under Node.js 26, one thread), Python 3.14 with python-flint 0.9.0, on an Intel Core i7-14700K with 32 GB of memory under Windows 11. All twelve runs went in parallel, and each lattice script used four workers.

| Step | Log | Wall time | Exit status |
| --- | --- | --- | --- |
| Class number one for the nonic field `F`, without GRH, and the class-group facts for `L = F(sqrt(-5))` | [nonic-class-group.log](nonic-class-group.log) | 900 s | 0 |
| Ranks, collision classes and the 88 dyadic exclusions at ratio 3 | [ratio-three.log](ratio-three.log) | 43 s | 0 |
| Lattice at ratio 2: integrals and reduction, then exact check | [python](lattice-two-python.log), [gp](lattice-two-gp.log) | 33 s + 0.4 s | 0, 0 |
| Lattice at ratio 3/2 | [python](lattice-three_halves-python.log), [gp](lattice-three_halves-gp.log) | 45 s + 0.7 s | 0, 0 |
| Lattice at ratio 4 | [python](lattice-four-python.log), [gp](lattice-four-gp.log) | 38 s + 0.8 s | 0, 0 |
| Lattice at ratio 6 | [python](lattice-six-python.log), [gp](lattice-six-gp.log) | 47 s + 1.2 s | 0, 0 |
| Lattice at ratio 12 | [python](lattice-twelve-python.log), [gp](lattice-twelve-gp.log) | 49 s + 1.3 s | 0, 0 |

Almost all of the 900 seconds of the class-group run go to `bnfcertify`. A separate run that timed each stage of the certification gave:

```
small_F9 = x^9-3*x^8-6*x^6-14*x^5+168*x^4+312*x^3+774*x^2+1285*x+603;
nf = nfinit(subst(small_F9, x, y));   \\ 85 ms; disc = -2^10 3^4 5^6 181^3, signature [3, 3]
F = bnfinit(nf, 1);                    \\ 43 ms; trivial class group
bnfcertify(F)                          \\ returns 1 after 839.5 s
```

For each lattice ratio, the GP log certifies the lattice length and the resulting bound on `X`, and the Python log states the range of the exact search, which covers that bound.
