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
