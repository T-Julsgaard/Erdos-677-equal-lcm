import Erdos45.Sums

/-! Avoiding colourings for every positive integer below the target.

For most `n`, colour a proper divisor `d` red when `n / d` lies in a fixed list of
22 denominators. A red sum of `n` would give distinct denominators whose
reciprocals sum to one, and one bitset computation rules that out for every `n`
at once. It then remains to check that the blue divisors total less than `n`. The
other integers use a greedy colouring, checked directly. -/

namespace Erdos45
namespace Lower

/-! ### Enumerating proper divisors -/

/-- The smaller factor of any factor pair below the target is less than 578. -/
private theorem factor_lt {a b n : Nat} (hab : a ≤ b) (hp : a * b = n)
    (hn : n < target) : a < 578 := by
  rcases Nat.lt_or_ge a 578 with h | h
  · exact h
  · have hprod := Nat.mul_le_mul h (Nat.le_trans h hab)
    rw [hp] at hprod
    have : target = 332640 := rfl
    omega

/-- Both factors `k` and `n / k` for each `k * k ≤ n` dividing `n`, with
`start ≤ k < start + fuel`. -/
def pairsFrom (n : Nat) : Nat → Nat → List Nat
  | 0, _ => []
  | fuel + 1, k =>
    if 0 < k ∧ k * k ≤ n ∧ n % k = 0 then
      if k = n / k then k :: pairsFrom n fuel (k + 1)
      else k :: n / k :: pairsFrom n fuel (k + 1)
    else pairsFrom n fuel (k + 1)

def pairs (n : Nat) : List Nat := pairsFrom n 578 0

def properDivisors (n : Nat) : List Nat :=
  filterL (fun d => decide (d < n)) (pairs n)

private theorem mem_pairsFrom {n a : Nat} (hcond : 0 < a ∧ a * a ≤ n ∧ n % a = 0) :
    ∀ fuel k, k ≤ a → a < k + fuel →
      a ∈ pairsFrom n fuel k ∧ n / a ∈ pairsFrom n fuel k := by
  intro fuel
  induction fuel with
  | zero => intro k h1 h2; omega
  | succ fuel ih =>
    intro k h1 h2
    by_cases hka : k = a
    · rw [hka]
      by_cases h : a = n / a
      · simp only [pairsFrom, if_pos hcond, if_pos h]
        exact ⟨List.mem_cons_self, by rw [← h]; exact List.mem_cons_self⟩
      · simp only [pairsFrom, if_pos hcond, if_neg h]
        exact ⟨List.mem_cons_self, List.mem_cons_of_mem _ List.mem_cons_self⟩
    · obtain ⟨h3, h4⟩ := ih (k + 1) (by omega) (by omega)
      by_cases hc : 0 < k ∧ k * k ≤ n ∧ n % k = 0
      · by_cases hk : k = n / k
        · simp only [pairsFrom, if_pos hc, if_pos hk]
          exact ⟨List.mem_cons_of_mem _ h3, List.mem_cons_of_mem _ h4⟩
        · simp only [pairsFrom, if_pos hc, if_neg hk]
          exact ⟨List.mem_cons_of_mem _ (List.mem_cons_of_mem _ h3),
            List.mem_cons_of_mem _ (List.mem_cons_of_mem _ h4)⟩
      · simp only [pairsFrom, if_neg hc]
        exact ⟨h3, h4⟩

private theorem pair_mem {n a b : Nat} (hn : n < target) (ha : 0 < a)
    (hab : a ≤ b) (hnab : n = a * b) : a ∈ pairs n ∧ b ∈ pairs n := by
  have hr := factor_lt hab hnab.symm hn
  have hs : a * a ≤ n := by rw [hnab]; exact Nat.mul_le_mul_left a hab
  have hm : n % a = 0 := Nat.mod_eq_zero_of_dvd ⟨b, hnab⟩
  have hq : n / a = b := by rw [hnab]; exact Nat.mul_div_cancel_left b ha
  have := mem_pairsFrom ⟨ha, hs, hm⟩ 578 0 (Nat.zero_le a) (by omega)
  rw [hq] at this
  exact this

