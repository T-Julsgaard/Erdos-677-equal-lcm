\\ Load after the genus-two rank and collision class verifiers.
default(recover, 0); \\ A failed check stops gp with exit status 1.

{my(A=x^5-2, B=5*(x^3-2), f=B^2-16*A*(x-2));
my(p=11, X=7, Y=8, t=Y/X, z=2*subst(A,x,t)*X^2-subst(B,x,t));
require(certificates[1][1..2]==[1,2] && #certificates[1][5]==3,"wrong rank-four input");
require(poldisc(f)%p && poldisc(A)%p && polresultant(A,B)%p,"bad prime for the pointed curve");
require(polisirreducible(Mod(1,p)*A) && polsturm(A)==1,"incorrect cusp splitting");
require(Y*(Y^2-1)*(Y^2-4)==2*X*(X^2-1)*(X^2-4),"wrong overlap centers");
require(compatible_defects(1,2,2,X,Y) && compatible_defects(1,2,3,X,Y),"wrong overlap defects");
require(z==-822/343 && z^2==subst(f,x,t),"wrong overlap on the sextic");
require([lift(Mod(t,p)),lift(Mod(z,p))]==[9,7],"wrong overlap residue disk");
my(theta=Mod(x,A));
my(residues=vector(4,j,2*theta^(j-1)/subst(deriv(A,x),x,theta)));
require(apply(trace,residues)==[0,0,0,0],"logarithmic residues must sum to zero");
require(matrank(Mat(apply(r->Col(vector(5,j,polcoef(lift(r),j-1))),residues)))==4,
    "logarithmic residues must be independent");
print("Ratio two: certified logarithmic residue basis and overlap in disk (9,7) modulo 11.");}
