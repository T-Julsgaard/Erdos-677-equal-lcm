\\ Load after verify_677_ratio_four_local.gp.
\\ The Kummer quartics specialize Flynn's tables to (f0,...,f6)=(144,64,0,-200,0,64,9).
\\ https://people.maths.ox.ac.uk/flynn/genus2/kummer/

read("verify_677_genus2_reduction.gp");

ratio_four_height_exponents(degree) = {
    my(exponents=List());
    for(i=0,degree,for(j=0,degree-i,for(k=0,degree-i-j,
        listput(exponents,[i,j,k,degree-i-j-k]);
    )));
    Vec(exponents);
};
ratio_four_height_monomial(e) = k1^e[1]*k2^e[2]*k3^e[3]*k4^e[4];
ratio_four_height_coefficient(P,e) =
    polcoef(polcoef(polcoef(polcoef(P,e[1],k1),e[2],k2),e[3],k3),e[4],k4);

ratio_four_height_forms() = {
    my(coefficients=[
        [0, 0, 0, -36, 4096, 0, 0, -128, 7200, 1, 0, 0, 0, -2304, -5184, 0, -4, 0, 25600, 0, 400, 2304, 0, -6016, -36864, 0, 0, 43008, -128, 36864, 0, -576, 25600, 115200, 4096],
        [0, 0, -108, 32768, -921600, 0, -256, 43200, -3442688, 0, 0, -854784, -4608, -278528, 2359296, 4, 0, 51200, -3096576, 0, -13824, -3424256, -78592, -6672384, 8294400, 0, -32768, 6672384, -294912, 3276800, 15187968, -51200, 28901376, 770048, 20054016],
        [0, 0, 256, -7200, -736256, 4, 0, -25600, -476928, -1000, 4608, 3702784, 16384, 5179392, 1036800, 0, 1600, -9216, -11165696, 0, -396672, 21178368, 73728, 21068800, 7667712, 256, -147456, -23347200, -25600, 38043648, 3702784, -115200, -11165696, -7630848, 20414464],
        [0, 4, 0, -51200, 1253376, 0, 0, -18432, 770048, 0, -78592, 7999488, -73728, 8294400, 147456, 0, 0, -32768, -7593984, -256, -221184, 3276800, 0, 43646976, -278528, -1728, 51200, -43646976, 691200, -3424256, -13676544, 32768, -49545216, -45744128, -14745600],
        [1, 0, 25600, -2880000, 125640704, 0, 4608, -3145728, -109375488, 10368, -10358784, 508297216, -4147200, 967606272, 43651072, 0, 20736, -6561792, -45088768, 73728, -24012800, 1213562880, -15335424, 2765684736, 441188352, 25600, -29786112, -520617984, -3145728, 4376494080, 1861943296, -46080000, 2662203392, 3062956032, 4355784704]
    ]);
    my(monomials=apply(ratio_four_height_monomial,ratio_four_height_exponents(4))~);
    apply(row->row*monomials,coefficients);
};

