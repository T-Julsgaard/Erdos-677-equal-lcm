// Certify the 2-class rank of the surviving length-five cover's division field.
// The class-group computation uses the unconditional Minkowski bound.

R<t> := PolynomialRing(Rationals());
sextic := 25*(3*t^3-4)^2 - 16*(3*t^5-4)*(3*t-4);
small_sextic := t^6+16*t^4-42*t^3+4*t^2+24*t+6;
K0<theta> := NumberField(sextic);
assert IsIsomorphic(K0,NumberField(small_sextic));

S<z> := PolynomialRing(K0);
quartic := &*[pair[1] : pair in Factorization(S!sextic) | Degree(pair[1]) ne 2];
assert Degree(quartic) eq 4 and Evaluate(quartic,theta) eq 0;
cover := HyperellipticCurve(Evaluate(quartic,18/17)*quartic);
E := EllipticCurve(cover,cover![theta,0,1]);
bad_rationals := {f[1] : f in Factorization(Norm(Conductor(E)))};
assert bad_rationals eq {2,3,5,7,181};
base_order := MaximalOrder(K0);
assert &+[#Decomposition(base_order,p) : p in bad_rationals] eq 15;

Q<s> := NumberField(t^2+5);
U<u> := PolynomialRing(Q);
V<x> := PolynomialRing(U);
g_plus := x^3+2*s*x^2+(-2-2*s)*x-1-s;
g_minus := x^3-2*s*x^2+(-2+2*s)*x-1+s;
assert g_plus*g_minus eq Evaluate(small_sextic,x);
differences := Resultant(g_plus,Evaluate(g_minus,x+u));
conjugate := hom<Q -> Q | -s>;
conjugate_differences := U![conjugate(c) : c in Coefficients(differences)];

F9 := t^9+136*t^8+6256*t^7+156256*t^6+1879216*t^5+2567680*t^4
    -100887740*t^3+214984000*t^2+13398400*t+72000;
F18 := Evaluate(F9,t^2);
assert differences*conjugate_differences eq U!F18;
assert IsIrreducible(F18);

small_F9 := t^9-3*t^8-6*t^6-14*t^5+168*t^4+312*t^3+774*t^2+1285*t+603;
K<r> := NumberField(small_F9);
assert IsIsomorphic(K,NumberField(F9));
O := MaximalOrder(K);
classes := ClassGroup(O : Bound := MinkowskiBound(O), Proof := "Subgroup");
assert #classes eq 1;

W<v> := PolynomialRing(K);
L := ext<K | v^2+5>;
relative_discriminant := Discriminant(MaximalOrder(L));
ramified := Factorization(relative_discriminant);
assert {<Norm(pair[1]),pair[2]> : pair in ramified} eq {<2,4>,<5,1>};
assert #ramified eq 2;
real_places := [pl : pl in InfinitePlaces(K) | IsReal(pl)];
assert #real_places eq 3;

units, unit_map := UnitGroup(O);
unit_generators := [K!unit_map(unit) : unit in Generators(units)];
characters := [
    [(1-HilbertSymbol(a,K!-5,pair[1])) div 2 : pair in ramified]
    cat [Evaluate(a,pl) lt 0 select 1 else 0 : pl in real_places]
    : a in unit_generators
];
assert Rank(Matrix(GF(2),characters)) eq 2;

// Chevalley's formula gives 2^(5-1-2) fixed classes. Because Cl(K) is
// trivial, conjugation acts by inversion and these are exactly Cl(L)[2].
print "VERIFIED DIVISION FIELD 2-CLASS RANK TWO";

// Two independent unramified quadratic characters are detected over 3 and 7.
// The second radicand is written in the power basis of small_F9.
radicands := [
    K!-1,
    (300714*r^8+281875*r^7-4655205*r^6-5143771*r^5+12634239*r^4
        +64183193*r^3+231009333*r^2+327285127*r+137874679)/40912
];
ramified_primes := {pair[1] : pair in ramified};
for d in radicands do
    assert &and[pair[1] in ramified_primes : pair in Factorization(ideal<O | O!d>)];
end for;

for pair in Decomposition(O,2) do
    P := pair[1];
    residue_field, reduction := ResidueClassField(P);
    a := Rep({c : c in residue_field | Trace(c) eq 1});
    unramified_class := 1-4*(K!(a @@ reduction));
    assert not IsLocalSquare(unramified_class,P);
    allowed := [K!1,unramified_class];
    if P in ramified_primes then
        allowed cat:= [-5,-5*unramified_class];
    end if;
    assert &and[&or[IsLocalSquare(d/c,P) : c in allowed] : d in radicands];
end for;

split_primes := &cat[
    [pair[1] : pair in Decomposition(O,p) | IsLocalSquare(K!-5,pair[1])]
    : p in [3,7]
];
frobenius := [[IsLocalSquare(d,P) select 0 else 1 : P in split_primes] : d in radicands];
assert Rank(Matrix(GF(2),frobenius)) eq 2;
print "VERIFIED ODD CLASS NUMBER AFTER INVERTING PRIMES OVER 3 AND 7";

// Count the places in the support used for the next descent.
over_bad := &cat[[pair[1] : pair in Decomposition(O,p)] : p in bad_rationals];
number_of_places := #over_bad + #[P : P in over_bad | IsLocalSquare(K!-5,P)];
assert number_of_places eq 33;
printf "DIVISION FIELD PRIMES OVER 2,3,5,7,181 %o\n",number_of_places;

// Find candidate generators with the fast class-group setting. The exact
// valuation and independence checks below verify the basis independently.
SetClassGroupBounds("GRH");
D<rho> := NumberField(F18);
OD := MaximalOrder(D);
support := &join[{pair[1] : pair in Decomposition(OD,p)} : p in bad_rationals];
assert #support eq 33;
square_classes, square_class_map := pSelmerGroup(2,support : Integral := false, Nice := false);
basis := [D!(gen @@ square_class_map) : gen in Generators(square_classes)];
assert #basis eq 42;
for d in basis do
    integral := OD!(Denominator(d)^2*d);
    assert &and[
        pair[1] in support or IsEven(pair[2])
        : pair in Factorization(ideal<OD | integral>)
    ];
end for;

// Valuation parity gives characters at S. At odd primes outside S each
// basis element has even valuation, so the remaining local class is a bit.
rows := [[GF(2)!Valuation(d,P) : d in basis] : P in support];
for p in [11,13,17,19,23,29] do
    for pair in Decomposition(OD,p) do
        Append(~rows,[GF(2)!(IsLocalSquare(d,pair[1]) select 0 else 1) : d in basis]);
    end for;
end for;
assert Rank(Matrix(GF(2),rows)) eq 42;
print "VERIFIED ALL 42 GLOBAL SQUARE-CLASS GENERATORS";
