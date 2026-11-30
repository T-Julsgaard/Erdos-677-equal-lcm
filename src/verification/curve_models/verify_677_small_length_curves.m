// Magma 2.29-10. Run from src/verification with magma curve_models/verify_677_small_length_curves.m.

// Certify rank at least two by reducing rational divisor classes modulo good primes.
// An odd reduction order rules out rational 2-primary torsion.
// Each reduction of order 2 mod 4 gives a row over GF(2).
R<t> := PolynomialRing(Rationals());
certificates := [
    <1,2,67,[29,71]>, <1,3,67,[23,31,71]>, <1,4,11,[19,23]>,
    <1,6,41,[23,43]>, <1,12,59,[53,61]>, <2,3,73,[59,83]>,
    <3,4,23,[19,31]>
];
for certificate in certificates do
    a, b, torsion_prime, reduction_primes := Explode(certificate);
    f := 25*(a*t^3-b)^2 - 16*(a*t^5-b)*(a*t-b);
    expected_order := a eq 3 and b eq 4 select 72 else 720;
    assert IsIrreducible(f);
    assert Order(GaloisGroup(f)) eq expected_order;
    C := HyperellipticCurve(f);
    pts := Points(C : Bound := 200);
    rows := [];
    for p in [torsion_prime] cat reduction_primes do
        F := GF(p);
        T := PolynomialRing(F);
        fp := T!f;
        assert Degree(fp) eq 6 and Degree(GCD(fp,Derivative(fp))) eq 0;
        Cp := HyperellipticCurve(fp);
        Jp := Jacobian(Cp);
        order := #Jp;
        if p eq torsion_prime then
            assert IsOdd(order);
            continue;
        end if;
        assert order mod 4 eq 2;
        basep := Cp![1,F!(3*a),0];
        images := [(order div 2)*(Cp![F!P[1],F!P[2],F!P[3]] - basep) : P in pts];
        Append(~rows,[GF(2)!(Q ne Jp!0 select 1 else 0) : Q in images]);
    end for;
    rank := Rank(Matrix(GF(2),rows));
    assert rank ge 2;
    printf "FINITE-FIELD LOWER %o %o %o\n",a,b,rank;
end for;

// Force the rational Rosati-symmetric endomorphisms to be scalars.
picard_certificates := [
    <1,2,13,21,17,7>, <1,3,11,53,17,13>, <1,4,11,53,19,6>,
    <1,6,13,21,17,13>, <1,12,19,33,31,41>, <2,3,11,53,19,33>,
    <3,4,19,6,29,89>
];
for certificate in picard_certificates do
    a, b, p1, d1, p2, d2 := Explode(certificate);
    f := 25*(a*t^3-b)^2 - 16*(a*t^5-b)*(a*t-b);
    assert d1 ne d2 and IsSquarefree(d1) and IsSquarefree(d2);
    for pair in [<p1,d1>,<p2,d2>] do
        p, d := Explode(pair);
        F := GF(p);
        T := PolynomialRing(F);
        fp := T!f;
        assert Degree(fp) eq 6 and Degree(GCD(fp,Derivative(fp))) eq 0;
        euler := R!EulerFactor(Jacobian(HyperellipticCurve(fp)));
        assert Degree(euler) eq 4 and IsIrreducible(euler);
        discriminant := Coefficient(euler,1)^2-4*(Coefficient(euler,2)-2*p);
        assert IsSquare(discriminant/d) and discriminant gt 0;
    end for;
end for;
print "VERIFIED SEVEN RATIONAL NERON-SEVERI RANKS";

// The exceptional sextic gives eight quartic twists over a degree-six field.
// A quartic norm kills the rational scalar ambiguity in the fake Selmer set.
f := 25*(3*t^3-4)^2 - 16*(3*t^5-4)*(3*t-4);
L<s> := NumberField(t^2+5);
S<x> := PolynomialRing(L);
g := x^3 + (32-20*s)/27*x^2 + (-56+8*s)/27*x + (-4+16*s)/27;
g_conjugate := x^3 + (32+20*s)/27*x^2 + (-56-8*s)/27*x + (-4-16*s)/27;
assert 81*g*g_conjugate eq S!f;

K<root> := NumberField(f);
S<x> := PolynomialRing(K);
factors := Factorization(S!f);
assert Sort([Degree(item[1]) : item in factors]) eq [1,2,3];
quartic := &*[item[1] : item in factors | Degree(item[1]) ne 2];
assert Evaluate(quartic,root) eq 0;
selmer, selmer_map := TwoCoverDescent(HyperellipticCurve(f) : PrimeBound := 30);
A<theta> := Domain(selmer_map);
Q<xi> := quo<S | quartic>;
projection := hom<A -> Q | xi>;
twists := [];
for class in selmer do
    lift := class @@ selmer_map;
    assert selmer_map(lift) eq class;
    gamma := K!Norm(projection(lift));
    if not &or[IsSquare(gamma/existing) : existing in twists] then
        Append(~twists,gamma);
    end if;
