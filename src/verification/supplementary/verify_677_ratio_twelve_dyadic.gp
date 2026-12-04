\\ Load after verify_677_ratio_twelve_local.gp.
default(recover, 0); \\ A failed check stops gp with exit status 1.

read("verify_677_genus2_dyadic_arithmetic.gp");

ratio_twelve_root_seeds() = {
    [
        [51894,38597,5680,27464,53256,37451,59017,28260,10531,14323,28259,43030],
        [17218,15697,19108,63512,34572,45383,55453,34012,52103,59615,14575,26246],
        [30954,20052,23257,52615,44577,60648,47535,29909,43336,60454,12456,5859],
        [19466,23616,55401,42435,16177,15588,38447,22329,40832,46386,20152,8719],
        [63098,36527,38799,45349,19125,16881,43648,27683,24811,25915,55385,35315],
        [35802,62119,54363,30769,28901,20657,18044,54415,24995,55451,245,11903]
    ];
};

{twelve_classes_at_2=dy_collision_classes_2(twelve_sextic,ratio_twelve_root_seeds(),
    ratio_twelve_basis(twelve_sextic),ratio_twelve_parities(),-4);
require(#twelve_classes_at_2==128,"unexpected dyadic restriction");
twelve_classes=setintersect(twelve_classes_at_2,twelve_classes_at_3);
require(#twelve_classes==32,"unexpected combined local restriction");
print("Ratio twelve at 2: 128 modulo-four coefficient classes remain.");
print("Combined ratio-twelve restriction at 2 and 3: 32 classes.");}
