theorem t6 (p : Nat) (hn : node 200 0 (root ||| root >>> largest) root startList = some p) :
    ∃ q, node 200 0 (root ||| root >>> largest) root startList = some q := ⟨p, hn⟩