end for;
assert #selmer eq 8 and #twists eq 8;
for gamma in twists do
    curve := HyperellipticCurve(gamma*quartic);
    E := EllipticCurve(curve,curve![root,0,1]);
    assert Discriminant(E) ne 0;
end for;
print "VERIFIED EIGHT LENGTH-FIVE ELLIPTIC COVERS FOR RATIO 4/3";

// The defect ratio forces t = (m+3)/(n+3) to be 6 mod 12.
// On a residue disk, a sufficiently small Taylor remainder preserves square class.
defects := [];
for n in [0..11] do
    entries := [n+i : i in [1..5]];
    Append(~defects,(&*entries) div LCM(entries));
end for;
assert {<n,m> : n,m in [0..11] | 3*defects[m+1] eq 4*defects[n+1]} eq
    {<2,3>,<4,3>,<8,3>,<10,3>};
O := MaximalOrder(K);
for p in [2,3] do
    primes := [item[1] : item in Decomposition(O,p)];
    residue := p eq 2 select 2 else 0;
    step := p eq 2 select 4 else 3;
    modulus := p eq 2 select 2^8 else 3^5;
    remaining := [];
    for gamma in twists do
        for t0 in [residue..modulus-1 by step] do
            expansion := Evaluate(quartic,t0+modulus*x);
            value := Coefficient(expansion,0);
            assert value ne 0;
            blocked := false;
            for prime in primes do
                threshold := Valuation(value,prime)+2*Valuation(K!2,prime);
                stable := &and[
                    Coefficient(expansion,j) eq 0 or
                    Valuation(Coefficient(expansion,j),prime) gt threshold
                    : j in [1..4]
                ];
                if stable and not IsLocalSquare(gamma*value,prime) then
                    blocked := true;
                    break;
                end if;
            end for;
            if not blocked then
                Append(~remaining,gamma);
                break;
            end if;
        end for;
    end for;
    twists := remaining;
    assert #twists eq (p eq 2 select 3 else 1);
end for;
assert IsSquare(Evaluate(f,18/17));
assert IsSquare(twists[1]/Evaluate(quartic,18/17));
print "VERIFIED ONE LENGTH-FIVE COVER SURVIVES THE STARTING RESIDUES";

// Certify the full Mordell-Weil groups and compute the original cubic maps.
// The real branch at infinity has V/U equal to the positive cube root of b/a.
// The degree-seven identities give a uniform bound for the naive-height change.
function DuplicationDifferenceExponent(E)
    b2,b4,b6,b8 := Explode(bInvariants(E));
    R<t> := PolynomialRing(Rationals());
    f := t^4-b4*t^2-2*b6*t-b8;
    g := 4*t^3+b2*t^2+2*b4*t+b6;
    basis := [t^i*f : i in [0..3]] cat [t^i*g : i in [0..3]];
    A := Matrix(Rationals(),[[Coefficient(v,i) : i in [0..7]] : v in basis]);
    AI := A^-1;
    endpoints := [Eltseq(AI[i]) : i in [1,8]];
    d := LCM([Denominator(c) : c in endpoints[1] cat endpoints[2]]);
    bezout := Maximum([&+[Abs(c)*d : c in coeff] : coeff in endpoints]);
    upper := Maximum([&+[Abs(c) : c in Coefficients(v)] : v in [f,g]]);
    return #Intseq(Integers()!Maximum(bezout,upper),2);
end function;