ratio_four_height_difference(forms) = {
    my(exponents=ratio_four_height_exponents(8));
    my(degree_four=ratio_four_height_exponents(4));
    my(monomials=apply(ratio_four_height_monomial,degree_four));
    my(products=concat(apply(P->apply(m->P*m,monomials),forms)));
    my(A=Mat(apply(P->apply(e->ratio_four_height_coefficient(P,e),exponents)~,products)));
    my(B=Mat(vector(4,i,apply(e->ratio_four_height_coefficient([k1,k2,k3,k4][i]^8,e),exponents)~)));
    my(weights=matinverseimage(A,B));
    require(#weights==4,"missing homogeneous identities");
    my(d=denominator(weights),C=d*weights);
    require(A*C==d*B,"invalid homogeneous identities");
    my(lower=vecmax(vector(4,i,vecsum(abs(C[#monomials+1..#products,i])))));
    my(upper=vecmax(apply(P->vecsum(abs(apply(e->ratio_four_height_coefficient(P,e),degree_four))),forms[2..5])));
    require(upper<2^36 && lower<2^177,"unexpected height difference bounds");
};

ratio_four_flynn_square_rows(pair) = {
    my(a='aa,c='cc,degree=25);
    vector(2*(degree+1)^2,i,
        my(j=(i-1)%(degree+1)^2);
        polcoef(polcoef(pair[1+(i-1)\(degree+1)^2],j\(degree+1),a),j%(degree+1),c)
    )~;
};

ratio_four_check_flynn_heights(f) = {
    my(a='aa,c='cc,k='kk,s=a+c,p=a*c,disc=(a-c)^2);
    my(fa=subst(f,x,a),fc=subst(f,x,c));
    my(F=288+64*s-200*s*p+64*s*p^2+18*p^3,W=(F^2-4*fa*fc)/disc);
    require(type(W)=="t_POL","expected exact Kummer numerator division");

    \\ Reduce disc^3 times each k^j using disc*k^2=2*F*k-W.
    my(red=[[disc^3,0],[0,disc^3],[0,0],[0,0],[0,0]]);
    for(j=3,5,red[j]=[-W*red[j-1][2]/disc,red[j-1][1]+2*F*red[j-1][2]/disc]);
    my(columns=apply(e->s^e[1]*p^e[2]*red[e[3]+1],ratio_four_height_exponents(4)));
    my(odd=[k*c-18*p*c^3-64*p*c^2,k+(200-64*p)*c-(128+18*s)*c^3,c^3,c^2,c,1]);
    my(targets=apply(R->my(T=substvec(R,[a,c],[c,a]),N=R^2*fa+T^2*fc-R*T*(F-disc*k));
        require(poldegree(N,k)<=3,"unexpected degree in the square numerator");
        sum(j=0,3,polcoef(N,j,k)*red[j+1])/disc
    ,odd));

    my(A=Mat(apply(ratio_four_flynn_square_rows,columns)));
    my(C=matinverseimage(A,Mat(apply(ratio_four_flynn_square_rows,targets))));
    require(#C==6,"missing Flynn coordinate squares");
    for(i=1,#C,
        require(columns*C[,i]==targets[i],"invalid Flynn square identity");
    );
    require(576%denominator(C)==0 && vecmax(apply(v->vecsum(abs(576*v)),Vec(C)))<2^33,
        "unexpected coefficient lengths for the odd squares");
    require(576*max(5^2,329^2/4)<2^33 && 330<2^9,
        "unexpected coefficient lengths for the even coordinates");

    my(alpha=Mod(x,x^5-4),value=subst(f,x,alpha),z=5*(alpha^3-4));
    require(value==z^2 && z!=0,"invalid ratio-four cusp");
    my(correction=-400*alpha+384*alpha^3+81*alpha^4);
    my(K=[4*value,8*alpha*value,4*alpha^2*value,subst(deriv(f,x),x,alpha)^2-4*value*correction]);
    my(bounds=apply(v->vecsum(abs(Vec(subst(lift(v),x,2*x)))),K));
    require(denominator(K)==1 && vecmax(bounds)<2^29 && max(9,1024)<=2^10,
        "unexpected Kummer height bounds for the cusp or infinity difference");
};

ratio_four_kummer(r,l,D) = {
    my([U,V]=D);
    require(poldegree(U)==2 && polcoef(U,0)!=0,"expected two finite original abscissae");
    my(u=Mod(x,U),T=r+l/u,Z=l*V/u^3);
    my(sumt=trace(T),prodt=norm(T),separation=sumt^2-4*prodt);
    require(separation!=0,"expected distinct original abscissae");
    my(F0=288+64*sumt-200*sumt*prodt+64*sumt*prodt^2+18*prodt^3);
    my(coordinates=apply(lift,[1,sumt,prodt,(F0-2*norm(Z))/separation]));
    require(#select(v->poldegree(v,y)>0,coordinates)==0,"nonrational Kummer coordinates");
    apply(v->polcoef(v,0,y),coordinates);
};

ratio_four_primitive(coordinates) = {
    my(integers=denominator(coordinates)*coordinates);
    integers/content(integers);
};

ratio_four_height_interval(forms,point) = {
    my(delta=forms[2..5],variables=[k1,k2,k3,k4],K=ratio_four_primitive(point));
    require(substvec(forms[1],variables,K)==0,"point is off the Kummer surface");
    for(i=1,6,K=ratio_four_primitive(substvec(delta,variables,K)));
    my(e=logint(vecmax(abs(K)),2));
    [(e-59)/4^6,(e+13)/4^6];
};

ratio_four_check_period_bounds(f) = {
    my(centers=[-6604,-2114,-458-691*I,-458+691*I,1261-279*I,1261+279*I]/1000);
    my(radius=1/1000,projection=apply(z->real(z)+imag(z),centers));
    for(i=1,#centers,
        my(z=centers[i],coefficients=vector(7,j,subst(derivn(f,j-1,x),x,z)/(j-1)!));
        my(bounds=apply(c->abs(real(c))+abs(imag(c)),coefficients));
        my(linear=vecmax(abs([real(coefficients[2]),imag(coefficients[2])]))*radius);
        require(bounds[1]+sum(j=3,7,bounds[j]*radius^(j-1))<linear,"uncertified root disk");
        require(real(z)^2+imag(z)^2<(7-radius)^2,"root disk lies outside the radius bound");
    );
    require(vecmin(vector(5,i,projection[i+1]-projection[i]))>1/2+4*radius,
        "the root disk projections are too close");
    require(16*(22/7)/3<17 && 7*17<120 && vecsum(abs(Vec(f)))==481,
        "unexpected archimedean integral bounds");
    require(24*120^3*481^2/9<2^40 && 2400+241<2^12,
        "unexpected inverse period matrix or coefficient bound");
};

ratio_four_check_logarithm_parameters(forms) = {
    my(k=10,D=5,growth=2^12,constant=168,log_V=2^36,logarithm_norm=960);
    require(substvec(forms[2..5],[k1,k2,k3,k4],[0,0,0,1])==[0,0,0,1],
        "Kummer duplication must fix the normalized origin");
    require(2*(22/7)*481/3<1024 && 33+135==constant,
        "unexpected analytic coordinate bounds");
    require(D*log_V>vecmax([growth*logarithm_norm^2*3^2,
        2*growth*logarithm_norm*3,growth+constant]) && log_V>64,
        "unexpected size of the fixed logarithm parameters");
    require(2048>200 && 36<11*D && 135<(2*k+1)!*2^(4*k),
        "unexpected coefficient height threshold");

    \\ Substitute log(23)<4 in the upper bounds for Chapter 7 constants.
    my(C16=4*(4*k^2+23*k+27)+16*(16*k^2+34*k+14));
    my(C11=(k+1)*(11/4+2*(2*k+3)*4)*C16+1);
    my(C3=C11+4*k^3+63*k^2+99*k+43+4*(48*k^3+150*k^2+136*k+34));
    my(log_C2_upper=16*k+4+4*(16*k^2+34*k+8));
    require(C3<2^32 && 2*log_C2_upper+32<16000,
        "unexpected value of the logarithm theorem prefactor");
    require(2^16000*D^(4*k+2)*log_V^(2*k)<2^16850,
        "unexpected total prefactor");
    require(17000/2>2049 && 2*17000<2^16 && 16850+16+4*21<17000
        && 3*2^17001+22<2^(2*(9492-990)), "unexpected cutoff arithmetic");
};

{my(f=four_sextic,[g,base,G]=ratio_four_enlarged_basis(f),r=Mod(y,subst(f,x,y)/9));
my(l=subst(deriv(f,x),x,r),forms=ratio_four_height_forms());
ratio_four_height_difference(forms);
ratio_four_check_flynn_heights(f);
require(forms[1]!=0 && 4*(2^61+1)^3<2^186 && 16*5^5<2^16,
    "unexpected Kummer height count or index bound");
my(slopes=[1,-38/5,-34/5,-1]);
my(controls=concat(apply(t->my(z);require(issquare(subst(f,x,t),&z),"invalid slope");
    [0,1,t,64*t^2+18*t^3+6*abs(z)],slopes),[[0,0,1,1024/9]]));
for(i=1,#G,
    my(K2=substvec(forms[2..5],[k1,k2,k3,k4],controls[i]));
    require(K2[1] && K2/K2[1]==ratio_four_kummer(r,l,jac_mul(g,G[i],2)),
        "Kummer doubling disagrees with Cantor arithmetic");
);

my(change=[-1,0,-1,2,-6;0,0,0,0,1;0,1,-1,1,-1;-1,2,-4,3,-6;1,-1,2,-2,4]);
require(abs(matdet(change))==1,"the changes must preserve the subgroup");
my(basis=vector(5,i,
    my(D=[1,0]);
    for(j=1,5,
        my(c=change[j,i],T=jac_mul(g,G[j],abs(c)));
        D=jac_add(g,D,if(c<0,jac_neg(T),T));
    );
    D;
));
my(diagonal=apply(D->ratio_four_height_interval(forms,ratio_four_kummer(r,l,D)),basis));
require(diagonal[1][2]<1 && vecmax(apply(h->h[2],diagonal[2..5]))<2,
    "unexpected upper bounds for the basis heights");
my(lo=matrix(5,5,i,j),hi=matrix(5,5,i,j));
for(i=1,5,
    [lo[i,i],hi[i,i]]=diagonal[i];
    for(j=i+1,5,
        my(S=ratio_four_kummer(r,l,jac_add(g,basis[i],basis[j])));
        my(interval=ratio_four_height_interval(forms,S));
        lo[i,j]=lo[j,i]=(interval[1]-diagonal[i][2]-diagonal[j][2])/2;
        hi[i,j]=hi[j,i]=(interval[2]-diagonal[i][1]-diagonal[j][1])/2;
    );
);
my(mid=(hi+lo)/2,error_bound=vecmax(apply(vecsum,Vec((hi-lo)/2))));
my(test=mid-(1/4+error_bound)*matid(5));
require(vecmin(vector(5,i,matdet(test[1..i,1..i])))>0,"height pairing lower bound failed");
my(orders=apply(p->ff_sieve_certified_order(f,p),[7,19]));
require(orders==[143,478] && gcd(orders)==1 && orders[1]%19 && orders[2]%7,"torsion order check failed");
require((14/13)^5<3/2 && 5*(1-(13/14)^2)>1/2 && 1/4-80/32^2>1/9 && -1/2+8/32^2<0,
    "archimedean inequalities failed");
ratio_four_check_period_bounds(f);
ratio_four_check_logarithm_parameters(forms);
print("Ratio four: trivial torsion, height pairing lower bound 1/4 and subgroup covolume less than 4 and index less than 2^938, with base-two heights.");
print("Ratio four: Flynn height error less than 135 and all ten fixed canonical heights less than 64.");
print("Ratio four: period entries less than 120, inverse real period matrix row sums less than 2^40.");
print("Ratio four: natural log of the earlier center less than 2^17000 and coefficient magnitudes less than 2^9492 for X >= 32.");}
