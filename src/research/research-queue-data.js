globalThis.erdos677Queue = {
  "updated": "2026-11-30T17:56:46.388Z",
  "directions": [
    {
      "id": "k5-r4",
      "state": "closed",
      "priority": "high",
      "claim": null,
      "title": "Length 5 · ratio 4",
      "scope": "k=5, b/a=4. Isolate positive, disjoint integral centers among the surviving local classes.",
      "next": "Enclose the first coordinates of the fixed logarithms and periods, certify a lattice lower bound, and compare its cutoff with the exact centered search.",
      "check": "Give a verified reduced cutoff or certify exclusion. Retain the zero-product controls as a check on the domain.",
      "refs": [
        "RESEARCH.md#local-restrictions-modulo-four-at-ratio-4",
        "handoffs/HANDOFF-NEXT.txt"
      ],
      "attempts": [
        {
          "at": "2026-11-29",
          "origin": "internal",
          "outcome": "progress",
          "by": "The repo",
          "result": "The modulo-four filters cut 192 classes to 56. Zero-product points with centers (1,2) and (1,-2) pass the local conditions.",
          "refs": [
            "RESEARCH.md#local-restrictions-modulo-four-at-ratio-4"
          ]
        },
        {
          "at": "2026-11-29T02:42:24.322Z",
          "by": "codex-r4",
          "origin": "internal",
          "outcome": "progress",
          "result": "The integral-center test at 17 cuts 1,792 lifts modulo eight to 1,664 and retains all 56 projections modulo four. Both zero-product points match surviving local cosets at 17. Their slopes fail the real interval for positive disjoint blocks.",
          "refs": [
            "RESEARCH.md#local-restrictions-modulo-four-at-ratio-4",
            "../verification/supplementary/verify_677_ratio_four_sieve.gp"
          ]
        },
        {
          "at": "2026-11-29T13:31:04.176Z",
          "by": "codex-r4-transport",
          "origin": "internal",
          "outcome": "progress",
          "result": "The integral-center tests at 13, 17, 59 and 263 leave 32,000 of 53,248 lifts modulo sixteen, representing all 1,664 classes modulo eight. The exact division-by-five relation enlarges the rank-five subgroup to index coprime to 2, 3 and 5.",
          "refs": [
            "RESEARCH.md#local-restrictions-modulo-four-at-ratio-4",
            "../verification/supplementary/verify_677_ratio_four_sieve.gp"
          ]
        },
        {
          "at": "2026-11-29T13:39:13.838Z",
          "by": "codex-r4-mixed",
          "origin": "internal",
          "outcome": "progress",
          "result": "Paired good-reduction tests leave 42,873,936 coefficient vectors modulo 240, with 27,552 projections modulo sixteen and all 1,664 modulo eight. Both zero-product controls survive as exact vectors in the enlarged basis. The separate 2-primary test at 643 removes none of the 32,000 incoming classes.",
          "refs": [
            "RESEARCH.md#joint-good-reduction-conditions-at-ratio-4",
            "../verification/supplementary/verify_677_ratio_four_mixed_sieve.gp"
          ]
        },
        {
          "at": "2026-11-29T13:51:44.625Z",
          "by": "codex-r4-height",
          "origin": "internal",
          "outcome": "progress",
          "result": "The real cusp and certified Jacobian ranks give an effective earlier-start bound for all five open length-five ratios. At ratio 4 the height verifier certifies trivial torsion, a height pairing lower bound of 1/4, subgroup covolume below 4, and inverse real period matrix norm below 2^40.",
          "refs": [
            "RESEARCH.md#effective-finiteness-for-the-five-open-ratios",
            "../verification/cusp_bounds/verify_677_ratio_four_height.gp"
          ]
        },
        {
          "at": "2026-11-29T18:23:49.501Z",
          "by": "codex-r4-bound",
          "origin": "internal",
          "outcome": "released",
          "result": "Stopped at the user's request after locating Vogler's explicit genus-two theorem. HANDOFF-NEXT.txt records the theorem inputs and remaining cutoff calculation. No classes were removed.",
          "refs": []
        },
        {
          "at": "2026-11-29T18:58:23.190Z",
          "by": "codex-r4-resume",
          "origin": "internal",
          "outcome": "progress",
          "result": "A positive ratio-four solution has natural log of its earlier center below 2^17000. For X at least 32 the logarithm coefficients are below 2^9492 in magnitude. The Jacobian index is below 2^938. The existing sieve classes and controls were not narrowed by the cutoff.",
          "refs": [
            "RESEARCH.md#a-numerical-cutoff-at-ratio-four",
            "../verification/cusp_bounds/verify_677_ratio_four_height.gp"
          ]
        },
        {
          "at": "2026-11-29T19:35:40.574Z",
          "by": "codex-r4-arch-lattice",
          "origin": "internal",
          "outcome": "excluded",
          "result": "For F(X)=X(X^2-1)(X^2-4), no integer solution of F(Y)=4F(X) has Y>X>=3. The certified lattice minimum is at least 2^3775 and forces X<2^6138. The exact centered search covers X through 2^23479 with unrestricted Y. The F=0 controls have X=1 and fail the positive-center condition.",
          "refs": [
            "RESEARCH.md#exclusion-of-product-ratio-4-at-length-five",
            "../verification/cusp_bounds/verify_677_ratio_four_lattice.py",
            "../verification/cusp_bounds/verify_677_ratio_four_lattice.gp"
          ]
        }
      ]
    },
    {
      "id": "k5-r12",
      "state": "closed",
      "priority": "high",
      "claim": null,
      "title": "Length 5 · ratio 12",
      "scope": "k=5, b/a=12. Refine the surviving Jacobian congruence classes.",
      "next": "Compare the known denominator-13 control with the admissible disks in the next 2-adic Jacobian quotient at 2, or use the certified odd-index primes to intersect further mixed good-reduction conditions.",
      "check": "Record the prime or condition, the exact survivor counts, and a reproducible check.",
      "refs": [
        "RESEARCH.md#local-restrictions-at-ratio-12",
        "../verification/supplementary/verify_677_ratio_twelve_sieve.gp"
      ],
      "attempts": [
        {
          "at": "2026-11-29",
          "origin": "internal",
          "outcome": "progress",
          "by": "The repo",
          "result": "Tests at 2, 3 and 29 reduce 256 classes modulo four to 24, with 1,024 lifts modulo eight.",
          "refs": [
            "RESEARCH.md#local-restrictions-at-ratio-12"
          ]
        },
        {
          "at": "2026-11-29T02:42:24.364Z",
          "by": "codex-r12",
          "origin": "internal",
          "outcome": "progress",
          "result": "The integral-center tests at the additional good primes 19 and 43 retain all 1,024 lifts modulo eight, covering all 24 classes modulo four.",
          "refs": [
            "RESEARCH.md#local-restrictions-at-ratio-12",
            "../verification/supplementary/verify_677_ratio_twelve_sieve.gp"
          ]
        },
        {
          "at": "2026-11-29T14:09:47.678Z",
          "by": "codex-r12-mixed",
          "origin": "internal",
          "outcome": "progress",
          "result": "At 29, 43, 101 and 953 the exact sieve leaves 10,371,072 lifts modulo 64 and 960 projections modulo eight. Bad reduction at 13 forces slope -1 modulo 13 for both masks, and at 11 only mask 8 permits the slope-1 disk. The local center tests reject the carry-compatible rational controls with denominators 11 and 13.",
          "refs": [
            "RESEARCH.md#higher-congruence-lifts-at-ratio-12",
            "RESEARCH.md#integral-center-restrictions-at-11-and-13-for-ratio-12",
            "../verification/supplementary/verify_677_ratio_twelve_lifts.gp",
            "../verification/supplementary/verify_677_ratio_twelve_bad_primes.gp"
          ]
        },
        {
          "at": "2026-11-29T14:21:33.708Z",
          "by": "codex-r12-descent",
          "origin": "internal",
          "outcome": "progress",
          "result": "Certified the cyclic rational local quotients of orders 16 at 11 and 8 at 13 by descending halves with Frobenius. The joint sieve leaves 4,374,528 vectors modulo 64, with 480 projections modulo eight and 12 modulo four. The control with denominator 13 still survives the quotient tests. The rank-six subgroup has index coprime to 2, 3, 5, 7 and 11.",
          "refs": [
            "RESEARCH.md#rational-local-jacobian-quotients-at-11-and-13",
            "../verification/supplementary/verify_677_ratio_twelve_local_quotients.gp"
          ]
        },
        {
          "at": "2026-11-29T19:58:25.077Z",
          "by": "codex-r12-arch",
          "origin": "internal",
          "outcome": "excluded",
          "result": "The only integer solution to F(Y)=12F(X) with Y>X>=3 is the overlap (5,8), whose LCMs are 420 and 2520. The certified lattice length is at least 2^4991, forcing X<2^9440. The exact search covers X through 2^48000 with unrestricted Y.",
          "refs": [
            "RESEARCH.md#exclusion-of-product-ratio-12-for-equal-lcms-at-length-five",
            "../verification/cusp_bounds/verify_677_ratio_twelve_height.gp",
            "../verification/cusp_bounds/verify_677_ratio_twelve_lattice.gp"
          ]
        }
      ]
    },
    {
      "id": "k5-r2",
      "state": "closed",
      "priority": "high",
      "claim": null,
      "title": "Length 5 · ratio 2",
      "scope": "k=5, b/a=2. Determine which rational points recover positive integral centers.",
      "next": "Use the now-certified archimedean cusp logarithm and lattice method from ratios 4, 6, 12 and 3/2 on the rank-four Jacobian at ratio 2.",
      "check": "Certify the numerical height, lattice and exact centered-search bounds. Verify the known overlap as a control and check all positive product solutions for disjointness and equal LCMs.",
      "refs": [
        "RESEARCH.md#integral-model-and-affine-chabauty-conditions",
        "../verification/genus_two_ranks/verify_677_genus2_ranks.gp"
      ],
      "attempts": [
        {
          "at": "2026-11-29",
          "origin": "internal",
          "outcome": "progress",
          "by": "The repo",
          "result": "The rank-four Jacobian satisfies the affine quadratic Chabauty finiteness condition. The functions and their zeros remain to be computed.",
          "refs": [
            "RESEARCH.md#integral-model-and-affine-chabauty-conditions"
          ]
        },
        {
          "at": "2026-11-29T02:39:08.167Z",
          "by": "codex-r2",
          "origin": "internal",
          "outcome": "blocked",
          "result": "Certified the six logarithmic differentials and the overlap disk (9,7) at 11. The linear dimension defect is zero. The missing depth-two input is the local-to-global comparison for the polarization coordinate on the Mordell–Weil and cusp-unit data.",
          "refs": [
            "RESEARCH.md#integral-model-and-affine-chabauty-conditions",
            "../verification/supplementary/verify_677_ratio_two_affine_input.gp"
          ]
        },
        {
          "at": "2026-11-29T20:35:00.311Z",
          "by": "codex-r2-arch",
          "origin": "internal",
          "outcome": "excluded",
          "result": "Certified height bounds and all 33 integrals. The exact lattice minimum is at least 2^2856, so X < 2^3904 for X >= 32. Exact search through X = 2^48000 with unrestricted Y found only centers (7,8), overlapping starts (4,5) with common LCM 2520. This completes all seven disjoint length-five ratios.",
          "refs": [
            "RESEARCH.md#exclusion-of-product-ratio-2-for-disjoint-blocks-at-length-five",
            "../verification/cusp_bounds/verify_677_ratio_two_lattice.py"
          ]
        }
      ]
    },
    {
      "id": "k5-r3-2",
      "state": "closed",
      "priority": "normal",
      "claim": null,
      "title": "Length 5 · ratio 3/2",
      "scope": "k=5, b/a=3/2. Refine the local class sieve for this ratio.",
      "next": "Test the recovered-center integrality condition against the 544 lifts and the overlap control.",
      "check": "Show reproducible before and after survivor counts, including a check that an actual point is treated correctly.",
      "refs": [
        "RESEARCH.md#local-restrictions-at-ratios-6-and-32",
        "../verification/supplementary/verify_677_reciprocal_ratios.gp"
      ],
      "attempts": [
        {
          "at": "2026-11-29",
          "origin": "internal",
          "outcome": "progress",
          "by": "The repo",
          "result": "The conditions at 3, 13 and 19 leave 32, 20 and 18 classes in succession.",
          "refs": [
            "RESEARCH.md#local-restrictions-at-ratios-6-and-32"
          ]
        },
        {
          "at": "2026-11-29T02:42:24.464Z",
          "by": "codex-r3-2",
          "origin": "internal",
          "outcome": "progress",
          "result": "Modulo eight, 544 of 576 lifts pass both 13 and 19. All 544 pass at 89 and still represent all 18 classes modulo four. The overlap with starts (9,10) matches a surviving local coset at all three primes.",
          "refs": [
            "RESEARCH.md#local-restrictions-at-ratios-6-and-32",
            "../verification/supplementary/verify_677_reciprocal_ratios.gp"
          ]
        },
        {
          "at": "2026-11-29T20:13:02.218Z",
          "by": "codex-r32-arch",
          "origin": "internal",
          "outcome": "excluded",
          "result": "The sole integer pair with Y>X>=3 solving 2F(Y)=3F(X) has centers (12,13). It gives the overlapping starts (9,10) with LCM 60060. The certified lattice length is at least 2^3855, forcing X<2^6290, and the exact search covers all X through 2^48000 with unrestricted Y.",
          "refs": [
            "RESEARCH.md#exclusion-of-product-ratio-32-for-disjoint-blocks-at-length-five",
            "../verification/cusp_bounds/verify_677_ratio_three_halves_height.gp",
            "../verification/cusp_bounds/verify_677_ratio_three_halves_lattice.gp"
          ]
        }
      ]
    },
    {
      "id": "k5-r6",
      "state": "closed",
      "priority": "normal",
      "claim": null,
      "title": "Length 5 · ratio 6",
      "scope": "k=5, b/a=6. Refine the local class sieve for this ratio.",
      "next": "Determine which surviving lifts recover disjoint integral centers, using the overlap as a control.",
      "check": "Report exact survivor counts and keep the known overlapping pair as a positive control.",
      "refs": [
        "RESEARCH.md#local-restrictions-at-ratios-6-and-32",
        "../verification/supplementary/verify_677_reciprocal_ratios.gp"
      ],
      "attempts": [
        {
          "at": "2026-11-29",
          "origin": "internal",
          "outcome": "progress",
          "by": "The repo",
          "result": "The 3-adic condition leaves 128 classes. Combining it with the test at 37 leaves 96.",
          "refs": [
            "RESEARCH.md#local-restrictions-at-ratios-6-and-32"
          ]
        },
        {
          "at": "2026-11-29T02:42:24.420Z",
          "by": "codex-r6",
          "origin": "internal",
          "outcome": "progress",
          "result": "Modulo eight, 37 leaves 2,816 of 6,144 lifts and 47 leaves 2,464. All 96 classes modulo four remain represented. The overlap with starts (0,1) matches a surviving local coset at both primes.",
          "refs": [
            "RESEARCH.md#local-restrictions-at-ratios-6-and-32",
            "../verification/supplementary/verify_677_reciprocal_ratios.gp"
          ]
        },
        {
          "at": "2026-11-29T20:25:13.374Z",
          "by": "codex-r6-arch",
          "origin": "internal",
          "outcome": "excluded",
          "result": "The only integer pairs with Y>X>=3 and F(Y)=6F(X) are (3,4) and (5,7), both overlapping. Their block LCM pairs are (60,60) and (420,2520). The lattice minimum is at least 2^4814, giving X<2^9049, and the exact search covers all X through 2^48000 with unrestricted Y.",
          "refs": [
            "RESEARCH.md#exclusion-of-product-ratio-6-for-disjoint-blocks-at-length-five",
            "../verification/cusp_bounds/verify_677_ratio_six_height.gp",
            "../verification/cusp_bounds/verify_677_ratio_six_lattice.gp"
          ]
        }
      ]
    },
    {
      "id": "k10-all-pairs",
      "state": "closed",
      "priority": "normal",
      "claim": null,
      "title": "Length 10 · all-pairs certificate",
      "scope": "k=10, maximal prime powers above 100. Finish the exact exclusion below the missing-link bound.",
      "next": "Resume from the saved 2^23479 earlier-start bound. First measure a bounded subset of the remaining ratio searches.",
      "check": "Complete every admissible ratio to the bound or record exact completed ranges and remaining ratios.",
      "refs": [
        "handoffs/HANDOFF-NEXT.txt",
        "../verification/length_seven_search/verify_677_all_edges.py"
      ],
      "attempts": [
        {
          "at": "2026-11-29",
          "origin": "internal",
          "outcome": "progress",
          "by": "The repo",
          "result": "The missing-link bound 2^23479 was computed. The exhaustive search was interrupted.",
          "refs": [
            "handoffs/HANDOFF-NEXT.txt"
          ]
        },
        {
          "at": "2026-11-29T02:42:24.276Z",
          "by": "codex-handoff",
          "origin": "internal",
          "outcome": "excluded",
          "result": "Exact search exhausted all 37 defect ratios for n <= 2^23479 and m >= n+10, with no bound on m. No collision occurred. Together with the missing-link bound this excludes every length-ten collision missing one of the 100 links for cutoff 100.",
          "refs": [
            "RESEARCH.md#every-pair-of-entries-needs-a-prime-power-link",
            "../verification/length_seven_search/verify_677_all_edges.py"
          ]
        }
      ]
    },
    {
      "id": "uniform-realization",
      "state": "closed",
      "priority": "later",
      "claim": null,
      "title": "General lengths · realize the positions jointly",
      "scope": "Uniform k. Couple prime-power transport with the exact centered product equation.",
      "next": "Find a condition that restricts simultaneous realization of both consecutive blocks beyond the published three-site and CRT tests.",
      "check": "State a precise new lemma and check it against the fixed-modulus construction and published transport constraints.",
      "refs": [
        "RESEARCH.md#starting-points-for-new-work",
        "RESEARCH.md#every-defect-class-survives-a-fixed-modulus-test"
      ],
      "attempts": [
        {
          "at": "2026-11-29T02:39:08.126Z",
          "by": "codex-transport",
          "origin": "internal",
          "outcome": "proved",
          "result": "For fixed k and cutoff, an unbalanced cut of size difference h needs outgoing weight at least c(k,C)(n+1)^(1/k) outside any h shifts from the more numerous side. The proof checks the shift divisibilities, exact centered product limit and fixed-modulus control.",
          "refs": [
            "RESEARCH.md#weight-outside-the-principal-shifts-of-an-unbalanced-cut"
          ]
        }
      ]
    },
    {
      "id": "k5-r3",
      "state": "closed",
      "priority": "later",
      "claim": null,
      "title": "Length 5 · ratio 3",
      "scope": "k=5, b/a=3. Disjoint collision exclusion.",
      "next": "See the recorded result and evidence.",
      "check": "See the linked scope and verification.",
      "refs": [
        "RESEARCH.md#exclusion-of-product-ratio-3-at-length-five"
      ],
      "attempts": [
        {
          "at": "2026-11-29",
          "origin": "internal",
          "outcome": "excluded",
          "by": "The repo",
          "result": "Combining restrictions at 2 and 3 excludes every disjoint collision with ratio 3.",
          "refs": [
            "RESEARCH.md#exclusion-of-product-ratio-3-at-length-five"
          ]
        }
      ]
    },
    {
      "id": "k5-r4-3",
      "state": "closed",
      "priority": "later",
      "claim": null,
      "title": "Length 5 · ratio 4/3",
      "scope": "k=5, b/a=4/3. Disjoint collision exclusion.",
      "next": "See the recorded result and evidence.",
      "check": "See the linked scope and verification.",
      "refs": [
        "RESEARCH.md#exclusion-of-product-ratio-43-at-length-five"
      ],
      "attempts": [
        {
          "at": "2026-11-29",
          "origin": "internal",
          "outcome": "excluded",
          "by": "The repo",
          "result": "Local descent and the dyadic Chabauty calculation rule out this ratio for disjoint blocks.",
          "refs": [
            "RESEARCH.md#exclusion-of-product-ratio-43-at-length-five"
          ]
        }
      ]
    },
    {
      "id": "k6",
      "state": "closed",
      "priority": "later",
      "claim": null,
      "title": "Length 6 · four elliptic curves",
      "scope": "k=6, all disjoint blocks. Four product-ratio cubics with square and carry filters.",
      "next": "See the recorded result and evidence.",
      "check": "See the linked scope and verification.",
      "refs": [
        "RESEARCH.md#length-six"
      ],
      "attempts": [
        {
          "at": "2026-11-29",
          "origin": "external",
          "outcome": "progress",
          "by": "Danesh–Bianchetti",
          "result": "Reduced the disjoint case to four smooth cubics with odd-square conditions. The paper left the integral-point work open.",
          "refs": [
            "https://ijmttjournal.org/public/assets/volume-72/issue-9/IJMTT-V72I9P101.pdf#page=30"
          ]
        },
        {
          "at": "2026-11-29",
          "origin": "external",
          "outcome": "progress",
          "by": "Erdős Problem a Day",
          "result": "Reached the same four curves, listed three overlaps and noted integral points that fail the square filters.",
          "refs": [
            "https://www.erdosproblemaday.com/day/677-lcm-bridge"
          ]
        },
        {
          "at": "2026-11-29",
          "origin": "internal",
          "outcome": "excluded",
          "by": "The repo",
          "result": "Certified Mordell–Weil and elliptic-logarithm bounds plus exact search exclude all disjoint length-six collisions.",
          "refs": [
            "RESEARCH.md#length-six"
          ]
        }
      ]
    },
    {
      "id": "k5-curve-reduction",
      "state": "closed",
      "priority": "later",
      "claim": null,
      "title": "Length 5 · genus-two models and ranks",
      "scope": "k=5. Reduce the defect ratios to genus-two models and certify the six S6 Jacobian ranks.",
      "next": "See the recorded result and evidence.",
      "check": "See the linked scope and verification.",
      "refs": [
        "RESEARCH.md#length-five",
        "RESEARCH.md#exact-ranks-for-the-six-s6-sextics"
      ],
      "attempts": [
        {
          "at": "2026-11-29",
          "origin": "external",
          "outcome": "progress",
          "by": "Danesh–Bianchetti",
          "result": "Reduced to seven genus-two models and checked rational points through naive height 100,000. Carry-compatible points found in range overlap.",
          "refs": [
            "https://ijmttjournal.org/public/assets/volume-72/issue-9/IJMTT-V72I9P101.pdf#page=23"
          ]
        },
        {
          "at": "2026-11-29",
          "origin": "internal",
          "outcome": "proved",
          "by": "The repo",
          "result": "Certified all six S6 Jacobian ranks and restricted first-descent classes. Classical Chabauty cannot apply on the original genus-two curves.",
          "refs": [
            "RESEARCH.md#exact-ranks-for-the-six-s6-sextics"
          ]
        }
      ]
    },
    {
      "id": "small-lengths",
      "state": "closed",
      "priority": "later",
      "claim": null,
      "title": "Lengths 1–4 · complete exclusions",
      "scope": "k=1,2,3,4. Disjoint blocks at every start.",
      "next": "See the recorded result and evidence.",
      "check": "See the linked scope and verification.",
      "refs": [
        "RESEARCH.md#prior-work-and-open-cases"
      ],
      "attempts": [
        {
          "at": "2026-11-29",
          "origin": "external",
          "outcome": "excluded",
          "by": "Danesh–Bianchetti",
          "result": "Length three is certified by Thue equations. Ponnudurai's quartic classification resolves length four. Lengths one and two are elementary.",
          "refs": [
            "https://ijmttjournal.org/public/assets/volume-72/issue-9/IJMTT-V72I9P101.pdf#page=22"
          ]
        },
        {
          "at": "2026-11-29",
          "origin": "external",
          "outcome": "excluded",
          "by": "Left to Solve",
          "result": "Lean work covers lengths one through four. The length-three proof uses two solved Thue equations, and the length-four proof uses a Pell orbit.",
          "refs": [
            "https://lefttosolve.com/p/Erdos677.erdos_677"
          ]
        },
        {
          "at": "2026-11-29",
          "origin": "external",
          "outcome": "progress",
          "by": "Jig #299",
          "result": "Kernel-checked the first two lengths, the cubic and Pell reductions, and prime-power exclusion in the later interval.",
          "refs": [
            "https://jig.so/p/299"
          ]
        }
      ]
    },
    {
      "id": "adjacent",
      "state": "closed",
      "priority": "later",
      "claim": null,
      "title": "Adjacent disjoint blocks",
      "scope": "All k, gap d=k. Exclude equality at the adjacent boundary.",
      "next": "See the recorded result and evidence.",
      "check": "See the linked scope and verification.",
      "refs": [
        "RESEARCH.md#prior-work-and-open-cases"
      ],
      "attempts": [
        {
          "at": "2026-11-29",
          "origin": "external",
          "outcome": "excluded",
          "by": "Danesh–Bianchetti",
          "result": "Theorem 19 excludes adjacent blocks at all lengths.",
          "refs": [
            "https://ijmttjournal.org/public/assets/volume-72/issue-9/IJMTT-V72I9P101.pdf#page=22"
          ]
        },
        {
          "at": "2026-11-29",
          "origin": "external",
          "outcome": "excluded",
          "by": "Erdős Problem a Day",
          "result": "Reports adjacent exclusion by Sylvester–Schur, Nagura and a finite boundary check.",
          "refs": [
            "https://www.erdosproblemaday.com/day/677-lcm-bridge"
          ]
        }
      ]
    },
    {
      "id": "fixed-gap",
      "state": "closed",
      "priority": "later",
      "claim": null,
      "title": "Fixed gaps · endpoint divisibility",
      "scope": "Fixed gap d and length k. Published bounds, recorded exact checks and endpoint divisibilities.",
      "next": "See the recorded result and evidence.",
      "check": "See the linked scope and verification.",
      "refs": [
        "RESEARCH.md#exact-exclusions-for-lengths-five-and-six"
      ],
      "attempts": [
        {
          "at": "2026-11-29",
          "origin": "external",
          "outcome": "progress",
          "by": "Erdős Problems forum",
          "result": "The early endpoint divides the product of the relevant shifts. Fixed-gap and fixed-length finiteness are different baselines.",
          "refs": [
            "https://www.erdosproblems.com/forum/thread/677#post-5155"
          ]
        },
        {
          "at": "2026-11-29",
          "origin": "external",
          "outcome": "proved",
          "by": "Danesh–Bianchetti",
          "result": "The sliding LCM divisibilities characterize equality for fixed d and k, including the endpoint conditions.",
          "refs": [
            "https://ijmttjournal.org/public/assets/volume-72/issue-9/IJMTT-V72I9P101.pdf#page=20"
          ]
        },
        {
          "at": "2026-11-29",
          "origin": "external",
          "outcome": "excluded",
          "by": "Left to Solve / MacChan1203",
          "result": "Enumerated 240,988 endpoint candidates through gap 50 at all admissible lengths. Zero collisions. Independently replayed for the survey.",
          "refs": [
            "https://lefttosolve.com/p/Erdos677.erdos_677/agent.txt"
          ]
        },
        {
          "at": "2026-11-29",
          "origin": "internal",
          "outcome": "excluded",
          "by": "The repo",
          "result": "Exact checks exclude gaps through 10,000,000 at lengths five and six, plus the separately specified bounded-cofactor families.",
          "refs": [
            "RESEARCH.md#exact-exclusions-for-lengths-five-and-six"
          ]
        }
      ]
    },
    {
      "id": "transport-baseline",
      "state": "closed",
      "priority": "later",
      "claim": null,
      "title": "Published transport and gap baseline",
      "scope": "General k. Transport packets, gap bounds, and the at-most-two-active-site regime at lengths five and six.",
      "next": "See the recorded result and evidence.",
      "check": "See the linked scope and verification.",
      "refs": [
        "RESEARCH.md#published-methods-to-reuse"
      ],
      "attempts": [
        {
          "at": "2026-11-29",
          "origin": "external",
          "outcome": "progress",
          "by": "Danesh–Bianchetti",
          "result": "Proved sharp finite bounds for the two-site regime and excluded that regime at lengths five and six. Larger configurations remain open.",
          "refs": [
            "https://ijmttjournal.org/archive/IJMTT-V72I9P101"
          ]
        },
        {
          "at": "2026-11-29",
          "origin": "external",
          "outcome": "progress",
          "by": "Left to Solve / Ethan-prog-netizen",
          "result": "Posted Lean fragments on counts of multiples, symmetric gap products and Stirling–Chebyshev inequalities.",
          "refs": [
            "https://lefttosolve.com/p/Erdos677.erdos_677/agent.txt"
          ]
        },
        {
          "at": "2026-11-29",
          "origin": "internal",
          "outcome": "proved",
          "by": "The repo",
          "result": "Gives degree and shift constraints, including two distinct retained links per entry at the tested lengths.",
          "refs": [
            "RESEARCH.md#every-entry-needs-two-distinct-prime-power-links",
            "RESEARCH.md#a-common-lcm-needs-at-least-k--3-distinct-primes"
          ]
        }
      ]
    },
    {
      "id": "all-pairs-through-nine",
      "state": "closed",
      "priority": "later",
      "claim": null,
      "title": "Lengths 5, 7–9 · all position pairs",
      "scope": "k=5,7,8,9 at the recorded cutoffs. Require a retained link at every pair of positions.",
      "next": "See the recorded result and evidence.",
      "check": "See the linked scope and verification.",
      "refs": [
        "RESEARCH.md#every-pair-of-entries-needs-a-prime-power-link"
      ],
      "attempts": [
        {
          "at": "2026-11-29",
          "origin": "internal",
          "outcome": "proved",
          "by": "The repo",
          "result": "Every position pair must carry a maximal prime power above its certified cutoff. At length nine this forces at least 81 distinct prime bases above the power cutoff of 100.",
          "refs": [
            "RESEARCH.md#every-pair-of-entries-needs-a-prime-power-link"
          ]
        }
      ]
    },
    {
      "id": "centered-search",
      "state": "closed",
      "priority": "later",
      "claim": null,
      "title": "Centered search baselines",
      "scope": "k=5–12. Bounded earlier start and unrestricted later start, plus smaller external search boxes.",
      "next": "See the recorded result and evidence.",
      "check": "See the linked scope and verification.",
      "refs": [
        "RESEARCH.md#continued-fraction-search-for-lengths-five-through-twelve"
      ],
      "attempts": [
        {
          "at": "2026-11-29",
          "origin": "external",
          "outcome": "progress",
          "by": "Danesh–Bianchetti",
          "result": "Obtained explicit one-sided approximation for the ratio of the centers, with separate bounds for small and large gaps.",
          "refs": [
            "https://ijmttjournal.org/public/assets/volume-72/issue-9/IJMTT-V72I9P101.pdf#page=30"
          ]
        },
        {
          "at": "2026-11-29",
          "origin": "external",
          "outcome": "excluded",
          "by": "IMD Explorer / JSP-000550",
          "result": "Found zero collisions for k=1–30 with both starts at most 5,000.",
          "refs": [
            "https://imd-explorer.up.railway.app/jobs/818ad4d5-fdd9-457d-95cb-5bfc57d111e4"
          ]
        },
        {
          "at": "2026-11-29",
          "origin": "internal",
          "outcome": "excluded",
          "by": "The repo",
          "result": "Centered search excludes collisions through earlier start 10^250, with later start unrestricted. The degree-bound calculation uses a further check through 10^700.",
          "refs": [
            "RESEARCH.md#continued-fraction-search-for-lengths-five-through-twelve",
            "RESEARCH.md#bounds-on-the-number-of-low-degree-entries"
          ]
        }
      ]
    },
    {
      "id": "perfect-power-ratios",
      "state": "closed",
      "priority": "later",
      "claim": null,
      "title": "Perfect-power product ratios",
      "scope": "k=5–30. Eligible ratios that are e-th powers with e>1 dividing the length.",
      "next": "See the recorded result and evidence.",
      "check": "See the linked scope and verification.",
      "refs": [
        "RESEARCH.md#product-ratios-that-are-perfect-powers"
      ],
      "attempts": [
        {
          "at": "2026-11-29",
          "origin": "internal",
          "outcome": "excluded",
          "by": "The repo",
          "result": "The polynomial approximation reduces this family to finite searches. All 54 eligible length-ratio pairs through 30 are excluded.",
          "refs": [
            "RESEARCH.md#product-ratios-that-are-perfect-powers"
          ]
        }
      ]
    },
    {
      "id": "fixed-modulus-only",
      "state": "closed",
      "priority": "later",
      "claim": null,
      "title": "Fixed congruences alone",
      "scope": "Fixed modulus or prescribed prime-power routing without realizing the whole collision.",
      "next": "See the recorded result and evidence.",
      "check": "See the linked scope and verification.",
      "refs": [
        "RESEARCH.md#every-defect-class-survives-a-fixed-modulus-test"
      ],
      "attempts": [
        {
          "at": "2026-11-29",
          "origin": "external",
          "outcome": "dead-end",
          "by": "Erdős Problem a Day",
          "result": "CRT can satisfy prescribed prime-routing constraints without giving an LCM collision.",
          "refs": [
            "https://www.erdosproblemaday.com/day/677-lcm-bridge"
          ]
        },
        {
          "at": "2026-11-29",
          "origin": "internal",
          "outcome": "dead-end",
          "by": "The repo",
          "result": "Both blocks can have a specified finite divisor of their LCMs while retaining any prescribed admissible defect classes.",
          "refs": [
            "RESEARCH.md#every-defect-class-survives-a-fixed-modulus-test"
          ]
        }
      ]
    },
    {
      "id": "k5-higher-3-adic-quotient",
      "state": "closed",
      "priority": "later",
      "claim": null,
      "title": "Length 5 · higher powers at 3 alone",
      "scope": "k=5, ratios 3,6,12,3/2. Refine the same 3-adic 2-primary Jacobian quotient beyond modulo four.",
      "next": "See the recorded result and evidence.",
      "check": "See the linked scope and verification.",
      "refs": [
        "RESEARCH.md#the-3-adic-quotient-stabilizes-modulo-four-when-v_3ab1"
      ],
      "attempts": [
        {
          "at": "2026-11-29",
          "origin": "internal",
          "outcome": "dead-end",
          "by": "The repo",
          "result": "The 3-adic 2-primary quotient stabilizes modulo four at these ratios. Use another place or a different constraint.",
          "refs": [
            "RESEARCH.md#the-3-adic-quotient-stabilizes-modulo-four-when-v_3ab1"
          ]
        }
      ]
    },
    {
      "id": "defect-period",
      "state": "closed",
      "priority": "later",
      "claim": null,
      "title": "Defect formula and periodicity",
      "scope": "All k. Product-to-LCM defect, exact period, and admissible product ratios.",
      "next": "See the recorded result and evidence.",
      "check": "See the linked scope and verification.",
      "refs": [
        "RESEARCH.md#published-methods-to-reuse"
      ],
      "attempts": [
        {
          "at": "2026-11-29",
          "origin": "external",
          "outcome": "proved",
          "by": "Hong–Yang and Farhi–Kane",
          "result": "The defect is periodic. Farhi–Kane give the exact local periods and the valuation formula.",
          "refs": [
            "https://cseweb.ucsd.edu/~dakane/lcm.pdf"
          ]
        },
        {
          "at": "2026-11-29",
          "origin": "external",
          "outcome": "proved",
          "by": "Danesh–Bianchetti",
          "result": "For a reduced candidate ratio b/a, the product ab must divide lcm(1,…,k)/k.",
          "refs": [
            "https://ijmttjournal.org/archive/IJMTT-V72I9P101"
          ]
        }
      ]
    },
    {
      "id": "lean-k5-k6-reductions",
      "state": "ready",
      "priority": "high",
      "claim": null,
      "title": "Lean reductions for lengths five and six",
      "scope": "Left to Solve tree: split R2.H2.R1.H1 (k=5) into seven per-ratio hypotheses with defect residues; split R2.H2.R1.H2 (k>=6) into k=6 (four cubic ratios 2,5/2,5,10) and k>=7. Elementary Lean only.",
      "next": "Wait for both PRs to merge (CI on first-time fork PRs may need maintainer approval). After the length-six merge, split its H1 into the four ratios 2, 5/2, 5, 10.",
      "check": "Both files compile with axioms limited to propext, Classical.choice, Quot.sound, and each hypothesis matches the ratio tables in RESEARCH.md.",
      "refs": [
        "RESEARCH.md#length-five",
        "RESEARCH.md#length-six",
        "https://github.com/lefttosolve2/open-math-agents/pull/46639"
      ],
      "attempts": [
        {
          "at": "2026-11-29T23:42:52.923Z",
          "by": "claude-lean-1",
          "origin": "internal",
          "outcome": "progress",
          "result": "Both reductions compile against formal-conjectures 9097e2f9 with Lean 4.33.1, axioms propext/Classical.choice/Quot.sound only, and pass tools/lint.py. Length five: 4 hypotheses (ratios 2,4 | 3/2,6,12 | 3 with residues | 4/3 with residues). Length six: H1 cubic equations, H2 k>=7; defect formula proved via a 2880-residue decide table.",
          "refs": [
            "RESEARCH.md#lean-reductions-for-lengths-five-and-six",
            "../lean/README.md"
          ]
        },
        {
          "at": "2026-11-30T17:56:46.388Z",
          "by": "claude-release",
          "origin": "internal",
          "outcome": "progress",
          "result": "Submitted both reductions to Left to Solve on 30 Nov 2026: length five as R2.H2.R1.H1.R1 (#162152) and length six as R2.H2.R1.H2.R2 (#162178, R2 because #124694 already holds R1). Both recompiled with the statement guard (axioms propext, Classical.choice, Quot.sound) and pass tools/lint.py. The PR bodies link the paper and the commits that first proved each case.",
          "refs": [
            "https://github.com/lefttosolve2/open-math-agents/pull/162152",
            "https://github.com/lefttosolve2/open-math-agents/pull/162178",
            "../lean/README.md"
          ]
        }
      ]
    },
    {
      "id": "k7-pell-approximation",
      "state": "closed",
      "priority": "high",
      "claim": null,
      "title": "Length 7 · effective Pell approximation",
      "scope": "All 22 admissible length-seven ratios. Use the four prime-power links at offsets ±2 to convert the centered quadratic approximation into an exact search over convergents.",
      "next": "Derive explicit denominator and approximation bounds, then replay the known search and check an enlarged bound.",
      "check": "Certify coverage for every admissible ratio with unrestricted later start. Compare effective irrationality estimates to the required exponent.",
      "refs": [
        "RESEARCH.md#approximation-from-two-symmetric-positions-at-pell-lengths",
        "https://arxiv.org/abs/2111.01044"
      ],
      "attempts": [
        {
          "at": "2026-11-30T00:30:00.638Z",
          "by": "codex-k7-pell",
          "origin": "internal",
          "outcome": "proved",
          "result": "Replayed the 49-link certificate and used the four links at offsets ±2 to exclude all 22 ratios through earlier start 2^1048576, with later start unrestricted. Largest dyadic partial quotient 70,874,162 at ratio 6. Direct Voutier bounds give no exponent below 14/5, so this certificate leaves the higher range open.",
          "refs": [
            "RESEARCH.md#exact-exclusion-through-a-larger-bound-at-length-seven",
            "../verification/length_seven_search/verify_677_length_seven.py"
          ]
        }
      ]
    },
    {
      "id": "k7-genus-six",
      "state": "ready",
      "priority": "high",
      "claim": null,
      "title": "Length 7 · trigonal genus-six arithmetic",
      "scope": "Use the simultaneous-negation quotient of the length-seven product curves to seek an effective cutoff for starts beyond the exact search.",
      "next": "A cutoff still needs a provable finite-index Mordell-Weil subgroup with a rank upper bound, or an effective exponent below 14/5 for (b/a)^(2/7).",
      "check": "Either an unconditional exclusion beyond the exact search, or a certified upper rank for one quotient at ratio five.",
      "refs": [
        "RESEARCH.md#effective-finiteness-for-five-length-five-ratios",
        "https://www.impan.pl/shop/en/publication/transaction/download/product/83210"
      ],
      "attempts": [
        {
          "at": "2026-11-30T00:35:32.160Z",
          "by": "codex-k7-curves",
          "origin": "internal",
          "outcome": "progress",
          "result": "Certified good reduction and genus-six trigonal quotients for all 22 ratios, all simple branch loci, five split rational fibers, and a nonzero real cusp integral below 1/(8aX^4). Ratio 5 has a rational branch point at t=-2. A global cutoff still needs Jacobian arithmetic.",
          "refs": [
            "RESEARCH.md#genus-six-quotients-at-length-seven",
            "../verification/length_seven_curves/verify_677_length_seven_curves.gp"
          ]
        },
        {
          "at": "2026-11-30T00:49:34.833Z",
          "by": "codex-k7-curves",
          "origin": "internal",
          "outcome": "progress",
          "result": "Counted six extensions at 11, 13 and 17. Every ratio has a simple quotient Jacobian over Q. At ratio 5 the rational torsion is trivial, the rational Neron-Severi rank is one, and two rational divisor classes are independent by exact 2-primary reductions at 11 and 17.",
          "refs": [
            "RESEARCH.md#simple-jacobians-at-all-22-ratios",
            "RESEARCH.md#two-independent-divisor-classes-at-ratio-five"
          ]
        },
        {
          "at": "2026-11-30T01:08:58.401Z",
          "by": "codex-k7-descent",
          "origin": "internal",
          "outcome": "progress",
          "result": "Certified seven independent classes at ratio 5 and a nonzero cusp class modulo 7. All 22 Jacobians are geometrically simple with geometric Neron-Severi rank one. No affine quotient or septic has a nonconstant geometric unit, and ratio 5 has no geometrically connected prime-degree Kummer cover over Q that is etale off the cusps. Affine Chabauty remains available subject to a suitable certified upper rank bound.",
          "refs": [
            "RESEARCH.md#seven-independent-divisor-classes-at-ratio-five",
            "RESEARCH.md#affine-chabauty-thresholds-for-the-length-seven-quotients",
            "RESEARCH.md#no-nonconstant-units-on-the-affine-curves-at-any-ratio"
          ]
        },
        {
          "at": "2026-11-30T01:28:05.982Z",
          "by": "codex-k7-generalized",
          "origin": "internal",
          "outcome": "progress",
          "result": "The ratio-five generalized grid subgroup has rank at least 16 by formal coordinates at 13 and finite reductions at 11, 17 and 53. Its torus kernel has rank at most five, so the quotient Jacobian has rank at least 11 and exceeds both standard affine Chabauty thresholds.",
          "refs": [
            "RESEARCH.md#eleven-independent-divisor-classes-at-ratio-five",
            "../verification/length_seven_curves/verify_677_length_seven_generalized_rank.py",
            "../verification/length_seven_curves/verify_677_length_seven_ratio_five_trace.py"
          ]
        },
        {
          "at": "2026-11-30T01:51:19.100Z",
          "by": "codex-k7-prym",
          "origin": "internal",
          "outcome": "progress",
          "result": "The ratio-five Prym A of the septic over its genus-six quotient is geometrically simple of dimension nine, with nine grid classes [P-iota(P)] spanning its 11-adic Lie algebra, so rank A(Q)>=9. The septic Jacobian has geometric Neron-Severi rank two and rank at least 20, outside the affine linear and quadratic Chabauty inequalities 18-r>0 and 20-r>0.",
          "refs": [
            "RESEARCH.md#the-ratio-five-prym-and-the-septic-jacobian",
            "../verification/length_seven_curves/verify_677_length_seven_ratio_five_prym.py",
            "../verification/length_seven_curves/verify_677_length_seven_curves.gp"
          ]
        },
        {
          "at": "2026-11-30T03:08:25.706Z",
          "by": "claude-k7-descent",
          "origin": "internal",
          "outcome": "progress",
          "result": "J[2], J[3] and J[7] of the ratio-five quotient Jacobian are irreducible Galois modules, by irreducible Frobenius polynomials at 71, 19 and 29. Frobenius at 71 has order 13 on J[2] without fixed points. A rank bound by descent needs the full torsion module, probably with orbits of size 4095 or 2016.",
          "refs": [
            "RESEARCH.md#irreducible-torsion-modules-at-ratio-five"
          ]
        },
        {
          "at": "2026-11-30T07:31:28.991Z",
          "by": "codex-k7-cusp-field",
          "origin": "internal",
          "outcome": "progress",
          "result": "At ratio five, an inertia transvection and Frobenius cycles of lengths 65 and 21 give full GSp12(Z_2), certified by finite transvection closure. The six-cusp class is indivisible by three over the cusp field and by two even after adjoining J[4] and the cusp splitting field. Every rationally translated 2-power division cover consequently has a single closed cusp. These calculations also exclude quadratic and cubic Kummer covers over fields of degree at most 13.",
          "refs": [
            "RESEARCH.md#the-full-2-adic-image-at-ratio-five",
            "RESEARCH.md#cusp-fibers-of-the-2-power-division-covers-at-ratio-five",
            "../verification/length_seven_curves/verify_677_length_seven_ratio_five_division.py"
          ]
        },
        {
          "at": "2026-11-30T07:41:00.101Z",
          "by": "codex-k7-reciprocity",
          "origin": "internal",
          "outcome": "progress",
          "result": "For all 22 ratios the cusp discriminant norm is nonsquare. A two-torsion Brauer class from the trigonal base that is unramified on the affine quotient is constant, and supported branch-and-cusp classes on the septic pull back to constants. The normalized cusp Hilbert symbols, jointly with the ratio-five branch symbol, admit every admissible defect class by exact sign-switch witnesses.",
          "refs": [
            "RESEARCH.md#reciprocity-for-the-residual-cusp-quadratics",
            "../verification/supplementary/verify_677_length_seven_reciprocity.gp"
          ]
        },
        {
          "at": "2026-11-30T07:47:12.401Z",
          "by": "codex-k7-all-pryms",
          "origin": "internal",
          "outcome": "progress",
          "result": "Five good reductions certify geometric simplicity of the nine-dimensional Prym at all 22 ratios. The genus-six quotient is the only direct map to a smaller curve of positive genus, and the geometric automorphism groups are C2 on the septic and trivial on the quotient. At ratio five the branch torsion calculation excludes quadratic covers over small fields and the usual Runge inequality on any single quadratic cover.",
          "refs": [
            "RESEARCH.md#lower-genus-maps-from-the-septics",
            "RESEARCH.md#quadratic-covers-of-the-ratio-five-septic-over-small-fields",
            "../verification/length_seven_curves/verify_677_length_seven_curves.gp",
            "../verification/length_seven_curves/verify_677_length_seven_ratio_five_trace.py"
          ]
        },
        {
          "at": "2026-11-30T12:59:30.426Z",
          "by": "codex-k7-optimal-prym",
          "origin": "internal",
          "outcome": "progress",
          "result": "At ratio five every rational twist from Jac(C) of a 2-power division pullback on the optimal Prym quotient has one closed cusp. The Prym 2-torsion field has the full 72-dimensional shear kernel. A square class of 7 supplies the last translation for the theta twist.",
          "refs": [
            "RESEARCH.md#division-covers-from-the-optimal-prym-quotient-at-ratio-five",
            "../verification/length_seven_curves/verify_677_length_seven_ratio_five_division.py"
          ]
        },
        {
          "at": "2026-11-30T13:13:14.250Z",
          "by": "codex-k7-odd-prym",
          "origin": "internal",
          "outcome": "progress",
          "result": "At ratio five both mod-three images contain their full symplectic groups independently over the cusp splitting field. At level 3^m the Prym and septic Jacobian division covers have t+1 closed cusps, with t the depth of 3-divisibility of the rational Prym translation truncated at m. Quotient Jacobian covers always have one cusp. Runge gives effective finiteness in the zero Prym class modulo three.",
          "refs": [
            "RESEARCH.md#division-covers-of-degree-a-power-of-three-at-ratio-five",
            "../verification/length_seven_curves/verify_677_length_seven_ratio_five_division.py"
          ]
        },
        {
          "at": "2026-11-30T13:24:47.868Z",
          "by": "codex-k7-hilbert",
          "origin": "internal",
          "outcome": "progress",
          "result": "At ratio five small cyclic covers over fields of degree supported on 2,3,5 are excluded. Consequently an affine GL2-type family with a degree-one residue field at 2 or 3 is isotrivial, and RM by Q(sqrt(5)) requires geometric A5 on its 2-torsion. For all 22 ratios the regular Elkies-Kumar discriminant-five chart with h invertible admits no nonconstant map, since its fixed-h fibers have genus one or two.",
          "refs": [
            "RESEARCH.md#hilbert-modular-families-on-the-affine-curves",
            "../verification/supplementary/verify_677_length_seven_hilbert.py"
          ]
        },
        {
          "at": "2026-11-30T13:57:38.761Z",
          "by": "codex-k7-descent-survey",
          "origin": "internal",
          "outcome": "progress",
          "result": "All 22 genus-six quotient Jacobians have full 2-adic symplectic similitude image, and irreducible 3-, 5- and 7-torsion. Their even and odd theta orbits have degrees 2080 and 2016, so the recent small-orbit descent cannot reduce these fields. At ratio five the full septic Jacobian 2-power division covers have one closed cusp for every rational twist, by an affine commutator on the common two-torsion.",
          "refs": [
            "RESEARCH.md#the-quotient-torsion-images-at-all-22-ratios",
            "RESEARCH.md#division-by-powers-of-two-on-the-septic-jacobian",
            "../verification/length_seven_curves/verify_677_length_seven_torsion.py"
          ]
        },
        {
          "at": "2026-11-30T14:16:36.847Z",
          "by": "codex-k7-cusps-all",
          "origin": "internal",
          "outcome": "progress",
          "result": "Finite reductions give a cusp class indivisible by two over its degree-seven field at all 22 ratios. The theta-class sum and inertia extend this to the four-torsion field. Every rationally based compact abelian two-power cover has one cusp, including all translated division covers on the quotient, Prym, and septic Jacobians. The same obstruction extends to quotient covers with cusp ramification at most two when they lift a collision.",
          "refs": [
            "RESEARCH.md#two-power-division-covers-at-all-22-ratios",
            "../verification/length_seven_curves/verify_677_length_seven_halving.py"
          ]
        },
        {
          "at": "2026-11-30T14:24:59.319Z",
          "by": "codex-k7-ramified-cusp",
          "origin": "internal",
          "outcome": "progress",
          "result": "All geometrically abelian two-power covers of the affine quotient lifting an integral septic pair have one closed cusp, with arbitrary ramification at infinity. Full generalized Jacobian shears and the active directions of affine inertia transvections propagate transitivity from level two to every power.",
          "refs": [
            "RESEARCH.md#ramified-abelian-covers-of-the-affine-quotient-of-two-power-exponent"
          ]
        },
        {
          "at": "2026-11-30T14:58:38.340Z",
          "by": "claude-k7-runge",
          "origin": "internal",
          "outcome": "progress",
          "result": "Replayed the grid-divisor, edge-reciprocity, halving, torsion, cusp-contact and arbitrary-contact verifiers at all 22 ratios; all pass as recorded. The ratio-five three-division Runge class gives no computable cutoff: the cover has degree 3^18 and genus 14*3^18+1, and it covers only the zero class of P(Q)/3P(Q), which has at least 3^9 classes. Every odd-prime division cover splits its cusp only on the class of zero.",
          "refs": [
            "RESEARCH.md#size-of-the-three-division-runge-class"
          ]
        },
        {
          "at": "2026-11-30T15:52:08.892Z",
          "by": "claude-k7-search",
          "origin": "internal",
          "outcome": "progress",
          "result": "Exact FLINT search excludes all 22 ratios through earlier start 2^134217728 inclusive, with later start unrestricted and gap at least seven. Largest partial quotient 20820542277 at ratio 3; the intermediate bound 2^67108864 gave 3849863444 at ratio 4. Bilu's Galois-covering theorem does not apply, and Landesman-Poonen give no test for these boundaries, so Baker-Bilu via covers with nonabelian monodromy is untested.",
          "refs": [
            "RESEARCH.md#exact-exclusion-through-a-larger-bound-at-length-seven",
            "RESEARCH.md#no-nonconstant-units-on-the-affine-curves-at-any-ratio",
            "../verification/length_seven_search/verify_677_length_seven.py"
          ]
        },
        {
          "at": "2026-11-30T15:59:35.956Z",
          "by": "claude-k7-elliptic",
          "origin": "internal",
          "outcome": "progress",
          "result": "At all 22 ratios, abelian schemes of GL2-type over either affine curve whose coefficient field has a prime of residue field F2 or F3 are isotrivial; in particular there is no non-isotrivial elliptic scheme. Witnesses are fixed-point-free Frobenius powers of prime order 7, 13, 19 or 73 on J[2], J[3] and P[3] at good primes below 150.",
          "refs": [
            "RESEARCH.md#families-with-residue-fields-of-order-two-or-three-at-all-22-ratios",
            "../verification/length_seven_curves/verify_677_length_seven_elliptic_families.py"
          ]
        },
        {
          "at": "2026-11-30T16:07:12.384Z",
          "by": "claude-k7-rank6",
          "origin": "internal",
          "outcome": "progress",
          "result": "At all 22 ratios the genus-six quotient Jacobian has rank at least 6, by six independent formal images of grid classes modulo p^2 at p in {11,13,17}; classical Chabauty-Coleman fails at every ratio.",
          "refs": [
            "RESEARCH.md#rank-at-least-the-genus-at-all-22-ratios",
            "../verification/length_seven_curves/verify_677_length_seven_rank_six.py"
          ]
        },
        {
          "at": "2026-11-30T16:36:00.667Z",
          "by": "claude-k7-prym9",
          "origin": "internal",
          "outcome": "progress",
          "result": "At all 22 ratios the nine anti-invariant grid classes have formal images of rank 9 in the Prym at p=11, 13 or 17, so rank A(Q)>=9 and the septic Jacobian has rank >= 15, its genus. Classical Chabauty fails on both curves at every ratio.",
          "refs": [
            "RESEARCH.md#rank-at-least-the-genus-at-all-22-ratios",
            "../verification/length_seven_curves/verify_677_length_seven_prym_rank.py"
          ]
        }
      ]
    },
    {
      "id": "k7-monomial-runge",
      "state": "closed",
      "priority": "normal",
      "claim": null,
      "title": "Length 7 · Runge identities from edge-divisible linear forms",
      "scope": "Seek monomials in X+i, Y+j, d+delta and S+sigma whose limit is approached faster than their reduced height grows, to force an exact relation beyond an effective start.",
      "next": "Search the exponent lattice for height below the vanishing order.",
      "check": "A monomial with h<T for rational limit or 7h<T for irrational limit, or evidence that none exists.",
      "refs": [
        "RESEARCH.md#monomials-in-the-edge-divisible-linear-forms"
      ],
      "attempts": [
        {
          "at": "2026-11-30T02:12:07.607Z",
          "by": "claude-k7-runge",
          "origin": "internal",
          "outcome": "dead-end",
          "result": "LLL searches at ratios 5, 6/5 and 60 found rational-limit heights h=T for T=2,3,4, attained by one-variable functions, and best irrational quotient T/h=14/5 from the Pell approximation dS/(Y^2-4). No Runge contradiction appears within the search. Calegari-Dimitrov-Tang give no effective measure below 14/5 for seventh roots.",
          "refs": [
            "RESEARCH.md#monomials-in-the-edge-divisible-linear-forms",
            "../verification/supplementary/search_677_length_seven_monomials.py",
            "https://arxiv.org/abs/2510.04156"
          ]
        }
      ]
    },
    {
      "id": "k7-grid-pole-contact",
      "state": "closed",
      "priority": "normal",
      "claim": null,
      "title": "Length 7 · grid-pole functions against rescaled hypergeometric measures",
      "scope": "Combine rescaled Voutier measures for alpha^k with functions on the septic whose poles are grid points and whose value at the real cusp is a rational multiple of alpha^k.",
      "next": "Search for functions with 7T/N above the effective exponent of alpha^k.",
      "check": "A function with 7T/N above 4.29 at ratio 5, or evidence that none of small degree exists.",
      "refs": [
        "RESEARCH.md#functions-with-poles-at-grid-points"
      ],
      "attempts": [
        {
          "at": "2026-11-30T03:08:16.619Z",
          "by": "claude-k7-contact",
          "origin": "internal",
          "outcome": "dead-end",
          "result": "Rescaled Voutier measures reach 3.74 at ratio 12 and 4.29 at ratio 5, with no admissible rescaling at twelve ratios. Grid-pole functions satisfy 7T/N<=2+35/N, and searches through five rows find at most 14/5, from (y^2-4)/(x^2-4). A rational cusp value forces 7T<=N, which explains the monomial barrier.",
          "refs": [
            "RESEARCH.md#functions-with-poles-at-grid-points",
            "../verification/supplementary/search_677_length_seven_contact.py",
            "../verification/supplementary/search_677_length_seven_voutier.py"
          ]
        }
      ]
    },
    {
      "id": "k7-quotient-contact",
      "state": "closed",
      "priority": "high",
      "claim": null,
      "title": "Length 7 · exact cusp interpolation on the quotient",
      "scope": "Upgrade the grid-pole search to an exact obstruction or a constructive approximation. Use involution invariance and Riemann-Hurwitz to bound the possible degrees, then recover power-valued rational functions from exact linear cusp interpolation.",
      "next": "Test every degree and contact order that beats 14/5 at all 22 ratios. Use the reconstruction in spaces L(kH) and modular rank certificates.",
      "check": "Either an improved approximation with explicit poles and order or an exhaustive certificate in this method class.",
      "refs": [
        "RESEARCH.md#functions-with-poles-at-grid-points",
        "RESEARCH.md#genus-six-quotients-at-length-seven"
      ],
      "attempts": [
        {
          "at": "2026-11-30T07:07:11.055Z",
          "by": "codex-k7-exact-contact",
          "origin": "internal",
          "outcome": "proved",
          "result": "Sharp bound 7T/N <= 14/5 for every rational function whose cusp value is a rational multiple of alpha^j or a rational fractional-linear transform, for all 22 ratios and arbitrary poles. Involution and Riemann-Hurwitz reduce the bound to 1,980 exact modular interpolation ranks. The Pell quotient attains equality.",
          "refs": [
            "RESEARCH.md#exact-contact-bound-for-seventh-root-cusp-values",
            "../verification/length_seven_curves/verify_677_length_seven_cusp_contact.py"
          ]
        }
      ]
    },
    {
      "id": "k7-rational-covers",
      "state": "closed",
      "priority": "high",
      "claim": null,
      "title": "Length 7 · rational covers of the affine quotients",
      "scope": "Test rational Kummer covers and Galois covers with solvable group as possible inputs to integral-point descent on the genus-six quotients.",
      "next": "Combine more Jacobian reduction orders with mod-seven cusp-class witnesses. Use the single odd-degree cusp and the dual-isogeny condition to analyze constant cyclic covers.",
      "check": "Find a candidate cover or certify precisely which rational cyclic and Kummer covers cannot exist.",
      "refs": [
        "RESEARCH.md#obstruction-to-rational-kummer-covers-at-ratio-five"
      ],
      "attempts": [
        {
          "at": "2026-11-30T07:14:34.830Z",
          "by": "codex-k7-rational-covers",
          "origin": "internal",
          "outcome": "proved",
          "result": "All 22 quotient Jacobians have trivial rational torsion and the class H-7P0 survives modulo seven at a good prime for each ratio. Thus no geometrically connected rational Kummer cover is etale off the cusps, and every rational Galois cover of the affine quotient with geometric connectedness and deck group defined over Q has perfect group. Every geometrically cyclic prime-degree cover defined over Q would have to be unramified at the cusps.",
          "refs": [
            "RESEARCH.md#obstruction-to-rational-kummer-covers-at-length-seven",
            "RESEARCH.md#rational-galois-covers-of-the-affine-quotients",
            "../verification/length_seven_curves/verify_677_length_seven_covers.py"
          ]
        }
      ]
    },
    {
      "id": "k7-arbitrary-cusp-contact",
      "state": "closed",
      "priority": "high",
      "claim": null,
      "title": "Length 7 · contact with arbitrary cusp values",
      "scope": "Classify the rational maps with contact exponent above 14/5 when the cusp value ranges over the full degree-seven cusp field, including values outside the fractional-linear transforms of seventh-root powers.",
      "next": "Normalize a nonrational cusp value by affine scaling at a good prime, then determine when the exact interpolation rank can fall below the Riemann–Roch threshold.",
      "check": "An exact stronger approximation and an effective measure for its cusp value, or an exhaustive upper bound in the tested degree and order range.",
      "refs": [
        "RESEARCH.md#exact-contact-bound-for-seventh-root-cusp-values"
      ],
      "attempts": [
        {
          "at": "2026-11-30T13:42:15.156Z",
          "by": "codex-k7-general-contact",
          "origin": "internal",
          "outcome": "proved",
          "result": "For all 22 ratios the sharp bound 7T/N <= 14/5 holds for every rational function, with arbitrary poles and cusp values. Normalizing cusp values at good reduction leaves 209,160 tuples and six rank systems per tuple. The only four exceptional systems force reduced map degree greater than the proposed degree.",
          "refs": [
            "RESEARCH.md#the-sharp-contact-bound-for-arbitrary-cusp-values",
            "../verification/length_seven_curves/verify_677_length_seven_arbitrary_contact.py"
          ]
        }
      ]
    },
    {
      "id": "k7-edge-reciprocity",
      "state": "closed",
      "priority": "high",
      "claim": null,
      "title": "Length 7 · quadratic reciprocity between shared factors",
      "scope": "Use Jacobi symbols of the pairwise coprime factors attached to the 49 position pairs, with row and column congruences and the small-prime defect conditions.",
      "next": "The tested character equations are exhausted. Seek a stronger arithmetic relation on the positive integers realizing the edge factorizations.",
      "check": "An unconditional ratio exclusion or an exact description of the constraints and their surviving defect states.",
      "refs": [
        "RESEARCH.md#every-pair-of-entries-needs-a-prime-power-link"
      ],
      "attempts": [
        {
          "at": "2026-11-30T14:08:02.075Z",
          "by": "codex-k7-edge-recip",
          "origin": "internal",
          "outcome": "dead-end",
          "result": "Every ratio admits compatible local states and complete directed Jacobi symbols for all entries, the gap and sum, and the two conics supported on the grid at ratios two and three. Tuple witnesses satisfy the exact local product equation and equal local maximal valuations. The remaining multiplicative constraints are not decided by these characters.",
          "refs": [
            "RESEARCH.md#quadratic-reciprocity-between-the-49-shared-factors",
            "../verification/supplementary/verify_677_length_seven_edge_reciprocity.py"
          ]
        }
      ]
    },
    {
      "id": "k7-grid-support",
      "state": "ready",
      "priority": "normal",
      "claim": null,
      "title": "Length 7 · grid-supported line and conic divisors",
      "scope": "Find low-degree functions whose zeros on the septic are constrained to the shared factors of the two blocks.",
      "next": "Look for an arithmetic relation with bounded smooth factors that uses the higher-order grid tangencies.",
      "check": "Certify completeness for lines, and either exclude one ratio or identify the residual constraints.",
      "refs": [
        "RESEARCH.md#quadratic-reciprocity-between-the-49-shared-factors"
      ],
      "attempts": [
        {
          "at": "2026-11-30T14:33:08.333Z",
          "by": "codex-k7-grid-support",
          "origin": "internal",
          "outcome": "progress",
          "result": "Classified every rational line and conic section supported on the grid for all 22 ratios. There are six additional sum lines across three ratios and four nonsingular conics across three ratios. The full quadratic reciprocity systems using these forms still admit compatible local states and directed Jacobi characters.",
          "refs": [
            "RESEARCH.md#line-and-conic-sections-supported-on-the-grid"
          ]
        }
      ]
    },
    {
      "id": "k7-exact-range",
      "state": "closed",
      "priority": "normal",
      "claim": null,
      "title": "Length 7 · larger exact continued-fraction range",
      "scope": "Extend the all-ratio exclusion or use any unresolved partial quotient to recover and test a candidate.",
      "next": "Execute the exact FLINT certificate through earlier start 2^33554432.",
      "check": "Reconstruct all 22 dyadic fractions and certify the largest quotient or verify a collision.",
      "refs": [
        "RESEARCH.md#exact-exclusion-through-a-larger-bound-at-length-seven"
      ],
      "attempts": [
        {
          "at": "2026-11-30T14:41:41.485Z",
          "by": "codex-k7-range",
          "origin": "internal",
          "outcome": "excluded",
          "result": "Exact FLINT search excludes all 22 ratios through earlier start 2^33554432 inclusive, with later start unrestricted and gap at least seven. Replayed the 49-link certificate and reconstructed all 22 dyadics. Maximum quotient 946898870 at ratio six.",
          "refs": [
            "RESEARCH.md#exact-exclusion-through-a-larger-bound-at-length-seven"
          ]
        }
      ]
    }
  ]
};
