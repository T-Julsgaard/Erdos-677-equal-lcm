theorem t1 (h : checkTree = true) :
    ∃ p, node 200 0 (root ||| root >>> largest) root startList = some p := by
  cases hn : node 200 0 (root ||| root >>> largest) root startList with
  | none =>
    have hf : checkTree = false := by
      unfold checkTree
      rw [hn]
    rw [hf] at h
    exact absurd h Bool.false_ne_true
  | some p => exact ⟨p, hn⟩
