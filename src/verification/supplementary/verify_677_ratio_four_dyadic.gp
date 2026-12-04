\\ Load after verify_677_ratio_four_local.gp.
default(recover, 0); \\ A failed check stops gp with exit status 1.

read("verify_677_genus2_dyadic_arithmetic.gp");

ratio_four_root_seeds() = {
    [
        [15278,14827,58948,35608,43340,8557,47487,6212,39517,32133,16789,4562],
        [34586,31991,32312,30856,9936,28073,15059,64764,24545,64465,6721,24386],
        [62318,6360,53851,15809,32259,1108,27677,11987,58384,47406,21048,34805],
        [37454,26660,33835,10941,36595,59984,19517,8759,13864,44122,38024,41985],
        [58382,41157,48121,45019,16991,31331,28732,11589,21177,8065,34423,43013],
        [17710,10077,35077,58375,57487,2019,58136,27761,39121,417,14067,47857]
    ];
};

{four_classes_at_2=dy_collision_classes_2(four_sextic,ratio_four_root_seeds(),
    ratio_four_basis(four_sextic),ratio_four_parities(),4);
require(#four_classes_at_2==96,"unexpected dyadic restriction");
four_classes=setintersect(four_classes_at_2,four_classes_at_3);
counts=vector(3,i,#[c|c<-four_classes,sum(j=1,4,bittest(c[j],0)*2^(j-1))==[2,4,13][i]]);
require(counts==[16,24,16],"unexpected combined count");
print("Ratio four at 2: 96 modulo-four coefficient classes remain.");
print("Combined ratio-four restriction: 56 classes, with counts [16, 24, 16] at masks [2, 4, 13].");}
