import Erdos45.Sums
import Erdos45.Certificate

/-! Every colouring of the proper divisors of 332640 greater than 1 has a
monochromatic sum.

This replays the decision tree of `verify_minimum.py`. A bitset records, for each
colour, the values `j` such that some divisors of that colour total `target - j`.
If an uncoloured divisor `d` has bit `d` set in one colour, then giving `d` that
colour would complete a sum, so `d` is forced into the other colour. When both
bits are set, the branch is closed. Otherwise the certificate names a divisor to
colour both ways. The soundness proof shows that a run of the checker that
returns at all rules out every avoiding colouring. -/

namespace Erdos45
namespace Upper

/-- The proper divisors of the target greater than 1, from largest to smallest. -/
def divisorList : List Nat :=
  [166320, 110880, 83160, 66528, 55440, 47520, 41580, 36960, 33264, 30240, 27720, 23760,
   22176, 20790, 18480, 16632, 15840, 15120, 13860, 12320, 11880, 11088, 10395, 10080,
   9504, 9240, 8316, 7920, 7560, 7392, 6930, 6160, 6048, 5940, 5544, 5280, 5040, 4752,
   4620, 4320, 4158, 3960, 3780, 3696, 3465, 3360, 3168, 3080, 3024, 2970, 2772, 2640,
   2520, 2464, 2376, 2310, 2160, 2079, 2016, 1980, 1890, 1848, 1760, 1680, 1584, 1540,
   1512, 1485, 1440, 1386, 1320, 1260, 1232, 1188, 1155, 1120, 1080, 1056, 1008, 990,
   945, 924, 880, 864, 840, 792, 770, 756, 720, 693, 672, 660, 630, 616, 594, 560, 540,
   528, 504, 495, 480, 462, 440, 432, 420, 396, 385, 378, 360, 352, 336, 330, 315, 308,
   297, 288, 280, 270, 264, 252, 240, 231, 224, 220, 216, 210, 198, 189, 180, 176, 168,
   165, 160, 154, 144, 140, 135, 132, 126, 120, 112, 110, 108, 105, 99, 96, 90, 88, 84,
   80, 77, 72, 70, 66, 63, 60, 56, 55, 54, 48, 45, 44, 42, 40, 36, 35, 33, 32, 30, 28,
   27, 24, 22, 21, 20, 18, 16, 15, 14, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2]

/-- The largest proper divisor, coloured red by exchanging colour names if needed. -/
def largest : Nat := 166320

/-- The divisors left uncoloured at the root. -/
def startList : List Nat := divisorList.tail

def divisorArray : Array Nat := divisorList.toArray

/-! ### The checker -/

def certBytes : ByteArray := certHex.toUTF8

private def hexDigit (c : UInt8) : Nat :=
  if c.toNat ≤ 57 then c.toNat - 48 else c.toNat - 87

/-- Byte `i` of the certificate. Out of range reads give 255, which never names a move. -/
def certByte (i : Nat) : Nat :=
  if 2 * i + 1 < certBytes.size then
    16 * hexDigit (certBytes.get! (2 * i)) + hexDigit (certBytes.get! (2 * i + 1))
  else 255

inductive Pass where
  | contra
  | state (red blue : Nat) (uncoloured : List Nat) (changed : Bool)

/-- One sweep of forced moves, in the order of `verify_minimum.py`. -/
def pass (red blue : Nat) : List Nat → List Nat → Bool → Pass
  | [], kept, changed => .state red blue (revL kept []) changed
  | x :: rest, kept, changed =>
    if bitAt red x then
      if bitAt blue x then .contra
      else pass red (blue ||| blue >>> x) rest kept true
    else if bitAt blue x then pass (red ||| red >>> x) blue rest kept true
    else pass red blue rest (x :: kept) changed

/-- Repeat sweeps until nothing changes. -/
def propagate : Nat → Nat → Nat → List Nat → Pass
  | 0, red, blue, u => .state red blue u false
  | fuel + 1, red, blue, u =>
    match pass red blue u [] false with
    | .contra => .contra
    | .state red blue u true => propagate fuel red blue u
    | .state red blue u false => .state red blue u false

/-- Check the subtree starting at byte `pos`, returning the position after it.
The fuel bounds the depth of the tree. -/
def node : Nat → Nat → Nat → Nat → List Nat → Option Nat
  | 0, _, _, _, _ => none
  | fuel + 1, pos, red, blue, u =>
    match propagate 200 red blue u with
    | .contra => if certByte pos == 0 then some (pos + 1) else none
    | .state red blue u _ =>
      let d := divisorArray.getD (certByte pos - 1) 0
      if certByte pos != 0 && memB d u then
        let u' := filterL (· != d) u
        match node fuel (pos + 1) (red ||| red >>> d) blue u' with
        | none => none
        | some p => node fuel p red (blue ||| blue >>> d) u'
      else none

