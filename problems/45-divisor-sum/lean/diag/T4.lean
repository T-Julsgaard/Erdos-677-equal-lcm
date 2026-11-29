theorem t4 (c : Nat → Bool) (hc : c largest = true) :
    Inv c (root ||| root >>> largest) root startList := start_inv hc
