import Erdos45.Basic

/-! Subset sums of lists of natural numbers, and the bitsets used to search them. -/

namespace Erdos45

/-! ### List functions for evaluated code

The checkers use these plain recursive versions rather than the library's
tail-recursive implementations, so that evaluation depends only on code compiled
here and on the runtime's natural-number primitives. Each agrees with its
library counterpart. -/

def filterL (p : Nat → Bool) : List Nat → List Nat
  | [] => []
  | x :: xs => if p x then x :: filterL p xs else filterL p xs

theorem filterL_eq (p : Nat → Bool) (l : List Nat) : filterL p l = l.filter p := by
  induction l with
  | nil => rfl
  | cons x xs ih => by_cases h : p x <;> simp [filterL, List.filter, h, ih]

def memB (a : Nat) : List Nat → Bool
  | [] => false
  | x :: xs => a == x || memB a xs

theorem memB_iff {a : Nat} {l : List Nat} : memB a l = true ↔ a ∈ l := by
  induction l with
  | nil => simp [memB]
  | cons x xs ih => simp [memB, ih]

/-- `revL l acc` is `l.reverse ++ acc`. -/
def revL : List Nat → List Nat → List Nat
  | [], acc => acc
  | x :: xs, acc => revL xs (x :: acc)

theorem revL_eq (l acc : List Nat) : revL l acc = l.reverse ++ acc := by
  induction l generalizing acc with
  | nil => rfl
  | cons x xs ih => simp [revL, ih]

theorem sum_le_of_sublist {xs ds : List Nat} (h : xs.Sublist ds) :
    xs.sum ≤ ds.sum := by
  induction h with
  | slnil => exact Nat.le_refl _
  | cons d _ ih => rw [List.sum_cons]; omega
  | cons₂ d _ ih => rw [List.sum_cons, List.sum_cons]; omega

/-- Reorder a list of distinct choices to match the order of a list containing them. -/
theorem reorder {xs ds : List Nat} (hd : xs.Nodup) (hs : xs ⊆ ds) :
    ∃ ys : List Nat, ys.Sublist ds ∧ ys.Perm xs := by
  induction xs generalizing ds with
  | nil => exact ⟨[], List.nil_sublist _, .refl _⟩
  | cons a xs ih =>
    obtain ⟨hnot, htail⟩ := List.nodup_cons.mp hd
    have ha : a ∈ ds := hs List.mem_cons_self
    have hsub : xs ⊆ ds.erase a := by
      intro d hm
      have hne : d ≠ a := fun h => hnot (h ▸ hm)
      exact (List.mem_erase_of_ne hne).mpr (hs (List.mem_cons_of_mem a hm))
    obtain ⟨ys, hy, hp⟩ := ih htail hsub
    obtain ⟨zs, hperm, hlist⟩ :=
      List.exists_perm_sublist (hy.cons₂ a) (List.perm_cons_erase ha).symm
    exact ⟨zs, hlist, hperm.trans (hp.cons a)⟩

/-- Distinct members of a list total at most the sum of that list. -/
theorem sum_le_of_subset {xs ds : List Nat} (hd : xs.Nodup) (hs : xs ⊆ ds) :
    xs.sum ≤ ds.sum := by
  obtain ⟨ys, hy, hp⟩ := reorder hd hs
  rw [← hp.sum_nat]
  exact sum_le_of_sublist hy

theorem nodup_reverse {l : List Nat} (h : l.Nodup) : l.reverse.Nodup :=
  (List.reverse_perm l).nodup_iff.mpr h

/-- Bit `j` of `subsetMask ds` is set when some sublist of `ds` sums to `j`. -/
def subsetMask : List Nat → Nat
  | [] => 1
  | d :: ds => subsetMask ds ||| (subsetMask ds <<< d)

theorem mask_of_sublist {xs ds : List Nat} (h : xs.Sublist ds) :
    (subsetMask ds).testBit xs.sum = true := by
  induction h with
  | slnil => decide
  | cons d _ ih => simp [subsetMask, Nat.testBit_or, ih]
  | cons₂ d _ ih =>
    simp [subsetMask, List.sum_cons, Nat.testBit_or, Nat.testBit_shiftLeft, ih]

theorem mask_of_subset {xs ds : List Nat} (hd : xs.Nodup) (hs : xs ⊆ ds) :
    (subsetMask ds).testBit xs.sum = true := by
  obtain ⟨ys, hy, hp⟩ := reorder hd hs
  rw [← hp.sum_nat]
  exact mask_of_sublist hy

/-- A bit test that reads only the low `j + 1` bits of `m`. -/
def bitAt (m j : Nat) : Bool := m &&& (1 <<< j) != 0

theorem bitAt_eq (m j : Nat) : bitAt m j = m.testBit j := by
  unfold bitAt
  rw [Nat.one_shiftLeft]
  cases h : m.testBit j
  · have h0 : m &&& 2 ^ j = 0 := Nat.eq_of_testBit_eq fun i => by
      rw [Nat.testBit_and, Nat.testBit_two_pow, Nat.zero_testBit]
      by_cases hij : j = i
      · subst hij; simp [h]
      · simp [hij]
    simp [h0]
  · have hj : (m &&& 2 ^ j).testBit j = true := by
      rw [Nat.testBit_and, Nat.testBit_two_pow]; simp [h]
    have hne : m &&& 2 ^ j ≠ 0 := fun h0 => by
      rw [h0, Nat.zero_testBit] at hj; exact Bool.false_ne_true hj
    simp [hne]

end Erdos45
