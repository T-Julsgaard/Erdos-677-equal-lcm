import Erdos45

-- Run with `lake env lean CheckAxioms.lean` after `lake build`. The expected axioms are
-- propext, Classical.choice, Quot.sound and one axiom per native_decide use (named
-- `..._native.native_decide.ax_1_1` on Lean 4.29.1). `sorryAx` must not appear.
#print axioms Erdos45.erdos45_minimum
#print axioms Erdos45.erdos45_minimum_without_one