def root : Nat := 1 <<< target

/-- The run from the root. Proofs refer to it only by name, never by unfolding it. -/
def treeRun : Option Nat := node 200 0 (root ||| root >>> largest) root startList

/-- Accept a run that consumed the whole certificate. -/
def accept : Option Nat → Bool
  | some p => p == certSize
  | none => false

def checkTree : Bool := accept treeRun

/-! ### Soundness -/

section Soundness

variable (c : Nat → Bool)

/-- Every set bit `j` of `bits` comes from distinct coloured divisors of colour `col`,
outside the uncoloured list `u`, totalling `target - j`. -/
def Reach (col : Bool) (u : List Nat) (bits : Nat) : Prop :=
  ∀ j, bits.testBit j = true → ∃ xs : List Nat, xs.Nodup ∧
    (∀ x ∈ xs, Divisor target 2 x ∧ c x = col ∧ x ∉ u) ∧ xs.sum + j = target

/-- The partial colouring agrees with `c`. -/
def Inv (red blue : Nat) (u : List Nat) : Prop :=
  u.Nodup ∧ (∀ x ∈ u, Divisor target 2 x) ∧ Reach c true u red ∧ Reach c false u blue

def Pass.Ok : Pass → Prop
  | .contra => False
  | .state red blue u _ => Inv c red blue u

variable {c}

