\\ Load after the genus-two rank and collision class verifiers.
default(recover, 0); \\ A failed check stops gp with exit status 1.

read("verify_677_genus2_arithmetic.gp");
read("verify_677_genus2_reciprocal_3.gp");
read("verify_677_genus2_reduction.gp");

verify_reciprocal_classes(a,b,masks,entry,primes,counts,control) = {
    require(entry[1..2]==[a,b],"wrong rank certificate");
    my(f=25*(a*x^3-b)^2-16*(a*x^5-b)*(a*x-b));
    for(X=0,2,for(Y=0,2,
        if(compatible_defects(a,b,3,X,Y),
            require(X==0 && Y,"wrong reciprocal-chart residues"));
    ));
    my(parities=jac_parities(masks,#entry[5]+1));
    my(classes=jac_reciprocal_classes_3(f,jac_collision_basis(f,entry),parities));
    require(#classes==counts[1],"unexpected number of 3-adic classes");
    my(ts=entry[5]/genus2_model(a,b)[1]);
    my([X,Y]=control);
    require(compatible_defects(a,b,2,X,Y) && compatible_defects(a,b,3,X,Y),"wrong overlap defects");
    require(Y-X==1 && lcm(vector(5,j,X+j-3))==lcm(vector(5,j,Y+j-3)),"wrong overlap control");
    for(i=1,#primes,
        classes=jac_integral_class_sieve(f,a,b,ts,classes,4,primes[i],[control]);
        require(#classes==counts[i+1],"unexpected good-prime restriction");
    );
    classes;
};

verify_reciprocal_lifts(a,b,entry,classes,primes,counts,control) = {
    my(f=25*(a*x^3-b)^2-16*(a*x^5-b)*(a*x-b));
    my(ts=entry[5]/genus2_model(a,b)[1], lifts=jac_lifts_mod_eight(classes,#entry[5]+1));
    for(i=1,#primes,
        lifts=jac_integral_class_sieve(f,a,b,ts,lifts,8,primes[i],[control]);
        require(#lifts==counts[i],"unexpected number of lifts modulo eight");
    );
    require(Set(apply(c->c%4,lifts))==Set(classes),"unexpected modulo-four projection");
};

{six_classes=verify_reciprocal_classes(1,6,[0,8,17,25],certificates[4],[37,47],[128,96,96],[3,4]);
three_halves_classes=verify_reciprocal_classes(2,3,[0,12],certificates[6],[13,19,89],[32,20,18,18],[12,13]);
print("Ratio six at 3, 37 and 47: 96 modulo-four coefficient classes remain.");
print("Ratio three-halves at 3, 13, 19 and 89: 18 modulo-four coefficient classes remain.");
verify_reciprocal_lifts(1,6,certificates[4],six_classes,[37,47],[2816,2464],[3,4]);
verify_reciprocal_lifts(2,3,certificates[6],three_halves_classes,[13,19,89],[576,544,544],[12,13]);
print("Modulo eight: 2464 lifts remain at ratio six and 544 at ratio three-halves.");}
