\\ Load after verify_677_ratio_twelve_sieve.gp.
default(recover, 0); \\ A failed check stops gp with exit status 1.

ratio_twelve_lift_representatives(conditions,modulus) = {
    my(rank=6,old_modulus=8,identity=vector(#conditions,i,1));
    my(entries=List([[identity,vector(rank)]]),seen=Map());
    mapput(seen,identity,1);
    my(i=1);
    while(i<=#entries,
        my([cosets,coefficients]=entries[i]);
        for(j=1,rank,
            my(next_cosets=vector(#conditions,k,conditions[k][1][j][cosets[k],old_modulus+1]));
            if(mapisdefined(seen,next_cosets),next);
            my(next_coefficients=coefficients);
            next_coefficients[j]=(next_coefficients[j]+old_modulus)%modulus;
            mapput(seen,next_cosets,1);
            listput(entries,[next_cosets,next_coefficients]);
        );
        i++;
    );
    Vec(entries);
};

ratio_twelve_lift_count(conditions,classes,modulus) = {
    my(entries=ratio_twelve_lift_representatives(conditions,modulus));
    my(multiplicity=(modulus/8)^6/#entries);
    require(denominator(multiplicity)==1,"invalid quotient lift count");
    my(tests=vector(#conditions,k,
        my([transitions,allowed]=conditions[k],representatives=Map());
        for(j=1,#entries,
            my([cosets,coefficients]=entries[j]);
            if(!mapisdefined(representatives,cosets[k]),mapput(representatives,cosets[k],coefficients));
        );
        my(indices=Vec(representatives),found=vector(#allowed));
        for(j=1,#indices,
            my(coset=indices[j],coefficients=mapget(representatives,coset));
            found[coset]=vector(#allowed,i,allowed[ff_sieve_coefficient_coset(transitions,coefficients,i)]);
        );
        found;
    ));
    my(total=0,surviving=List());
    for(i=1,#classes,
        my(c=classes[i],count=0);
        my(offsets=apply(C->ff_sieve_coefficient_coset(C[1],c),conditions));
        for(j=1,#entries,
            my(cosets=entries[j][1],ok=1);
            for(k=1,#conditions,if(!tests[k][cosets[k]][offsets[k]],ok=0;break));
            count+=ok;
        );
        if(count,listput(surviving,c);total+=count*multiplicity);
    );
    [Vec(surviving),total,#entries];
};

{my(f=twelve_sextic,slopes=twelve_slopes,primes=[29,43,101,953]);
my(counts=vector(3),projections);
for(i=1,3,
    my(modulus=2^(i+3),conditions=apply(p->ff_sieve_integral_cosets(f,1,12,slopes,modulus,p),primes));
    my(control=[0,0,0,-1,0,1]%modulus);
    require(sum(j=1,#conditions,!conditions[j][2][ff_sieve_coefficient_coset(conditions[j][1],control)])==0,
        "the carry-compatible rational center control must pass at the good primes");
    my([kept,total,images]=ratio_twelve_lift_count(conditions,twelve_classes_8,modulus));
    require(#kept==960 && Set(apply(c->c%4,kept))==twelve_classes_4 && setsearch(Set(kept),control%8),
        "unexpected projection on the old ratio-twelve classes");
    if(i==1,projections=kept,require(kept==projections,"projection changed at a higher modulus"));
    counts[i]=total;
    if(modulus==64,twelve_good_conditions_64=conditions);
    print("Ratio twelve at ",primes," modulo ",modulus,": ",total,
        " lifts, 960 projections modulo eight, ",images," joint increment images.");
);
require(counts==[27840,527872,10371072],"unexpected ratio-twelve lift counts");
twelve_good_classes_8=projections;}