theorem Reach.mono {col : Bool} {u u' : List Nat} {bits : Nat} (h : Reach c col u bits)
    (hsub : ∀ x, x ∈ u' → x ∈ u) : Reach c col u' bits := by
  intro j hj
  obtain ⟨xs, hd, hm, hs⟩ := h j hj
  exact ⟨xs, hd, fun x hx =>
    ⟨(hm x hx).1, (hm x hx).2.1, fun hu => (hm x hx).2.2 (hsub x hu)⟩, hs⟩

theorem Reach.add {col : Bool} {u u' : List Nat} {bits d : Nat} (h : Reach c col u bits)
    (hd : d ∈ u) (hdiv : Divisor target 2 d) (hc : c d = col)
    (hsub : ∀ x, x ∈ u' → x ∈ u) (hout : d ∉ u') :
    Reach c col u' (bits ||| bits >>> d) := by
  intro j hj
  rw [Nat.testBit_or, Nat.testBit_shiftRight, Bool.or_eq_true_iff] at hj
  rcases hj with hj | hj
  · exact h.mono hsub j hj
  · obtain ⟨xs, hnd, hm, hs⟩ := h (d + j) hj
    refine ⟨d :: xs, List.nodup_cons.mpr ⟨fun hx => (hm d hx).2.2 hd, hnd⟩, ?_, ?_⟩
    · intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact ⟨hdiv, hc, hout⟩
      · exact ⟨(hm x hx).1, (hm x hx).2.1, fun hu => (hm x hx).2.2 (hsub x hu)⟩
    · rw [List.sum_cons]; omega

/-- A set bit at an uncoloured divisor of the same colour completes a sum. -/
theorem Reach.mono_of_bit {col : Bool} {u : List Nat} {bits x : Nat} (h : Reach c col u bits)
    (hb : bits.testBit x = true) (hx : x ∈ u) (hdiv : Divisor target 2 x) (hc : c x = col) :
    HasMono target 2 c := by
  obtain ⟨xs, hnd, hm, hs⟩ := h x hb
  refine ⟨col, x :: xs, List.nodup_cons.mpr ⟨fun hx' => (hm x hx').2.2 hx, hnd⟩, ?_, ?_⟩
  · intro y hy
    rcases List.mem_cons.mp hy with rfl | hy
    · exact ⟨hdiv, hc⟩
    · exact ⟨(hm y hy).1, (hm y hy).2.1⟩
  · rw [List.sum_cons]; omega

theorem pass_sound (hno : ¬ HasMono target 2 c) :
    ∀ (todo kept : List Nat) (red blue : Nat) (changed : Bool),
      (kept ++ todo).Nodup → (∀ x ∈ kept ++ todo, Divisor target 2 x) →
      Reach c true (kept ++ todo) red → Reach c false (kept ++ todo) blue →
      (pass red blue todo kept changed).Ok c := by
  intro todo
  induction todo with
  | nil =>
    intro kept red blue changed hnd hdiv hr hb
    simp only [List.append_nil] at hnd hdiv hr hb
    show Inv c red blue (revL kept [])
    rw [revL_eq, List.append_nil]
    refine ⟨nodup_reverse hnd, fun x hx => hdiv x (List.mem_reverse.mp hx),
      hr.mono fun x hx => List.mem_reverse.mp hx, hb.mono fun x hx => List.mem_reverse.mp hx⟩
  | cons x rest ih =>
    intro kept red blue changed hnd hdiv hr hb
    have hperm := (List.perm_middle (a := x) (l₁ := kept) (l₂ := rest))
    have hnd' := hperm.nodup_iff.mp hnd
    obtain ⟨hxout, hnd''⟩ := List.nodup_cons.mp hnd'
    have hxin : x ∈ kept ++ x :: rest := List.mem_append.mpr (Or.inr List.mem_cons_self)
    have hxdiv := hdiv x hxin
    have hsub : ∀ y, y ∈ kept ++ rest → y ∈ kept ++ x :: rest := fun y hy => by
      rcases List.mem_append.mp hy with hy | hy
      · exact List.mem_append.mpr (Or.inl hy)
      · exact List.mem_append.mpr (Or.inr (List.mem_cons_of_mem x hy))
    have hdiv' : ∀ y ∈ kept ++ rest, Divisor target 2 y := fun y hy => hdiv y (hsub y hy)
    simp only [pass]
    by_cases hrx : bitAt red x = true
    · rw [bitAt_eq] at hrx
      have hcx : c x = false := by
        cases hcx : c x
        · rfl
        · exact absurd (hr.mono_of_bit hrx hxin hxdiv hcx) hno
      by_cases hbx : bitAt blue x = true
      · rw [bitAt_eq] at hbx
        exact (hno (hb.mono_of_bit hbx hxin hxdiv hcx)).elim
      · rw [if_pos (by rw [bitAt_eq]; exact hrx), if_neg hbx]
        exact ih kept _ _ true hnd'' hdiv' (hr.mono hsub)
          (hb.add hxin hxdiv hcx hsub hxout)
    · rw [if_neg hrx]
      by_cases hbx : bitAt blue x = true
      · rw [bitAt_eq] at hbx
        have hcx : c x = true := by
          cases hcx : c x
          · exact absurd (hb.mono_of_bit hbx hxin hxdiv hcx) hno
          · rfl
        rw [if_pos (by rw [bitAt_eq]; exact hbx)]
        exact ih kept _ _ true hnd'' hdiv' (hr.add hxin hxdiv hcx hsub hxout)
          (hb.mono hsub)
      · rw [if_neg hbx]
        have hmem : ∀ y, y ∈ (x :: kept) ++ rest → y ∈ kept ++ x :: rest := fun y hy =>
          (hperm.mem_iff).mpr hy
        exact ih (x :: kept) red blue changed hnd'
          (fun y hy => hdiv y (hmem y hy)) (hr.mono hmem) (hb.mono hmem)

theorem propagate_sound (hno : ¬ HasMono target 2 c) :
    ∀ (fuel red blue : Nat) (u : List Nat), Inv c red blue u →
      (propagate fuel red blue u).Ok c := by
  intro fuel
  induction fuel with
  | zero => intro red blue u h; exact h
  | succ fuel ih =>
    intro red blue u ⟨hnd, hdiv, hr, hb⟩
    have hp := pass_sound hno u [] red blue false hnd hdiv hr hb
    simp only [propagate]
    revert hp
    cases pass red blue u [] false with
    | contra => intro hp; exact hp
    | state red' blue' u' changed =>
      intro hp
      cases changed
      · exact hp
      · exact ih red' blue' u' hp

theorem node_sound (hno : ¬ HasMono target 2 c) :
    ∀ (fuel pos red blue : Nat) (u : List Nat) (p : Nat), Inv c red blue u →
      node fuel pos red blue u = some p → False := by
  intro fuel
  induction fuel with
  | zero => intro pos red blue u p _ h; simp [node] at h
  | succ fuel ih =>
    intro pos red blue u p hinv h
    have hp := propagate_sound hno 200 red blue u hinv
    simp only [node] at h
    revert hp h
    cases propagate 200 red blue u with
    | contra => intro hp _; exact hp
    | state red' blue' u' _ =>
      intro ⟨hnd, hdiv, hr, hb⟩ h
      dsimp only at h
      generalize divisorArray.getD (certByte pos - 1) 0 = d at h
      by_cases hcond : (certByte pos != 0 && memB d u') = true
      · rw [if_pos hcond] at h
        have hdu : d ∈ u' := memB_iff.mp (Bool.and_eq_true_iff.mp hcond).2
        have hddiv := hdiv d hdu
        have hfil : filterL (· != d) u' = u'.filter (· != d) := filterL_eq _ _
        have hsub : ∀ y, y ∈ filterL (· != d) u' → y ∈ u' := fun y hy => by
          rw [hfil] at hy; exact (List.mem_filter.mp hy).1
        have hout : d ∉ filterL (· != d) u' := fun hy => by
          rw [hfil] at hy
          have := (List.mem_filter.mp hy).2
          simp at this
        have hnd' : (filterL (· != d) u').Nodup := by
          rw [hfil]; exact hnd.sublist List.filter_sublist
        have hdiv' : ∀ y ∈ filterL (· != d) u', Divisor target 2 y := fun y hy =>
          hdiv y (hsub y hy)
        revert h
        cases hfirst : node fuel (pos + 1) (red' ||| red' >>> d) blue' (filterL (· != d) u') with
        | none => intro h; simp at h
        | some q =>
          intro h
          cases hcd : c d
          · exact ih q red' (blue' ||| blue' >>> d) _ p
              ⟨hnd', hdiv', hr.mono hsub, hb.add hdu hddiv hcd hsub hout⟩ h
          · exact ih (pos + 1) (red' ||| red' >>> d) blue' _ q
              ⟨hnd', hdiv', hr.add hdu hddiv hcd hsub hout, hb.mono hsub⟩ hfirst
      · rw [if_neg hcond] at h
        simp at h

end Soundness

theorem divisorList_spec : ∀ x ∈ divisorList, 2 ≤ x ∧ x < 332640 ∧ 332640 % x = 0 := by
  decide +kernel

theorem startList_nodup : startList.Nodup := by decide +kernel

theorem largest_not_mem : largest ∉ startList := by decide +kernel

private theorem root_bit {j : Nat} (h : root.testBit j = true) : j = target := by
  unfold root at h
  rw [Nat.one_shiftLeft, Nat.testBit_two_pow] at h
  exact (of_decide_eq_true h).symm

private theorem start_inv {c : Nat → Bool} (hc : c largest = true) :
    Inv c (root ||| root >>> largest) root startList := by
  have hdiv : ∀ x ∈ divisorList, Divisor target 2 x := fun x hx =>
    let ⟨h1, h2, h3⟩ := divisorList_spec x hx
    ⟨h1, h2, Nat.dvd_of_mod_eq_zero h3⟩
  refine ⟨startList_nodup, fun x hx => hdiv x (List.mem_of_mem_tail hx), ?_, ?_⟩
  · intro j hj
    rw [Nat.testBit_or, Nat.testBit_shiftRight, Bool.or_eq_true_iff] at hj
    rcases hj with hj | hj
    · exact ⟨[], List.nodup_nil, by simp, by simp [root_bit hj]⟩
    · have := root_bit hj
      refine ⟨[largest], List.nodup_cons.mpr ⟨List.not_mem_nil, List.nodup_nil⟩, ?_, ?_⟩
      · intro x hx
        rw [List.mem_singleton.mp hx]
        exact ⟨hdiv largest List.mem_cons_self, hc, largest_not_mem⟩
      · simp only [List.sum_cons, List.sum_nil]; omega
  · intro j hj
    exact ⟨[], List.nodup_nil, by simp, by simp [root_bit hj]⟩

/-- An accepted run returned. This is stated for an arbitrary run `r`, so that
applying it to `treeRun` never asks Lean to evaluate the certificate. -/
theorem accept_some : ∀ r : Option Nat, accept r = true → ∃ p, r = some p
  | some p, _ => ⟨p, rfl⟩
  | none, h => absurd h Bool.false_ne_true

theorem treeRun_eq : treeRun = node 200 0 (root ||| root >>> largest) root startList := rfl

/-- If the certificate checks, every colouring has a monochromatic sum of divisors
greater than 1. -/
theorem forces_of_checkTree (h : checkTree = true) : Forces target 2 := by
  obtain ⟨p, hp⟩ := accept_some treeRun h
  rw [treeRun_eq] at hp
  have key : ∀ c : Nat → Bool, c largest = true → HasMono target 2 c := fun c hc =>
    Classical.byContradiction fun hno =>
      node_sound hno 200 0 (root ||| root >>> largest) root startList p (start_inv hc) hp
  intro c
  cases hc : c largest
  · exact HasMono.of_not (key _ (by simp [hc]))
  · exact key c hc

end Upper
end Erdos45