function ScaledHeightEstimate(P,j)
    x := (2^j*P)[1];
    A := Numerator(x);
    B := Denominator(x);
    return (#Intseq(Maximum(Abs(A),B),2)-1)/4^j;
end function;

P<u,v,w> := ProjectiveSpace(Rationals(),2);
R<t> := PolynomialRing(Rationals());
models := [
    <1,2,[-1,-65,261],[[13,-38],[-4,21],[-1,-18]],
        [6,12,17],[-60,-60,-90]>,
    <2,5,[1,-1633,32963],[[-7,210],[23,-90],[839/25,16338/125]],
        [24,60,83],[-600,-600,-1050]>,
    <1,5,[-1,-408,6912],[[12,-60],[-18,-90],[-3,-90]],
        [6,30,42],[-150,-150,-450]>,
    <1,10,[1,-1633,97763],[[-13,342],[14,279],[-37,-330]],
        [6,60,83],[-300,-300,-1650]>
];
for model in models do
    a, b, invariants, coordinates, infinity_x, infinity_y := Explode(model);
    C := Curve(P,a*v*(v+4*w)*(v+6*w) - b*u*(u+4*w)*(u+6*w));
    assert IsNonsingular(C);
    E0, phi := EllipticCurve(C,C![0,0,1]);
    E, mu := MinimalModel(E0);
    assert aInvariants(E) eq [0,invariants[1],0,invariants[2],invariants[3]];
    cubic_map := phi*mu;
    G, image, rank_certified, group_certified := MordellWeilGroup(E);
    assert rank_certified and group_certified;
    assert Invariants(G) eq [0,0,0];
    pts := [E![xy[1],xy[2],1] : xy in coordinates];
    generated := [image(g) : g in Generators(G)];
    // Express the fixed basis in whichever certified basis Magma returns.
    bound := 4;
    repeat
        multiples := [[j*point : j in [-bound..bound]] : point in generated];
        change := [[Integers()|] : point in pts];
        for i,j in [1..2*bound+1] do
            sum := multiples[1][i]+multiples[2][j];
            for k in [1..#pts] do
                ix := Index(multiples[3],pts[k]-sum);
                if ix ne 0 then
                    change[k] := [i-bound-1,j-bound-1,ix-bound-1];
                end if;
            end for;
        end for;
        bound *:= 2;
    until &and[not IsEmpty(row) : row in change];
    assert Abs(Determinant(Matrix(Integers(),change))) eq 1;
    printf "MORDELL-WEIL %o %o %o\n",a,b,aInvariants(E);
    printf "BASIS %o\n",pts;

    // Bound the error of the canonical-height pairing in units of log(2).
    q := DuplicationDifferenceExponent(E);
    j := 5;
    vals := [ScaledHeightEstimate(pt,j) : pt in pts];
    h_approx := Matrix(Rationals(), [
        [i eq k select vals[i] else
            (ScaledHeightEstimate(pts[i]+pts[k],j)-vals[i]-vals[k])/2 : k in [1..3]]
        : i in [1..3]
    ]);
    eps := (1+q/3)/4^j;
    corrected := h_approx - (4*eps+1/100)*IdentityMatrix(Rationals(),3);
    assert &and[Determinant(Submatrix(corrected,1,1,i,i)) gt 0 : i in [1..3]];
    printf "EXACT HEIGHT %o %o %o\n",a,b,q;

    printf "MAP %o %o\n",a,b;
    print DefiningPolynomials(cubic_map);
    ok, inverse_map := IsInvertible(cubic_map);
    assert ok;
    print DefiningPolynomials(inverse_map);
    K<root> := NumberField(t^3-b/a);
    EK := BaseChange(E,K);
    infinity := EK![Evaluate(g,[K!1,root,K!0]) : g in DefiningPolynomials(cubic_map)];
    assert infinity[3] eq 1;
    assert infinity[1] eq &+[infinity_x[j]*root^(3-j) : j in [1..3]];
    assert infinity[2] eq &+[infinity_y[j]*root^(3-j) : j in [1..3]];
    printf "INFINITY %o\n",infinity;

    // Compare invariant differentials at (-4,-6), where dV/dU = -2b/(3a).
    pols := DefiningPolynomials(cubic_map);
    point := [-4,-6,1];
    slope := -2*b/(3*a);
    values := [Evaluate(g,point) : g in pols];
    dvalues := [Evaluate(Derivative(g,1)+slope*Derivative(g,2),point) : g in pols];
    Y := values[2]/values[3];
    dX := (dvalues[1]*values[3]-dvalues[3]*values[1])/values[3]^2;
    assert aInvariants(E)[1] eq 0 and aInvariants(E)[3] eq 0;
    assert 12*a*dX/(2*Y) eq 2;
    assert Discriminant(E) lt 0;

    // With W = 1 and 0 < V < 4U, each scaled term is at most its weight times U^2.
    assert pols[3] eq (MonomialCoefficient(pols[3],u^2)/b)*u*(b*u-a*v);
    assert TotalDegree(pols[1]) eq 2 and TotalDegree(pols[3]) eq 2;
    d := LCM([Denominator(c) : c in Coefficients(pols[1]) cat Coefficients(pols[3])]);
    H := Maximum([
        &+[Abs(d*MonomialCoefficient(g,m))*4^Degree(m,2) : m in Monomials(g)]
        : g in [pols[1],pols[3]]
    ]);
    assert q le 60 and H le 90618;
    printf "HEIGHT COEFFICIENT %o %o %o\n",a,b,H;
end for;

print "VERIFIED SEVEN GENUS-TWO RANK LOWER BOUNDS AND FOUR CUBIC GROUPS";
