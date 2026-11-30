\\ Certify good reduction of the septics and branch data of the trigonal quotients.
x = 'x; z = 'z; u = 'u; t = 't;
F = x * (x^2-1) * (x^2-4) * (x^2-9);
R = polresultant(deriv(F), F-z, x);
if(R != 823543*z^6 - 8131898880*z^4 + 5276639821824*z^2 - 619173642240000, error("critical polynomial"));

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
read("length_seven_frobenius_data.gp");
frobenius_from_counts(p, counts) = {
  my(trace = vector(6,j,p^j+1-counts[j]), coefficients = vector(13,j,j==1));
  for(j=1,6, coefficients[j+1] = -sum(k=1,j,trace[k]*coefficients[j+1-k])/j);
  for(j=7,12, coefficients[j+1] = p^(j-6)*coefficients[13-j]);
  Pol(coefficients,x);
}
{
  my(simple_ratios = [], orders = [], real_discriminants = []);
  if(apply(data -> data[1], length_seven_counts) != [11,13,17], error("point count primes"));
  for(i = 1, #length_seven_counts,
    my(p = length_seven_counts[i][1], cases = length_seven_counts[i][2]);
    my(count_ratios = Set(apply(data -> data[2]/data[1], cases)));
    if(#cases != #ratios || count_ratios != ratios, error("point count ratios"));
    for(j = 1, #cases,
      my(c = cases[j][2]/cases[j][1], frob, real_factors);
      if(poldegree(gcd(Mod(1,p)*R, subst(Mod(1,p)*R,z,Mod(c,p)*z))) != 0, next);
      frob = frobenius_from_counts(p, cases[j][3]);
      if(polisirreducible(frob), simple_ratios = setunion(simple_ratios, [c]));
      if(c != 5, next);
      orders = concat(orders, subst(frob,x,1));
      if(p == 13, next);
      if(!polisirreducible(frob), error(Str("Frobenius irreducibility at ", p)));
      real_factors = factor(polresultant(frob,x^2-z*x+p,x));
      if(matsize(real_factors)[1] != 1 || real_factors[1,2] != 2
          || poldegree(real_factors[1,1]) != 6 || polgalois(real_factors[1,1])[1] != 720,
        error(Str("real Frobenius field at ", p)));
      real_discriminants = concat(real_discriminants, nfdisc(real_factors[1,1]));
    );
  );
  if(simple_ratios != ratios, error("simple reduction check"));
  print("Irreducible Frobenius at a good prime for every ratio.");
  if(orders != [10494744,20803743,88811768] || gcd(orders) != 1,
    error("ratio-five torsion check"));
  for(i = 1, 3,
    my(p = length_seven_counts[i][1]);
    if(gcd(orders[i%3+1],orders[(i+1)%3+1]) % p == 0,
      error(Str("ratio-five torsion at ", p)));
  );
  if(real_discriminants != [8272423197333,143284424454954117],
    error("ratio-five real field discriminants"));
  print("Ratio 5: Jacobian orders ", orders, ", real field discriminants ", real_discriminants);
}
