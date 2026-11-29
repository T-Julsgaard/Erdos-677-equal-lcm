namespace Erdos45

def target : Nat := 332640

/-- A proper divisor at least `minimum`. The two formulations use 1 and 2. -/
def Divisor (n minimum d : Nat) : Prop :=
  minimum ≤ d ∧ d < n ∧ d ∣ n

/-- A list with no repetitions represents the distinct divisors in a sum. -/
def HasMono (n minimum : Nat) (colour : Nat → Bool) : Prop :=
  ∃ c : Bool, ∃ ds : List Nat, ds.Nodup ∧
    (∀ d ∈ ds, Divisor n minimum d ∧ colour d = c) ∧ ds.sum = n

def Forces (n minimum : Nat) : Prop :=
  ∀ colour : Nat → Bool, HasMono n minimum colour

theorem HasMono.weaken {n a b : Nat} {colour : Nat → Bool}
    (h : HasMono n b colour) (hab : a ≤ b) : HasMono n a colour := by
  obtain ⟨c, ds, hd, hmem, hsum⟩ := h
  exact ⟨c, ds, hd, fun d hm =>
    let ⟨⟨hl, hu, hv⟩, hc⟩ := hmem d hm
    ⟨⟨Nat.le_trans hab hl, hu, hv⟩, hc⟩, hsum⟩

/-- Exchanging the two colour names preserves monochromatic sums. -/
theorem HasMono.of_not {n m : Nat} {colour : Nat → Bool}
    (h : HasMono n m (fun d => !colour d)) : HasMono n m colour := by
  obtain ⟨c, ds, hd, hmem, hsum⟩ := h
  refine ⟨!c, ds, hd, fun d hm => ⟨(hmem d hm).1, ?_⟩, hsum⟩
  rw [← (hmem d hm).2, Bool.not_not]

theorem Forces.weaken {n a b : Nat} (h : Forces n b) (hab : a ≤ b) : Forces n a :=
  fun colour => (h colour).weaken hab

end Erdos45
