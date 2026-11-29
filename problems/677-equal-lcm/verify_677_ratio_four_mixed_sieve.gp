\\ Load after verify_677_ratio_four_sieve.gp.

ratio_four_control_coefficients(f) = {
    my([g,base,old]=ratio_four_basis(f),r=Mod(y,subst(f,x,y)/9));
    my(l=subst(deriv(f,x),x,r),H=jac_add(g,jac_point_odd(1,9,r,l),jac_neg(base)));
    my(G=concat([H],old[2..5]));
    my(points=[[2,36],[-2,-12]],coefficients=[[4,-1,0,2,-1],[2,0,1,4,-2]]);
    for(i=1,#points,
        my([t,z]=points[i],P=jac_add(g,jac_point_odd(t,z,r,l),jac_neg(base)),D=[1,0]);
        for(j=1,#G,
            my(c=coefficients[i][j],Q=jac_mul(g,G[j],abs(c)));
            D=jac_add(g,D,if(c<0,jac_neg(Q),Q));
        );
        require(z^2==subst(f,x,t) && P==D,"wrong global coefficients for the integral center control");
    );
    coefficients;
};

ratio_four_mixed_prime(f,slopes,p,q,vectors) = {
    my(N=ff_sieve_certified_order(f,p),[g,r,l,one,d]=ff_sieve_model(f,p));
    my(order2=2^valuation(N,2),orderq=q^valuation(N,q));
    my(G=ff_sieve_basis(f,g,p,r,l,one,1,slopes,1));
    my(G2=apply(D->jac_mul(g,D,N/order2),G),Gq=apply(D->jac_mul(g,D,N/orderq),G));
    my([cosets2,count2,transition2]=ff_sieve_cosets(g,G2,16,order2,one,d));
    my([cosetsq,countq,transitionq]=ff_sieve_cosets(g,Gq,q,orderq,one,d));
    my(masks=vector(countq),allowed=vector(count2));
    for(i=1,#vectors,
        my(coset=ff_sieve_coefficient_coset(transitionq,vectors[i]));
        masks[coset]=bitor(masks[coset],2^(i-1));
    );
    my(images=ff_sieve_integral_images(g,p,r,l,one,1,4,1));
    for(i=1,#images,
        my(key2=ff_sieve_key(jac_mul(g,images[i],N/order2),one,d));
        my(keyq=ff_sieve_key(jac_mul(g,images[i],N/orderq),one,d));
        my(c2,cq);
        if(mapisdefined(cosets2,key2,&c2) && mapisdefined(cosetsq,keyq,&cq),
            allowed[c2]=bitor(allowed[c2],masks[cq]);
        );
    );
    [transition2,allowed];
};

ratio_four_mixed_sieve(f,slopes,q,primes,classes,controls) = {
    my(vectors=vector(q^5,j,vector(5,k,((j-1)\q^(k-1))%q)));
    my(masks=vector(#classes,i,2^#vectors-1));
    my(control_indices=apply(c->select(v->v==c%16,classes,1),controls));
    my(control_bits=apply(c->select(v->v==c%q,vectors,1)[1]-1,controls));
    require(#select(v->#v!=1,control_indices)==0,"missing modulo-sixteen control");
    for(i=1,#primes,
        my([transition,allowed]=ratio_four_mixed_prime(f,slopes,primes[i],q,vectors));
        for(j=1,#classes,
            if(masks[j],
                masks[j]=bitand(masks[j],allowed[ff_sieve_coefficient_coset(transition,classes[j])]);
            );
        );
        for(j=1,#controls,
            require(bittest(masks[control_indices[j][1]],control_bits[j]),
                "the mixed sieve lost a zero-product control");
        );
        print("Ratio four modulo ",16*q," at ",primes[i],": ",
            sum(j=1,#masks,hammingweight(masks[j]))," coefficient vectors remain.");
    );
    masks;
};

{my(f=four_sextic,slopes=four_extended_slopes,controls=ratio_four_control_coefficients(f));
my(classes=apply(c->[-5*c[1],c[2]+c[1],c[3]+c[1],c[4]+c[1],c[5]+c[1]]%16,four_classes_16));
my(masks3=ratio_four_mixed_sieve(f,slopes,3,[17,31,67,71,97,337,419,643],classes,controls));
my(masks5=ratio_four_mixed_sieve(f,slopes,5,[13,31,37,59,67,307,419,601],classes,controls));
my(kept=select(j->masks3[j] && masks5[j],[1..#classes]));
my(pure=jac_integral_class_sieve(f,1,4,slopes,classes,16,643,[[1,2],[1,-2]]));
my(total=sum(j=1,#kept,hammingweight(masks3[kept[j]])*hammingweight(masks5[kept[j]])));
require(sum(j=1,#classes,hammingweight(masks3[j]))==983066 && sum(j=1,#classes,hammingweight(masks5[j]))==1418564,
    "unexpected mixed sieve counts");
require(pure==classes && #kept==27552 && #Set(apply(j->classes[j]%8,kept))==1664 && total==42873936,
    "unexpected mixed sieve projection");
print("Using 2-primary reduction alone at 643 leaves ",#pure," classes modulo sixteen.");
print("Both mixed sieves leave ",#kept," classes modulo sixteen, with ",total,
    " compatible coefficient vectors modulo 240.");}
