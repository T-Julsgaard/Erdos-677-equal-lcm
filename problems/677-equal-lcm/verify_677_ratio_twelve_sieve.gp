\\ Load after verify_677_ratio_twelve_dyadic.gp.

read("verify_677_genus2_reduction.gp");

{twelve_slopes=certificates[5][5]/genus2_model(1,12)[1];
twelve_classes_4=jac_integral_class_sieve(twelve_sextic,1,12,twelve_slopes,twelve_classes,4,29);
require(#twelve_classes_4==24,"unexpected modulo-four count at 29");
twelve_binary_lifts=vector(64,j,jac_coefficient_bits(j-1,6));
twelve_lifts=concat(apply(c->apply(h->c+4*h,twelve_binary_lifts),twelve_classes_4));
twelve_classes_8=jac_integral_class_sieve(twelve_sextic,1,12,twelve_slopes,twelve_lifts,8,29);
require(#twelve_classes_8==1024 && #Set(apply(c->c%4,twelve_classes_8))==24,
    "unexpected modulo-eight count at 29");
print("Ratio twelve after reduction at 29: 24 classes modulo four and 1024 classes modulo eight.");}
