theorem t3 (key : ∀ c : Nat → Bool, c largest = true → HasMono target 2 c) :
    Forces target 2 := by
  intro c
  cases hc : c largest
  · exact HasMono.of_not (key _ (by simp [hc]))
  · exact key c hc
