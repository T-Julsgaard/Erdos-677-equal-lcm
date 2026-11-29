import Erdos45.Lower

namespace Erdos45
namespace Lower

/-- Evaluates the check for all 332,639 integers below the target. -/
theorem checkAll_eq_true : checkAll = true := by native_decide

end Lower

/-- Every positive integer below 332640 has a colouring with no monochromatic sum. -/
theorem not_forces_of_lt {n : Nat} (hn : 0 < n) (hlt : n < target) : ¬ Forces n 1 := by
  intro h
  obtain ⟨c, hc⟩ := Lower.checkAll_sound Lower.checkAll_eq_true hn hlt
  exact hc (h c)

end Erdos45
