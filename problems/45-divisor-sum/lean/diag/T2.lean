theorem t2 {p : Nat} (hp : node 200 0 (root ||| root >>> largest) root startList = some p)
    (c : Nat → Bool) (hc : c largest = true) : HasMono target 2 c :=
  Classical.byContradiction fun hno =>
    node_sound hno 200 0 (root ||| root >>> largest) root startList p (start_inv hc) hp
