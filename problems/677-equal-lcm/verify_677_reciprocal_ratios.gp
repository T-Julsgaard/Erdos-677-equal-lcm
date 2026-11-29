\\ Load after the genus-two rank and collision class verifiers.

read("verify_677_genus2_arithmetic.gp");
read("verify_677_genus2_reciprocal_3.gp");
read("verify_677_genus2_reduction.gp");

verify_reciprocal_classes(a,b,masks,entry,primes,counts) = {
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
    for(i=1,#primes,
        classes=jac_integral_class_sieve(f,a,b,ts,classes,4,primes[i]);
        require(#classes==counts[i+1],"unexpected good-prime restriction");
    );
    classes;
};

{six_classes=verify_reciprocal_classes(1,6,[0,8,17,25],certificates[4],[37],[128,96]);
three_halves_classes=verify_reciprocal_classes(2,3,[0,12],certificates[6],[13,19],[32,20,18]);
print("Ratio six at 3 and 37: 96 modulo-four coefficient classes remain.");
print("Ratio three-halves at 3, 13 and 19: 18 modulo-four coefficient classes remain.");}