theorem mem_properDivisors {n d : Nat} (hn : 0 < n) (hlt : n < target)
    (hd : Divisor n 1 d) : d ∈ properDivisors n := by
  obtain ⟨q, hq⟩ := hd.2.2
  have hqp : 0 < q := Nat.pos_of_ne_zero fun h => by
    rw [h, Nat.mul_zero] at hq; omega
  unfold properDivisors
  rw [filterL_eq]
  apply List.mem_filter.mpr
  refine ⟨?_, decide_eq_true hd.2.1⟩
  by_cases h : d ≤ q
  · exact (pair_mem hlt (by have := hd.1; omega) h hq).1
  · exact (pair_mem hlt hqp (by omega) (hq.trans (Nat.mul_comm d q))).2

/-! ### Generic avoidance criteria -/

/-- If one colour class of a covering list totals less than `n`, no sum in it reaches `n`. -/
theorem no_sum_of_total {n m : Nat} {ds : List Nat} {p : Nat → Bool}
    (hcover : ∀ d, Divisor n m d → d ∈ ds) (hlt : (ds.filter p).sum < n)
    {xs : List Nat} (hd : xs.Nodup) (hm : ∀ d ∈ xs, Divisor n m d ∧ p d = true) :
    xs.sum ≠ n := by
  have hsub : xs ⊆ ds.filter p := by
    intro d hx
    exact List.mem_filter.mpr ⟨hcover d (hm d hx).1, (hm d hx).2⟩
  have := sum_le_of_subset hd hsub
  omega

/-- If the subset-sum bitset of a colour class misses `n`, no sum in it reaches `n`. -/
theorem no_sum_of_mask {n m : Nat} {ds : List Nat} {p : Nat → Bool}
    (hcover : ∀ d, Divisor n m d → d ∈ ds)
    (hmask : (subsetMask (ds.filter p)).testBit n = false)
    {xs : List Nat} (hd : xs.Nodup) (hm : ∀ d ∈ xs, Divisor n m d ∧ p d = true) :
    xs.sum ≠ n := by
  intro hsum
  have hsub : xs ⊆ ds.filter p := by
    intro d hx
    exact List.mem_filter.mpr ⟨hcover d (hm d hx).1, (hm d hx).2⟩
  have := mask_of_subset hd hsub
  rw [hsum, hmask] at this
  contradiction

/-- A colouring avoids monochromatic sums when neither colour class reaches `n`. -/
theorem avoids {n m : Nat} {c : Nat → Bool}
    (hred : ∀ xs : List Nat, xs.Nodup → (∀ d ∈ xs, Divisor n m d ∧ c d = true) →
      xs.sum ≠ n)
    (hblue : ∀ xs : List Nat, xs.Nodup →
      (∀ d ∈ xs, Divisor n m d ∧ (!c d) = true) → xs.sum ≠ n) :
    ¬ HasMono n m c := by
  rintro ⟨col, xs, hd, hm, hsum⟩
  cases col
  · exact hblue xs hd (fun d hx => ⟨(hm d hx).1, by simp [(hm d hx).2]⟩) hsum
  · exact hred xs hd hm hsum

/-! ### The shared colouring -/

def denominators : List Nat :=
  [2, 3, 4, 5, 7, 8, 9, 10, 11, 12, 13, 14, 21, 22, 26, 35, 36, 39, 44, 55, 65, 195]

/-- A common multiple of the denominators. -/
def scale : Nat := 360360

theorem denominators_dvd : ∀ k ∈ denominators, k ∣ scale := by decide

/-- No distinct denominators have reciprocals summing to one: after scaling,
no sublist of `scale / k` sums to `scale`. -/
theorem unit_mask :
    (subsetMask (denominators.map (scale / ·))).testBit scale = false := by
  decide +kernel

def shared (n d : Nat) : Bool := memB (n / d) denominators

