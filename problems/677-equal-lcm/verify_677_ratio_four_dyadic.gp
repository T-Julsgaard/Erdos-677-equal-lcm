\\ Load after verify_677_ratio_four_local.gp.

read("verify_677_genus2_dyadic_arithmetic.gp");

ratio_four_roots_2(f) = {
    my(z='z);
    dy_field=nfinit(z^12-6*z^11+27*z^10-88*z^9+222*z^8-402*z^7+563*z^6-756*z^5+714*z^4-554*z^3+519*z^2-120*z+157);
    my(primes=idealprimedec(dy_field,2));
    require(#primes==1 && primes[1].e==6 && primes[1].f==2,"wrong dyadic splitting field");
    dy_place=primes[1]; dy_e=dy_place.e;
    dy_pi=nfbasistoalg(dy_field,idealappr(dy_field,Mat([dy_place,1])));
    require(dy_v(dy_pi)==1,"wrong dyadic uniformizer");
    dy_units=idealstar(dy_field,Mat([dy_place,2*dy_e+1]),2);
    my(data=[
        [15278,14827,58948,35608,43340,8557,47487,6212,39517,32133,16789,4562],
        [34586,31991,32312,30856,9936,28073,15059,64764,24545,64465,6721,24386],
        [62318,6360,53851,15809,32259,1108,27677,11987,58384,47406,21048,34805],
        [37454,26660,33835,10941,36595,59984,19517,8759,13864,44122,38024,41985],
        [58382,41157,48121,45019,16991,31331,28732,11589,21177,8065,34423,43013],
        [17710,10077,35077,58375,57487,2019,58136,27761,39121,417,14067,47857]
    ]);
    my(seeds=apply(row->Mod(Polrev(row,z),dy_field.pol),data), dF=deriv(f,x));
    for(i=1,#seeds,
        my(v=dy_v(subst(f,x,seeds[i])),d=dy_v(subst(dF,x,seeds[i])));
        require(v>2*d && v-d>=60,"incorrect dyadic root seed");
        for(j=1,i-1,
            require(dy_v(seeds[i]-seeds[j])<60,"overlapping dyadic root disks");
        );
    );
    apply(seed->ratio_four_refine_root_2(seed,f,dF),seeds);
};

ratio_four_refine_root_2(seed,f,dF) = {
    my(r=seed);
    while(dy_v(subst(f,x,r))<375,
        r=dy_mod(r-subst(f,x,r)/subst(dF,x,r),80);
    );
    my(v=dy_v(subst(f,x,r)),d=dy_v(subst(dF,x,r)));
    require(v>2*d && v-d>=60 && dy_v(seed-r)>=60,"root left its certified disk");
    dy_ball(r,v-d);
};

ratio_four_kummer_2(U,roots) = {
    my(sign=dy_ball((-1)^(#U-1)));
    Mod(concat(apply(t->dy_bits(dy_mul(sign,dy_eval(U,t))),roots))~,2);
};

ratio_four_classes_2(f) = {
    my(chart=(subst(f,x,2+4*x)-16)/128);
    require(denominator(Vec(chart))==1,"wrong dyadic chart");
    my(t_roots=ratio_four_roots_2(f), root=t_roots[1]);
    my(leading=dy_eval(dy_from_poly(deriv(f,x)),root));
    my(model=concat(vector(5,i,
        my(j=7-i);
        dy_mul(dy_eval(dy_from_poly(derivn(f,j,x)/j!),root),dy_pow(leading,j-2));
    ),[dy_ball(1)]));
    my(roots=vector(5,i,dy_div(leading,dy_sub(t_roots[i+1],root))));
    my(lagrange=vector(5,i,dy_lagrange(roots,i)));
    my(derivative=vector(5,i,dy_mul(dy_ball(i),model[i+1])));
    my(torsion=Mod(Mat(vector(4,i,concat(vector(5,j,
        dy_bits(if(i==j,dy_eval(derivative,roots[i]),dy_sub(roots[i],roots[j])))
    ))~)),2));
    my(proj=matker(torsion~)~);
    my([gK,base,gens]=ratio_four_basis(f));
    my(image=proj*Mat(apply(D->ratio_four_kummer_2(dy_embed_polynomial(D[1],root),roots),gens)));
    require(matrank(torsion)==2 && matrank(image)==2,"unexpected ranks in the dyadic quotient");
    my(parities=ratio_four_parities(), higher=ratio_four_half_bits());
    my(divisors=apply(c->apply(A->dy_embed_polynomial(A,root),ratio_four_parity_sum(gK,base,gens,c)),parities));
    my(classes=List());
    for(u=0,15,
        my(t=dy_ball(2+4*(16+u)));
        my(z=dy_sqrt(dy_eval(dy_from_poly(f),t)));
        if(dy_sub(z,dy_ball(4))[3]<4*dy_e,z=dy_neg(z));
        require(dy_sub(z,dy_ball(4))[3]>=4*dy_e,"wrong sign branch");
        my(tr=dy_sub(t,root));
        my(point=[dy_div(leading,tr),dy_div(dy_mul(dy_pow(leading,2),z),dy_pow(tr,3))]);
        for(j=1,#parities,
            my([U,V]=dy_subtract_point(divisors[j],point,model));
            require(#U==3,"unexpected Mumford degree in the dyadic check");
            if(vecsum(lift(ratio_four_kummer_2(U,roots))),next);
            my(H=dy_half(U,V,model,roots,lagrange));
            my(target=proj*ratio_four_kummer_2(H,roots));
            for(k=1,#higher,if(image*higher[k]~==target,listput(classes,parities[j]+2*higher[k])));
        );
    );
    my(result=Set(Vec(classes)));
    require(#result==96,"unexpected dyadic restriction");
    result;
};

{four_classes_at_2=ratio_four_classes_2(four_sextic);
four_classes=setintersect(four_classes_at_2,four_classes_at_3);
counts=vector(3,i,#[c|c<-four_classes,sum(j=1,4,bittest(c[j],0)*2^(j-1))==[2,4,13][i]]);
require(counts==[16,24,16],"unexpected combined count");
print("Ratio four at 2: 96 modulo-four coefficient classes remain.");
print("Combined ratio-four restriction: 56 classes, with counts [16, 24, 16] at masks [2, 4, 13].");}
