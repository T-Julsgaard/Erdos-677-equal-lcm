import Erdos45.LowerCheck
import Erdos45.UpperCheck

/-! Erdős's two-colour divisor-sum minimum.

Colour the proper divisors of a positive integer `n` red or blue. Erdős asked for
the smallest `n` such that every colouring has distinct divisors of one colour
summing to `n`. A proper divisor is positive and less than `n`, so 1 is included
for `n > 1`. That minimum is 332640, and it stays the same when divisor 1 is
omitted. -/

namespace Erdos45

/-- 332640 is the least positive integer whose proper divisors force a
monochromatic sum under every red-blue colouring. -/
theorem erdos45_minimum :
    Forces 332640 1 ∧ ∀ n, 0 < n → n < 332640 → ¬ Forces n 1 :=
  ⟨forces_target_two.weaken (by decide), fun _ hn hlt => not_forces_of_lt hn hlt⟩

/-- The same minimum holds when only divisors greater than 1 are coloured. -/
theorem erdos45_minimum_without_one :
    Forces 332640 2 ∧ ∀ n, 0 < n → n < 332640 → ¬ Forces n 2 :=
  ⟨forces_target_two, fun _ hn hlt h => not_forces_of_lt hn hlt (h.weaken (by decide))⟩

end Erdos45