private theorem sum_mul_eq {s n : Nat} {g : Nat → Nat} :
    ∀ {xs : List Nat}, (∀ x ∈ xs, x * s = n * g x) → xs.sum * s = n * (xs.map g).sum
  | [], _ => by simp
  | a :: xs, h => by
    rw [List.sum_cons, List.map_cons, List.sum_cons, Nat.add_mul, Nat.mul_add,
      h a List.mem_cons_self, sum_mul_eq (fun x hx => h x (List.mem_cons_of_mem _ hx))]

private theorem nodup_map_of_inj {f : Nat → Nat} :
    ∀ {xs : List Nat}, xs.Nodup → (∀ x ∈ xs, ∀ y ∈ xs, f x = f y → x = y) →
      (xs.map f).Nodup
  | [], _, _ => List.nodup_nil
  | a :: xs, hd, hinj => by
    obtain ⟨ha, hxs⟩ := List.nodup_cons.mp hd
    rw [List.map_cons, List.nodup_cons]
    refine ⟨fun hmem => ?_, nodup_map_of_inj hxs fun x hx y hy =>
      hinj x (List.mem_cons_of_mem _ hx) y (List.mem_cons_of_mem _ hy)⟩
    obtain ⟨b, hb, hfb⟩ := List.mem_map.mp hmem
    have := hinj b (List.mem_cons_of_mem _ hb) a List.mem_cons_self hfb
    exact ha (this ▸ hb)

