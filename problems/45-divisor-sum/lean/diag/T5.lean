theorem t5 (h : checkTree = true) : checkTree = true := by
  unfold checkTree at h
  exact h
