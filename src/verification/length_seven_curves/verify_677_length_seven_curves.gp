\\ Certify good reduction of the septics and branch data of the trigonal quotients.
default(recover, 0); \\ A failed check stops gp with exit status 1.
x = 'x; z = 'z; u = 'u; t = 't;
F = x * (x^2-1) * (x^2-4) * (x^2-9);
R = polresultant(deriv(F), F-z, x);
if(R != 823543*z^6 - 8131898880*z^4 + 5276639821824*z^2 - 619173642240000, error("critical polynomial"));

\\ Control the components meeting the ratio-five cusps away from 2, 3, 5, 7.
{
  my(bad = factor(abs(polresultant(R,subst(R,z,5*z),z))));
  if(bad[,1] != [2,3,5,7,61,2730239]~, error("ratio-five critical support"));
  forstep(i=5,6,1,
    my(p = bad[i,1], Rp = Mod(1,p)*R);
    if(poldegree(gcd(Rp,deriv(Rp))) != 0 || poldegree(gcd(Rp,subst(Rp,z,5*z))) != 2,
      error(Str("ratio-five critical values at ", p)));
  );
  my(t_cusps = t^7-5);
  if(valuation(subst(t_cusps,t,5),7) != 1, error("ratio-five Eisenstein shift"));
  forprime(p=2,3,
    my(degrees = vecsort(Vec(apply(poldegree, factor(Mod(1,p)*t_cusps)[,1]))));
    if(degrees != if(p == 2,[1,3,3],[1,6]), error(Str("ratio-five cusp degrees at ",p)));
  );
  print("5: critical support and cusp place degrees verified");
}

