\\ Load after verify_677_genus2_collision_classes.gp.
default(recover, 0); \\ A failed check stops gp with exit status 1.

read("verify_677_genus2_arithmetic.gp");

ratio_twelve_bad_chart(p,node,blown_up) = {
    my(disks=List(),divisor=p^blown_up);
    for(u=0,p-1,
        my(t=if(blown_up,node+p*u,u));
        if(!blown_up && (t-node)%p==0,next);
        my(A=Mod((t^5-12)/divisor,p),B=Mod(5*(t^3-12)/divisor,p),C=Mod(4*(t-12)/divisor,p));
        my(ordinates=Set([lift(2*A*U-B)|U<-[0..p-1],issquare(Mod(U,p)) && A*U^2-B*U+C==0]));
        if(#ordinates,listput(disks,[t,ordinates]));
    );
    Vec(disks);
};

ratio_twelve_bad_mask_test(place,chart,precision) = {
    my([L,data,scale,theta,projection,images]=place);
    for(i=1,#chart,
        my(t=chart[i][1],value=scale*t-theta);
        require(#stable_factors(L,data,value,precision)==#data,"uncertified local square class");
        require(projection*local_vector(L,data,value)==images,"unexpected bad-prime mask image");
    );
};

ratio_twelve_product(X) = X*(X^2-1)*(X^2-4);

{my([scale,f]=genus2_model(1,12),reduced=polredabs(f,1),points=certificates[5][5]);
my(L=nfinit(reduced[1]),theta=reduced[2],basis=apply(t->t-theta,points));
my(centers=[[27/11,38/11],[21/13,-34/13]]);
for(i=1,2,
    my(p=[11,13][i],node=[1,-1][i]);
    my(ordinary=ratio_twelve_bad_chart(p,node,0),blowup=ratio_twelve_bad_chart(p,node,1));
    my(expected_ordinary=[[0,2,5,6,9,10],[0,1,2,6,7,11]][i]);
    my(expected_blowup=[[1,12,45,56,78],[-1,12,64,77,103]][i]);
    require(apply(D->D[1],ordinary)==expected_ordinary && apply(D->D[1],blowup)==expected_blowup,
        "unexpected integral-center disks");
    my(data=apply(pr->local_data(L,pr),idealprimedec(L,p)));
    my(projection=matker(rational_classes(L,data,p)~)~);
    my(G=projection*Mat(apply(w->local_vector(L,data,w),basis)));
    my(mask8=G*Mod(jac_coefficient_bits(8,5)~,2),mask17=G*Mod(jac_coefficient_bits(17,5)~,2));
    my(zero=0*mask8);
    if(p==11,
        require(mask8!=zero && mask17==zero,"the two masks must distinguish the node at 11");
        ratio_twelve_bad_mask_test([L,data,scale,theta,projection,zero],ordinary,1);
        ratio_twelve_bad_mask_test([L,data,scale,theta,projection,mask8],blowup,2);
    ,
        require(mask8==mask17 && mask8!=zero,"both masks must force the node at 13");
        ratio_twelve_bad_mask_test([L,data,scale,theta,projection,zero],ordinary,1);
        ratio_twelve_bad_mask_test([L,data,scale,theta,projection,mask8],blowup,2);
    );
    require(#stable_factors(L,data,scale,1)==#data,"uncertified reciprocal slope disk");
    require(projection*local_vector(L,data,scale)==zero,"reciprocal slope must give a scalar square class");
    require(sum(v=0,p-1,(5*v^4-15*v^2+4)%p==0)==0,"the block product derivative must be a unit");

    my([X,Y]=centers[i],t=Y/X,z=2*(t^5-12)*X^2-5*(t^3-12));
    require(ratio_twelve_product(Y)==12*ratio_twelve_product(X) && valuation(X,p)==-1 && valuation(Y,p)==-1,
        "wrong rational-center control");
    require(compatible_defects(1,12,2,lift(Mod(X,4)),lift(Mod(Y,4)))
        && compatible_defects(1,12,3,lift(Mod(X,3)),lift(Mod(Y,3))),"control must pass the two carry tests");
    my(u=lift(Mod((t-node)/p,p)),v=lift(Mod(z/p,p)),representative=node+p*u);
    my(matches=select(D->D[1]==representative,blowup));
    require([u,v]==[[9,9],[8,11]][i] && #matches==i-1
        && (!#matches || !setsearch(matches[1][2],v)),"bad-prime disk must exclude its control");
);
print("Ratio twelve at 11: mask 8 forces the node t=1 and mask 17 excludes it.");
print("Ratio twelve at 13: both masks force the node t=-1. Both bad-prime rational center controls are excluded.");}
