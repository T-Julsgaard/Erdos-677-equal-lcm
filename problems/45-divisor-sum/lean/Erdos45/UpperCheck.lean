import Erdos45.Upper

namespace Erdos45
namespace Upper

/-- Replays the 203,516 decisions and 203,517 contradiction leaves of the certificate. -/
theorem checkTree_eq_true : checkTree = true := by native_decide

end Upper

/-- Every colouring of the proper divisors of 332640 greater than 1 has a
monochromatic sum. -/
theorem forces_target_two : Forces target 2 :=
  Upper.forces_of_checkTree Upper.checkTree_eq_true

end Erdos45
