\\ Run after the local descent, dyadic halving, and pairing data scripts.
\\ Evaluate Fisher's binary-quartic formula for the Cassels-Tate pairing.
default(recover, 0); \\ A failed check stops gp with exit status 1.

from_power_basis(coefficients) = Mod(Polrev(coefficients,y),K.pol);
quartics = apply(g -> Polrev(apply(from_power_basis,g),x), pairing_quartic_coefficients);
require(#quartics == 3 && K.sign[1] == 0, "wrong quartic data or base field");

invariant_I = -(E.a4-E.a2^2/3)/27;
invariant_J = -(E.a6-E.a2*E.a4/3+2*E.a2^3/27)/27;
phi = -(division_root+embed(E.a2)/3)/3;
require(phi^3-3*embed(invariant_I)*phi+embed(invariant_J)==0, "wrong cubic invariant algebra");

quartic_invariants(g) = {
    my(a,b,c,d,e);
    [a,b,c,d,e] = vector(5,i,polcoef(g,5-i));
    [12*a*e-3*b*d+c^2,72*a*c*e-27*a*d^2-27*b^2*e+9*b*c*d-2*c^3];
};
quartic_hessian(g) = {
    my(a,b,c,d,e);
    [a,b,c,d,e] = vector(5,i,polcoef(g,5-i));
    (3*b^2-8*a*c)*x^4+4*(b*c-6*a*d)*x^3
        +2*(2*c^2-24*a*e-3*b*d)*x^2+4*(c*d-6*b*e)*x+3*d^2-8*c*e;
};
embed_polynomial(g) = Polrev(apply(embed,Vecrev(g)),x);
cubic_covariant(g) = (4*phi*embed_polynomial(g)+embed_polynomial(quartic_hessian(g)))/3;
cubic_invariant(g) = polcoef(cubic_covariant(g),4);
for(i = 1, 3, require(quartic_invariants(quartics[i]) == [invariant_I,invariant_J], "wrong quartic invariants"));
zs = apply(cubic_invariant,quartics);
require(nfeltissquare(L,prod(i=1,3,zs[i]),&root), "quartic product is not a square in the division field");
root = nfbasistoalg(L,root);

\\ Identify the first two quartic classes in the verified 2-Selmer space.
selmer_class(a) = {
    my(coordinates = coordinates_in_selmer(local_vector(dyadic_data,a)));
    require(#coordinates == 4, "quartic has no candidate Selmer class");
    my(exponents = lift(selmer_space*Mod(coordinates,2)));
    my(representative = prod(i=1,#B,if(exponents[i],B[i],1)));
    require(nfeltissquare(L,a/representative), "quartic has the wrong global square class");
    coordinates;
};
u = selmer_class(zs[1]);
v = selmer_class(zs[2]);
require(u == terminal_class, "first quartic is not the terminal dyadic class");
require(matrank(Mod(matconcat([known_coordinates,u,v]),2)) == 4, "quartic classes do not span the quotient");

\\ Coefficient of phi^2 in z(g2) z(g3) H_1 / root.
phi_basis = Mat(apply(relative_coordinates,[1,phi,phi^2]))^-1;
phi_squared_coefficient(a) = (phi_basis*relative_coordinates(a))[3];
H = deriv(deriv(cubic_covariant(quartics[1]),x),x)/12+2*(embed(invariant_I)-phi^2)/9;
pairing_quadratic = Polrev(apply(phi_squared_coefficient,Vecrev(zs[2]*zs[3]*H/root)),x);
pairing_quadratic /= from_power_basis(pairing_gamma_scale);
a = polcoef(quartics[2],4);
require(a != 0 && pairing_quadratic != 0, "degenerate pairing formula");

polynomial_content(g) = {
    my(coefficients = select(c -> c!=0,Vec(g)), I = idealhnf(K,coefficients[1]));
    for(i = 2, #coefficients, I = idealadd(K,I,coefficients[i]));
    I;
};
pairing_support() = {
    my(content = idealfactor(K,polynomial_content(quartics[1])));
    my(small = concat(apply(p -> idealprimedec(K,p),[2,3,5,7])));
    my(places = concat([small,idealfactor(K,a)[,1]~,
        idealfactor(K,poldisc(quartics[1]))[,1]~,idealfactor(K,polynomial_content(pairing_quadratic))[,1]~]));
    for(i = 1, matsize(content)[1], if(content[i,2] < 0, places = concat(places,[content[i,1]])));
    Set(places);
};

\\ At odd places, use the tame formula to avoid computing discrete logs.
unit_character(pr, uniformizer, reduction, value) = {
    my(unit = value/uniformizer^idealval(K,value,pr));
    if(issquare(reduce_element(unit,pr,reduction)),1,-1);
};
square_at_place(pr, uniformizer, reduction, value) = {
    if(pr.p == 2, nfislocalpower(K,pr,value,2),
        idealval(K,value,pr)%2 == 0 && unit_character(pr,uniformizer,reduction,value) == 1);
};
tame_symbol(pr, uniformizer, reduction, b) = {
    my(i = idealval(K,a,pr), j = idealval(K,b,pr), sign = ((pr.p^pr.f-1)/2)%2);
    (-1)^(i*j*sign)*unit_character(pr,uniformizer,reduction,a)^j
        *unit_character(pr,uniformizer,reduction,b)^i;
};
local_symbol(pr) = {
    my(uniformizer = nfbasistoalg(K,idealappr(K,Mat([pr,1]))));
    require(idealval(K,uniformizer,pr) == 1, "wrong uniformizer for pairing");
    my(reduction = if(pr.p==2,[],nfmodprinit(K,pr)));
    if(square_at_place(pr,uniformizer,reduction,a),return(1));
    my(places = idealprimedec(K,pr.p), i = select(k -> places[k]==pr,[1..#places])[1]);
    my(matching = select(s -> s[1]==pr.p && s[2]==i,pairing_local_samples));
    require(#matching == 1, "missing local sample for pairing");
    my(t = from_power_basis(matching[1][3]), g = subst(quartics[1],x,t), b = subst(pairing_quadratic,x,t));
    require(g != 0 && b != 0 && square_at_place(pr,uniformizer,reduction,g), "invalid local sample");
    if(pr.p == 2,nfhilbert(K,a,b,pr),tame_symbol(pr,uniformizer,reduction,b));
};

default(factor_proven,1);
pairing_primes = pairing_support();
contributions = apply(local_symbol,pairing_primes);
require(prod(i=1,#contributions,contributions[i]) == 1, "unexpected nonzero Cassels-Tate pairing");
{print("Rational primes under negative local symbols ", select(p -> p!=0,
    vector(#pairing_primes,i,if(contributions[i]==-1,pairing_primes[i].p,0))));}
print("Verified that the Cassels-Tate pairing on the four-dimensional 2-Selmer space is identically zero.");