/-- The red class of the shared colouring never sums to `n`. -/
theorem shared_red {n : Nat} (hn : 0 < n) {xs : List Nat} (hd : xs.Nodup)
    (hm : ∀ d ∈ xs, Divisor n 1 d ∧ shared n d = true) : xs.sum ≠ n := by
  intro hsum
  have hden (x : Nat) (hx : x ∈ xs) : n / x ∈ denominators :=
    memB_iff.mp (hm x hx).2
  have hdvd (x : Nat) (hx : x ∈ xs) : x ∣ n := (hm x hx).1.2.2
  -- Each red divisor x = n / k satisfies x * scale = n * (scale / k).
  have hscaled : xs.sum * scale = n * (xs.map fun x => scale / (n / x)).sum := by
    apply sum_mul_eq
    intro x hx
    have h1 : x * (n / x) = n := Nat.mul_div_cancel' (hdvd x hx)
    have h2 : (n / x) * (scale / (n / x)) = scale :=
      Nat.mul_div_cancel' (denominators_dvd _ (hden x hx))
    calc x * scale = x * ((n / x) * (scale / (n / x))) := by rw [h2]
      _ = (x * (n / x)) * (scale / (n / x)) := (Nat.mul_assoc _ _ _).symm
      _ = n * (scale / (n / x)) := by rw [h1]
  rw [hsum] at hscaled
  have hks : ((xs.map (n / ·)).map (scale / ·)).sum = scale := by
    rw [List.map_map]
    exact (Nat.eq_of_mul_eq_mul_left hn hscaled).symm
  -- Distinct divisors give distinct denominators.
  have hnodup : (xs.map (n / ·)).Nodup := by
    apply nodup_map_of_inj hd
    intro x hx y hy hxy
    have hx' : x * (n / x) = n := Nat.mul_div_cancel' (hdvd x hx)
    have hy' : y * (n / y) = n := Nat.mul_div_cancel' (hdvd y hy)
    have hk : 0 < n / x := by
      rcases Nat.eq_zero_or_pos (n / x) with h | h
      · rw [h, Nat.mul_zero] at hx'; omega
      · exact h
    have hxy' : n / x = n / y := hxy
    rw [← hxy'] at hy'
    exact Nat.eq_of_mul_eq_mul_right hk (hx'.trans hy'.symm)
  have hsub : xs.map (n / ·) ⊆ denominators := by
    intro k hk
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hk
    exact hden x hx
  obtain ⟨ys, hy, hp⟩ := reorder hnodup hsub
  have hbit := mask_of_sublist (hy.map (scale / ·))
  rw [(hp.map (scale / ·)).sum_nat, hks, unit_mask] at hbit
  contradiction

/-! ### The greedy colouring -/

def insertDesc (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if y ≤ x then x :: y :: ys else y :: insertDesc x ys

def sortDesc : List Nat → List Nat
  | [] => []
  | x :: xs => insertDesc x (sortDesc xs)

/-- Visit the divisors from largest to smallest, keeping each in red unless it would
complete a red sum of `n`. -/
def greedyRed (n : Nat) (ds : List Nat) : List Nat :=
  ((sortDesc ds).foldl
    (fun (state : Nat × List Nat) d =>
      if bitAt state.1 (n - d) then state
      else (state.1 ||| (state.1 <<< d), d :: state.2)) (1, [])).2

/-! ### The check for one integer -/

def check (n : Nat) : Bool :=
  let ds := properDivisors n
  decide ((filterL (fun d => !shared n d) ds).sum < n) ||
    (let red := greedyRed n ds
     decide ((filterL (fun d => !memB d red) ds).sum < n) &&
      !bitAt (subsetMask (filterL (fun d => memB d red) ds)) n)

theorem check_sound {n : Nat} (hn : 0 < n) (hlt : n < target)
    (h : check n = true) : ∃ c, ¬ HasMono n 1 c := by
  have hcover (d : Nat) := @mem_properDivisors n d hn hlt
  simp only [check, filterL_eq, bitAt_eq] at h
  rcases Bool.or_eq_true_iff.mp h with h | h
  · refine ⟨shared n, avoids (fun xs hd hm => shared_red hn hd hm) ?_⟩
    exact fun xs hd hm => no_sum_of_total hcover (of_decide_eq_true h) hd hm
  · obtain ⟨hblue, hred⟩ := Bool.and_eq_true_iff.mp h
    refine ⟨fun d => memB d (greedyRed n (properDivisors n)), avoids ?_ ?_⟩
    · exact fun xs hd hm => no_sum_of_mask hcover (by simpa using hred) hd hm
    · exact fun xs hd hm => no_sum_of_total hcover (of_decide_eq_true hblue) hd hm

/-! ### All integers below the target -/

/-- Check every `m` with `n ≤ m < n + fuel` and `m < target`. -/
def checkFrom : Nat → Nat → Bool
  | 0, _ => true
  | fuel + 1, n => (!decide (n < target) || check n) && checkFrom fuel (n + 1)

/-- Check `fuel` consecutive blocks of 1000 integers, keeping the recursion shallow. -/
def checkBlocks : Nat → Nat → Bool
  | 0, _ => true
  | fuel + 1, n => checkFrom 1000 n && checkBlocks fuel (n + 1000)

def checkAll : Bool := checkBlocks 333 1

private theorem checkFrom_sound : ∀ fuel n, checkFrom fuel n = true →
    ∀ m, n ≤ m → m < n + fuel → m < target → check m = true := by
  intro fuel
  induction fuel with
  | zero => intro n _ m h1 h2 _; omega
  | succ fuel ih =>
    intro n h m h1 h2 h3
    simp only [checkFrom, Bool.and_eq_true_iff] at h
    by_cases hm : m = n
    · subst hm
      have := h.1
      simp [h3] at this
      exact this
    · exact ih (n + 1) h.2 m (by omega) (by omega) h3

private theorem checkBlocks_sound : ∀ fuel n, checkBlocks fuel n = true →
    ∀ m, n ≤ m → m < n + 1000 * fuel → m < target → check m = true := by
  intro fuel
  induction fuel with
  | zero => intro n _ m h1 h2 _; omega
  | succ fuel ih =>
    intro n h m h1 h2 h3
    simp only [checkBlocks, Bool.and_eq_true_iff] at h
    by_cases hm : m < n + 1000
    · exact checkFrom_sound 1000 n h.1 m h1 hm h3
    · exact ih (n + 1000) h.2 m (by omega) (by omega) h3

theorem checkAll_sound (h : checkAll = true) {n : Nat} (hn : 0 < n) (hlt : n < target) :
    ∃ c, ¬ HasMono n 1 c := by
  apply check_sound hn hlt
  have : target = 332640 := rfl
  exact checkBlocks_sound 333 1 h n (by omega) (by omega) hlt

end Lower
end Erdos45
