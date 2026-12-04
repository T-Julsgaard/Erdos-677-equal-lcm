\\ Check the residues and local evaluations for the length-seven trigonal projection.
default(recover, 0); \\ A failed check stops gp with exit status 1.
t='t; u='u; x='x;

F=x*(x^2-1)*(x^2-4)*(x^2-9);
if(subst(F,x,-2*x)-5*F != -7*x*(x^2-1)^2*(19*x^2-36), error("ratio-five line factorization"));
if(subst(deriv(F),x,2)!=-120 || kronecker(19,17)!=1, error("ratio-five local factors"));

ratios = Set(concat(vector(5, i, concat(vector(3, j, vector(3, k, 2^(i-3)*3^(j-2)*5^(k-2)))))));
ratios = select(c -> c > 1, ratios);

\\ At each indicated prime the norm of the cusp discriminant has valuation one.
{
  witnesses = [2,631; 3,17; 4,19; 5,15332133771259; 6,17; 10,429991;
               12,94477; 15,19; 20,17; 30,1205399014057663; 60,12503;
               3/2,73; 4/3,19; 5/2,17; 5/3,163; 5/4,17; 6/5,19;
               10/3,4357861; 12/5,459593; 15/2,131; 15/4,41231; 20/3,400093];
}

check_witness(a,b,M,V,p) = {
  my(P, alpha, y);
  if(p<=7 || !(a*b%p) || !isprime(p) || valuation(V,p)!=1,
    error(Str("bad local prime for ", b/a, " at ", p)));
  P = gcd(Mod(1,p)*(a*t^7-b),Mod(1,p)*M);
  if(poldegree(P)!=1, error("cusp discriminant support"));
  alpha = lift(-polcoef(P,0)/polcoef(P,1));
  for(y=-3,3,
    if((a*y^7-b)%p && kronecker(y-alpha,p)==-1, return([alpha,y]));
  );
  error(Str("no grid point switches the local symbol at ",p));
}

{
  if(#ratios!=22 || Set(Vec(witnesses[,1]))!=ratios || matsize(witnesses)[1]!=22,
    error("ratio coverage"));
  for(i=1,matsize(witnesses)[1],
    my(c=witnesses[i,1],p=witnesses[i,2],a=denominator(c),b=numerator(c));
    my(A=a*t^7-b, B=-14*(a*t^5-b), C=49*(a*t^3-b), D=-36*(a*t-b));
    my(M=C^2-4*B*D, V=polresultant(t^7-c,M,t), local=check_witness(a,b,M,V,p));
    my(delta=poldisc(A*u^3+B*u^2+C*u+D,u), fac=factor(delta), norms);
    if(issquare(14*(1+c^2+c^4)), error(Str("square norm of cusp root product at ",c)));
    if(poldegree(delta)!=16 || poldegree(gcd(delta,A*D*deriv(delta)))!=0,
      error(Str("exceptional trigonal branch divisor at ",c)));
    if(!issquare(subst(delta,t,c)), error("split fiber at t=c"));
    if(c==5,
      if(matsize(fac)[1]!=2 || fac[1,1]!=t+2 || poldegree(fac[2,1])!=15,
        error("ratio-five branch factors"));
    ,
      if(matsize(fac)[1]!=1, error(Str("unexpected branch factors at ",c)));
    );
    norms=vector(matsize(fac)[1], j,
      my(f=fac[j,1]/pollead(fac[j,1]));
      polresultant(f,-D,t)/polresultant(f,A,t));
    if(!issquare(prod(j=1,#norms,norms[j])/V), error(Str("branch norm relation at ",c)));
    if(c==5,
      my(second=check_witness(a,b,M,V,19));
      if(!issquare(norms[1]/19) || !issquare(norms[2]/15332133771259)
        || second!=[17,-3] || local[2]!=-3,
        error("independent ratio-five evaluations"));
      print("5: both normalized symbols switch at 19");
    );
    print(c, ": cusp norm nonsquare, local sign switches at ",p," using y=",local[2]);
  );
}
