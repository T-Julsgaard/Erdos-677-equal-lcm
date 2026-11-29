\\ Load after verify_677_ratio_four_dyadic.gp.

read("verify_677_genus2_reduction.gp");

ratio_four_verify_index(f,ts,q,primes) = {
    my(rows=apply(p->ff_sieve_index_row(f,1,ts,q,p)~,primes));
    require(matrank(Mod(Mat(rows),q))==#ts+1,"the reductions do not certify the claimed index");
};

ratio_four_verify_fifth(f) = {
    my([g,base,G]=ratio_four_basis(f),r=Mod(y,subst(f,x,y)/9));
    my(l=subst(deriv(f,x),x,r));
    require(subst(f,x,1)==81,"wrong ordinate for the additional Jacobian generator");
    my(H=jac_add(g,jac_point_odd(1,9,r,l),jac_neg(base)));
    my(D=jac_neg(G[1]));
    for(i=2,#G,D=jac_add(g,D,G[i]));
    require(jac_mul(g,H,5)==D,"wrong fifth-division relation");
};

{four_slopes=certificates[3][5]/genus2_model(1,4)[1];
my(controls=[[1,2],[1,-2]]);
for(i=1,#controls,
    my([X,Y]=controls[i], t=Y/X, z=2*(t^5-4)*X^2-5*(t^3-4));
    require(X*(X^2-1)*(X^2-4)==0 && Y*(Y^2-1)*(Y^2-4)==0,
        "expected zero products in the controls");
    require(z==[36,-12][i] && compatible_defects(1,4,2,X,Y) && compatible_defects(1,4,3,X,Y),
        "wrong local data for the zero-product controls");
);
my(lifts=jac_lifts_mod_eight(four_classes,5));
four_classes_8=jac_integral_class_sieve(four_sextic,1,4,four_slopes,lifts,8,17,controls);
require(#lifts==1792 && #four_classes_8==1664 && Set(apply(c->c%4,four_classes_8))==four_classes,
    "unexpected restriction at 17");
print("Ratio four at 17: 1664 of 1792 lifts modulo eight survive, covering all 56 classes modulo four.");

four_classes_16=jac_double_coefficient_modulus(four_classes_8,8,5);
require(#four_classes_16==53248,"unexpected initial count modulo sixteen");
my(primes=[13,17,59,263],counts=[41472,37888,34688,32000]);
for(i=1,#primes,
    four_classes_16=jac_integral_class_sieve(four_sextic,1,4,four_slopes,four_classes_16,16,primes[i],controls);
    require(#four_classes_16==counts[i],"unexpected restriction modulo sixteen");
);
require(Set(apply(c->c%8,four_classes_16))==Set(four_classes_8),
    "unexpected projection modulo eight");
print("Ratio four modulo sixteen at ",primes,": ",counts," survivors, covering all 1664 classes modulo eight.");

ratio_four_verify_fifth(four_sextic);
four_extended_slopes=concat([1],four_slopes[2..#four_slopes]);
ratio_four_verify_index(four_sextic,four_extended_slopes,3,[17,29,41,47,67]);
ratio_four_verify_index(four_sextic,four_extended_slopes,5,[13,29,31,37,47]);
print("The enlarged rank-five subgroup has index coprime to 2, 3 and 5.");

my(t=14/11,z=10740/1331,A=t^5-4,B=5*(t^3-4));
require(1<t && t^5<4 && z^2==subst(four_sextic,x,t),"invalid positive-slope control");
require((B+z)/(2*A)==242/197 && (B-z)/(2*A)==121/9,"wrong recovered squares at the control");
require(Mod(z,16)==12 && Mod((t-1)/3,3)==2 && Mod(-z/3,3)==1,
    "the two ordinates should fail the dyadic or triadic condition, respectively");}
