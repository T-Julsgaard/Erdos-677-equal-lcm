\\ Load after verify_677_ratio_four_dyadic.gp.

read("verify_677_genus2_reduction.gp");

{my(ts=certificates[3][5]/genus2_model(1,4)[1], controls=[[1,2],[1,-2]]);
for(i=1,#controls,
    my([X,Y]=controls[i], t=Y/X, z=2*(t^5-4)*X^2-5*(t^3-4));
    require(X*(X^2-1)*(X^2-4)==0 && Y*(Y^2-1)*(Y^2-4)==0,
        "expected zero products in the controls");
    require(z==[36,-12][i] && compatible_defects(1,4,2,X,Y) && compatible_defects(1,4,3,X,Y),
        "wrong local data for the zero-product controls");
);
my(lifts=jac_lifts_mod_eight(four_classes,5));
four_classes_8=jac_integral_class_sieve(four_sextic,1,4,ts,lifts,8,17,controls);
require(#lifts==1792 && #four_classes_8==1664 && Set(apply(c->c%4,four_classes_8))==four_classes,
    "unexpected restriction at 17");
print("Ratio four at 17: 1664 of 1792 lifts modulo eight survive, covering all 56 classes modulo four.");}
