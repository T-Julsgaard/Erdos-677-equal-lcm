import Erdos45

-- Run with `lake env lean CheckAxioms.lean` after `lake build`. The expected axioms are
-- propext, Classical.choice, Quot.sound and the native_decide axiom Lean.ofReduceBool,
-- possibly with Lean.trustCompiler. `sorryAx` must not appear.
#print axioms Erdos45.erdos45_minimum
#print axioms Erdos45.erdos45_minimum_without_one
