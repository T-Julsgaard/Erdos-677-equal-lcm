\\ Load after verify_677_ratio_twelve_lifts.gp and verify_677_ratio_twelve_bad_primes.gp.
\\ The power basis of the unramified quartic extension is integral at p.
default(recover, 0); \\ A failed check stops gp with exit status 1.

read("verify_677_genus2_dyadic_arithmetic.gp");

ratio_twelve_unramified_valuation(a) = if(!a,oo,vecmin(vector(4,i,valuation(polcoef(lift(a),i-1,'w),twelve_local_prime))));
ratio_twelve_round_coordinate(c,k) = {
    if(!c,return(0));
    my(d=max(0,-valuation(c,twelve_local_prime)));
    if(k+d<=0,return(0));
    lift(Mod(c*twelve_local_prime^d,twelve_local_prime^(k+d)))/twelve_local_prime^d;
};
ratio_twelve_unramified_round(a,k) = {
    if(!a,return(0));
    Mod(Polrev(vector(4,i,ratio_twelve_round_coordinate(polcoef(lift(a),i-1,'w),k)),'w),twelve_local_polynomial);
};
ratio_twelve_residue(a) = sum(i=1,4,lift(Mod(polcoef(lift(a),i-1,'w),twelve_local_prime))*twelve_local_residue_root^(i-1));
ratio_twelve_lift(a) = Mod(Polrev(vector(4,i,polcoef(a.pol,i-1)),'w),twelve_local_polynomial);
ratio_twelve_unramified_square_class(a) = {
    require(dy_nonzero(a),"square class has insufficient precision");
    [a[3]%2,!issquare(ratio_twelve_residue(a[1]/twelve_local_prime^a[3]))];
};
ratio_twelve_unramified_sqrt(a) = {
    require(vecsum(dy_bits(a))==0,"expected an odd-prime square");
    my(v=a[3], unit=a[1]/twelve_local_prime^v,root,prec=min(180,a[2]-v));
    require(prec>0 && issquare(ratio_twelve_residue(unit),&root),"missing square root seed");
    root=ratio_twelve_lift(root);
    while(dy_v(root^2-unit)<prec,root=dy_mod((root+unit/root)/2,prec));
    dy_ball(root*twelve_local_prime^(v/2),prec+v/2);
};

ratio_twelve_hensel_root(f,seed) = {
    my(root=ratio_twelve_lift(seed),derivative=deriv(f,x));
    require(dy_v(subst(f,x,root))>=1 && dy_v(subst(derivative,x,root))==0,"bad root seed");
    while(dy_v(subst(f,x,root))<180,
        root=dy_mod(root-subst(f,x,root)/subst(derivative,x,root),180);
    );
    dy_ball(root,180);
};

ratio_twelve_odd_model(f,p) = {
    my(F=ffinit(p,4,'w));
    twelve_local_polynomial=lift(F); twelve_local_residue_root=ffgen(F);
    my(node=if(p==11,1,-1),blowup=subst(f,x,node+p*x)/p^2);
    my(simple=select(t->t!=twelve_local_residue_root^0*node,polrootsmod(f,twelve_local_residue_root)),other=polrootsmod(blowup,twelve_local_residue_root));
    require(#simple==4 && #other==2,"incorrect number of branch roots");
    my(branches=concat(apply(t->ratio_twelve_hensel_root(f,t),simple),
        apply(u->dy_add(dy_ball(node),dy_mul(dy_ball(p),ratio_twelve_hensel_root(blowup,u))),other)));
    my(r=branches[1],l=dy_eval(dy_from_poly(deriv(f,x)),r));
    my(g=concat(vector(5,i,
        my(j=7-i);
        dy_mul(dy_eval(dy_from_poly(derivn(f,j,x)/j!),r),dy_pow(l,j-2));
    ),[dy_ball(1)]));
    my(roots=vector(5,i,dy_div(l,dy_sub(branches[i+1],r))));
    [g,r,l,roots];
};

ratio_twelve_disk_representatives(f,p,node) = {
    my(points=List());
    for(chart=0,1,
        my(scale=p^chart,disks=ratio_twelve_bad_chart(p,node,chart));
        for(i=1,#disks,
            my([t,ordinates]=disks[i],s=t+p^3);
            for(j=1,#ordinates,
                my(v=ordinates[j]);
                require(v,"unexpected Weierstrass residue");
                my(z=sqrt(subst(f,x,s)/scale^2+O(p^70)));
                if(lift(z+O(p))!=v,z=-z);
                require(lift(z+O(p))==v,"wrong residue sign");
                listput(points,[dy_ball(s),dy_ball(scale*lift(z),70+chart)]);
            );
        );
    );
    my(s=1/p^2,v=sqrt(subst(f,x,s)/s^6+O(p^70)));
    forstep(sign=-1,1,2,listput(points,[dy_ball(s),dy_ball(sign*s^3*lift(v),58)]));
    require(#points==if(p==11,18,17),"unexpected number of admissible disks");
    Vec(points);
};

ratio_twelve_local_group_order(f,p,node) = {
    my(reduction=Mod(1,p)*f,normalization=divrem(reduction,(x-node)^2));
    my(h=normalization[1]);
    require(!normalization[2] && poldegree(h)==4 && poldisc(h) && !issquare(subst(h,x,node)),
        "expected a non-split node with smooth normalization");
    my(scaled=subst(f,x,node+p*x)/p^2);
    require(denominator(scaled)==1,"the node chart must be integral");
    my(node_chart=Mod(1,p)*scaled);
    require(poldegree(node_chart)==2 && poldisc(node_chart),"the node must have thickness two");
    my(N=2+sum(t=0,p-1,my(z=subst(h,x,t));if(!z,1,2*issquare(z))));
    require(N==18,"unexpected normalization order");
    N*(p+1)*2;
};

\\ Join divisors on the generic odd-degree Mumford chart by interpolation.
ratio_twelve_join_divisors(g,D,Q) = {
    my([U,V]=D,[S,T]=Q);
    if(#S==1,return(D));
    my(rhs=dy_rem(dy_poly_sub(T,V),S),solution);
    if(#S==2,
        solution=[dy_div(rhs[1],dy_rem(U,S)[1])];
    ,
        require(#S==3,"wrong joining degree");
        my([a,c]=dy_rem(U,S),[b,d]=dy_rem(concat([dy_ball(0)],U),S));
        my(det=dy_sub(dy_mul(a,d),dy_mul(b,c)));
        solution=[dy_div(dy_sub(dy_mul(d,rhs[1]),dy_mul(b,rhs[2])),det),
            dy_div(dy_sub(dy_mul(a,rhs[2]),dy_mul(c,rhs[1])),det)];
    );
    my(W=dy_poly_add(V,dy_poly_mul(U,solution)),product=dy_poly_mul(U,S));
    my(R=dy_divrem(dy_poly_sub(g,dy_poly_mul(W,W)),product)[1]);
    require(#R==3 && dy_nonzero(R[3]),"joining leaves the generic chart");
    R=dy_poly_scale(R,dy_inv(R[3]));
    [R,apply(dy_neg,dy_rem(W,R))];
};

ratio_twelve_sigma(a,parameter) = {
    my(value=dy_eval(vector(4,i,dy_ball(polcoef(lift(a[1]),i-1,'w))),parameter));
    dy_ball(value[1],min(value[2],a[2]));
};

ratio_twelve_sigma_divisor(D,r,l,parameter) = {
    my([U,V]=apply(P->apply(a->ratio_twelve_sigma(a,parameter),P),D));
    my(sr=ratio_twelve_sigma(r,parameter),sl=ratio_twelve_sigma(l,parameter));
    \\ Substitute the Frobenius-chart abscissa sl*x/(l+(r-sr)*x).
    my(d=[l,dy_sub(r,sr)],sx=[dy_ball(0),sl]);
    my(d2=dy_poly_mul(d,d),sx_d=dy_poly_mul(sx,d));
    my(N=dy_poly_add(dy_poly_add(dy_poly_scale(d2,U[1]),dy_poly_scale(sx_d,U[2])),dy_poly_mul(sx,sx)));
    N=dy_poly_scale(N,dy_inv(N[3]));
    my(W=dy_poly_mul(d2,dy_poly_add(dy_poly_scale(d,V[1]),dy_poly_scale(sx,V[2]))));
    W=dy_poly_scale(W,dy_inv(dy_mul(l,dy_pow(sl,2))));
    [N,dy_rem(W,N)];
};

ratio_twelve_rational_kummer(D,r,l,local) = {
    my([U,V]=D,shift=[dy_neg(r),dy_ball(1)]);
    my(xU=dy_poly_add(dy_poly_add(dy_poly_scale(dy_poly_mul(shift,shift),U[1]),
        dy_poly_scale(shift,dy_mul(l,U[2]))),[dy_pow(l,2)]));
    xU=dy_poly_scale(xU,dy_inv(xU[3]));
    my(precision=vecmin(apply(a->a[2],xU)));
    my([L,places,s,theta,projection]=local);
    my(t=theta/s);
    my(value=sum(i=1,3,polcoef(lift(xU[i][1]),0,'w)*t^(i-1)));
    require(#stable_factors(L,places,value,precision)==#places,"local square class too close to zero");
    projection*local_vector(L,places,value);
};

\\ At either prime the rational 2-primary quotient is cyclic and its generator is G4.
ratio_twelve_rational_half(D,g,r,l,roots,lagrange,torsion,frobenius) = {
    my(H=dy_half(D[1],D[2],g,roots,lagrange,1),retained=List());
    for(k=1,#torsion,
        my(J=ratio_twelve_join_divisors(g,H,torsion[k]),S=ratio_twelve_sigma_divisor(J,r,l,frobenius));
        if(#select(dy_nonzero,concat(dy_poly_sub(S[1],J[1]),dy_poly_sub(S[2],J[2]))),next);
        listput(retained,J);
    );
    require(#retained==2,"could not isolate two rational halves");
    retained[1];
};

ratio_twelve_local_log(D,conditions) = {
    my([bits,g,r,l,roots,lagrange,torsion,frobenius,negative_generator,local]=conditions,c=0);
    for(i=1,bits,
        my(bit=vecsum(lift(ratio_twelve_rational_kummer(D,r,l,local)))!=0);
        c+=bit*2^(i-1);
        if(i<bits,
            if(bit,D=ratio_twelve_join_divisors(g,D,negative_generator));
            D=ratio_twelve_rational_half(D,g,r,l,roots,lagrange,torsion,frobenius);
        );
    );
    c;
};

ratio_twelve_local_coordinates(f,p) = {
    local(twelve_local_prime=p,twelve_local_polynomial=0,twelve_local_residue_root=0,dy_e=1,dy_v=ratio_twelve_unramified_valuation,dy_mod=ratio_twelve_unramified_round,
        dy_bits=ratio_twelve_unramified_square_class,dy_sqrt=ratio_twelve_unramified_sqrt);
    my(node=if(p==11,1,-1),N=ratio_twelve_local_group_order(f,p,node));
    my([g,r,l,roots]=ratio_twelve_odd_model(f,p),lagrange=vector(5,i,dy_lagrange(roots,i)));
    my(frobenius=ratio_twelve_hensel_root(subst(twelve_local_polynomial,'w,x),twelve_local_residue_root^p));
    my(mu=valuation(N,2),modulus=2^mu);
    my(torsion=vector(16,i,
        my(used=vector(5,j,bittest(i-1,j-1)));
        if(vecsum(used)>2,used=apply(k->1-k,used));
        my(U=[dy_ball(1)]);
        for(j=1,5,if(used[j],U=dy_poly_mul(U,[dy_neg(roots[j]),dy_ball(1)])));
        [U,[dy_ball(0)]];
    ));
    my([scale,fmonic]=genus2_model(1,12),red=polredabs(fmonic,1),L=nfinit(red[1]),theta=red[2]);
    my(places=apply(pr->local_data(L,pr),idealprimedec(L,p)));
    my(projection=matker(rational_classes(L,places,p)~)~);
    require(vecsort(apply(pr->[pr.e,pr.f],idealprimedec(L,p)))==if(p==11,[[1,2],[1,4]],[[1,1],[1,1],[1,4]]),
        "unexpected local factors for the injective Kummer map");
    my(local=[L,places,scale,theta,projection]);
    my([gK,base,gens]=ratio_twelve_basis(f));
    my(shift=jac_mul(gK,gens[1],modulus));
    my(negative=apply(A->dy_embed_polynomial(A,r),jac_neg(gens[4])));
    my(conditions=[mu,g,r,l,roots,lagrange,torsion,frobenius,negative,local]);
    my(images=vector(#gens,i,
        my(D=apply(A->dy_embed_polynomial(A,r),jac_add(gK,shift,gens[i])));
        ratio_twelve_local_log(D,conditions);
    ));
    require(images[4]==1,"the chosen generator must represent 1");
    my(P=ratio_twelve_disk_representatives(f,p,node));
    my(base_shift=apply(A->dy_embed_polynomial(A,r),jac_add(gK,shift,jac_neg(base))));
    my(allowed=vector(#P,i,
        my([t,z]=P[i],tr=dy_sub(t,r));
        my(Q=[dy_div(l,tr),dy_neg(dy_div(dy_mul(dy_pow(l,2),z),dy_pow(tr,3)))]);
        my(D=dy_subtract_point(base_shift,Q,g));
        ratio_twelve_local_log(D,conditions);
    ));
    [images,Set(allowed),modulus];
};

ratio_twelve_cyclic_conditions(coordinates,modulus) = {
    my([images,allowed,order]=coordinates);
    require(modulus%order==0,"the coefficient modulus must contain the local quotient order");
    my(transitions=apply(w->matrix(order,modulus,i,j,(i-1+(j-1)*w)%order+1),images));
    [transitions,vector(order,i,!!setsearch(allowed,i-1))];
};

{my(at_11=ratio_twelve_local_coordinates(twelve_sextic,11));
my(at_13=ratio_twelve_local_coordinates(twelve_sextic,13));
require(at_11==[[14,4,14,1,10,14],[0,1,2,4,5,9,10,12,13,14],16],"unexpected coordinates at 11");
require(at_13==[[4,4,4,1,1,2],[0,1,2,4,5,6],8],"unexpected coordinates at 13");
my(conditions=concat(twelve_good_conditions_64,apply(C->ratio_twelve_cyclic_conditions(C,64),[at_11,at_13])));
my([kept,total,images]=ratio_twelve_lift_count(conditions,twelve_good_classes_8,64));
my(control=[0,0,0,63,0,1],lower=Set(apply(c->c%4,kept)));
require(total==4374528 && #kept==480 && #lower==12,"unexpected combined lift counts");
require(setsearch(Set(kept),control%8)
    && sum(i=1,#conditions,!conditions[i][2][ff_sieve_coefficient_coset(conditions[i][1],control)])==0,
    "the nonintegral control must match some surviving disk classes");
print("Ratio twelve with both rational local quotients: ",total," classes modulo 64, ",
    #kept," projections modulo eight and ",#lower," projections modulo four.");}

{my(witnesses=[
    [3,[17,37,47,53,59,67]],
    [5,[31,47,103,109,137,157]],
    [7,[17,29,79,97,101,127]],
    [11,[7,37,83,103,113,131]]
]);
for(i=1,#witnesses,
    my([q,primes]=witnesses[i]);
    my(rows=apply(p->ff_sieve_index_row(twelve_sextic,1,twelve_slopes,q,p)~,primes));
    require(matrank(Mod(Mat(rows),q))==6,"odd-index witness matrix is singular");
);
print("The ratio-twelve subgroup has index coprime to 2, 3, 5, 7 and 11.");}