ratios = Set(concat(vector(5, i, concat(vector(3, j, vector(3, k, 2^(i-3)*3^(j-2)*5^(k-2)))))));
ratios = select(c -> c > 1, ratios);
if(#ratios != 22, error("ratio count"));
{
  for(i = 1, #ratios,
    my(c = ratios[i], good = 0, cubic, discriminant, factors);
    forprime(p = 11, 17,
      if(poldegree(gcd(Mod(1,p)*R, subst(Mod(1,p)*R, z, Mod(c,p)*z))) == 0,
        good = p;
        break;
      );
    );
    if(!good, error(Str("no good prime for ", c)));
    cubic = (t^7-c)*u^3 - 14*(t^5-c)*u^2 + 49*(t^3-c)*u - 36*(t-c);
    if(subst(cubic,t,c) != (c^7-c)*u*(u-7/(c^2+c+1))*(u-7/(c^2-c+1)),
      error(Str("fiber at t = ", c)));
    discriminant = poldisc(cubic, u);
    if(poldegree(discriminant) != 16, error(Str("branch degree at ", c)));
    factors = factor(discriminant);
    if(c == 5,
      if(matsize(factors)[1] != 2 || subst(discriminant,t,-2) != 0
          || vecsort(apply(poldegree, factors[,1])) != [1,15]~ || factors[,2] != [1,1]~,
        error("branch factors at ratio 5"));
    ,
      if(matsize(factors)[1] != 1 || factors[1,2] != 1, error(Str("branch factors at ", c)));
    );
    print(c, ": good prime ", good, ", branch factor degrees ", Vec(apply(poldegree, factors[,1])));
  );
}

\\ Replay the point counts with verify_677_length_seven_frobenius.cjs.
read("length_seven_curves/length_seven_frobenius_data.gp");
frobenius_from_traces(p, traces) = {
  my(g = #traces, coefficients = vector(2*g+1,j,j==1));
  for(j=1,g, coefficients[j+1] = -sum(k=1,j,traces[k]*coefficients[j+1-k])/j);
  for(j=g+1,2*g, coefficients[j+1] = p^(j-g)*coefficients[2*g+1-j]);
  Pol(coefficients,x);
}
frobenius_from_counts(p, counts) = frobenius_from_traces(p, vector(#counts,j,p^j+1-counts[j]));
{
  if(apply(data -> data[1], length_seven_counts) != [11,13,17,19], error("point count primes"));
  for(i = 1, #length_seven_counts,
    my(cases = length_seven_counts[i][2]);
    my(count_ratios = Set(apply(data -> data[2]/data[1], cases)));
    if(#cases != #ratios || count_ratios != ratios, error("point count ratios"));
  );
  for(i = 1, #ratios,
    my(c = ratios[i], orders = [], split_cusp_orders = [], real_discriminants = []);
    for(j = 1, #length_seven_counts,
      my(p = length_seven_counts[j][1], cases = length_seven_counts[j][2], row);
      my(frob, quotient_factors, cyclotomic_orders, real_factors);
      if(poldegree(gcd(Mod(1,p)*R, subst(Mod(1,p)*R,z,Mod(c,p)*z))) != 0, next);
      row = select(data -> data[2]/data[1] == c, cases)[1];
      frob = frobenius_from_counts(p, row[3]);
      orders = concat(orders, subst(frob,x,1));
      my(cusp_residue_degree = znorder(Mod(p,7)));
      split_cusp_orders = concat(split_cusp_orders, polresultant(frob,x^cusp_residue_degree-1,x));
      if(!polisirreducible(frob), next);
      quotient_factors = factor(polresultant(frob,subst(frob,x,z*x),x));
      cyclotomic_orders = Vec(select(n -> n > 0, apply(poliscyclo, quotient_factors[,1])));
      if(cyclotomic_orders != [1], next);
      real_factors = factor(polresultant(frob,x^2-z*x+p,x));
      if(matsize(real_factors)[1] != 1 || real_factors[1,2] != 2
          || poldegree(real_factors[1,1]) != 6 || polgalois(real_factors[1,1])[1] != 720, next);
      real_discriminants = concat(real_discriminants, nfdisc(real_factors[1,1]));
    );
    if(#Set(real_discriminants) < 2, error(Str("need two distinct real fields at ", c)));
    my(torsion_bound = gcd(orders));
    my(expected_bound = if(c == 12, 8, if(c == 4/3, 4, if(c == 20 || c == 5/3, 2, 1))));
    if(torsion_bound != expected_bound,
      error(Str("torsion bound at ", c)));
    if(c == 5 && (orders != [10494744,20803743,88811768,120323308]
                  || real_discriminants[1..2] != [8272423197333,143284424454954117]),
      error("ratio-five Jacobian data"));
    my(cusp_bound = gcd(split_cusp_orders));
    my(expected_cusp_bound = if(c == 12, 64, if(c == 15/2, 416, if(c == 10 || c == 4/3, 16, 4))));
    if(expected_cusp_bound % cusp_bound, error(Str("cusp splitting field torsion at ", c)));
    print(c, ": geometric Neron-Severi rank one, rational torsion order divides ", torsion_bound,
          ", cusp splitting field torsion order divides ", cusp_bound);
  );
}

\\ Replay the Prym traces with verify_677_length_seven_ratio_five_trace.py.
{
  if(#length_seven_prym_traces != 6, error("Prym reduction count"));
  for(i=1,#length_seven_prym_traces,
    my(data = length_seven_prym_traces[i], p = data[1], c = data[3]/data[2]);
    my(frob = frobenius_from_traces(p, data[4]), Rp = Mod(1,p)*R);
    my(factors = factor(frob), ratio_factors = factor(polresultant(frob,subst(frob,x,z*x),x)));
    if(poldegree(gcd(Rp,subst(Rp,z,Mod(c,p)*z))) != 0,
      error(Str("bad Prym reduction at ratio ", c, " and prime ", p)));
    if(vecsort(Vec(apply(poldegree, factors[,1]))) != data[5]
        || vecmin(factors[,2]) != 1 || vecmax(factors[,2]) != 1,
      error(Str("Prym Frobenius factors at ratio ", c, " and prime ", p)));
    if(Vec(select(n -> n > 0, apply(poliscyclo, ratio_factors[,1]))) != [1],
      error(Str("Prym Frobenius eigenvalue ratios at ratio ", c, " and prime ", p)));
    print(c, ": Prym at ", p, " has geometric Frobenius factor degrees ", data[5]);
  );
  for(i=1,#ratios,
    my(c = ratios[i], found = 0);
    for(j=1,#length_seven_prym_traces,
      my(data = length_seven_prym_traces[j], p = data[1]);
      my(candidate = Mod(c,p), representative = Mod(data[3]/data[2],p));
      if(data[5]==[18] && (candidate==representative || candidate==-representative
          || candidate*representative==1 || candidate*representative==-1),
        found = p; break;
      );
    );
    if(!found, error(Str("no geometrically simple Prym reduction at ratio ", c)));
  );
  print("Geometrically simple Pryms for all 22 ratios");
}
