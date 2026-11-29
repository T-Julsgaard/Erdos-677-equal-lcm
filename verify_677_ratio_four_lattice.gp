\\ Load after the matrix produced by verify_677_ratio_four_lattice.py.
\\ The Python verifier encloses the logarithms and checks the centered search.
{
my(scale_bits=15104, coefficient_bits=3745, index_bits=938, search_bits=23479);
my(scale=2^scale_bits, A=lattice_rows~);
if(matsize(A)!=[8,8] || A[1..6,1..6]!=matid(6) || A[1..6,7..8]!=matrix(6,2)
    || A[7..8,7..8]!=scale*matid(2), error("Invalid lattice matrix"));
my(T=qflll(A), B=A*T, G=B~*B);
if(abs(matdet(T))!=1, error("LLL did not preserve the integer lattice"));
my(previous=1, lower=2*scale_bits);
for(j=1,8,
    my(d=matdet(G[1..j,1..j]), q=d\previous);
    if(q<=0, error("Nonpositive Gram quotient"));
    lower=min(lower,logint(q,2)\2);
    previous=d;
);
if(lower<coefficient_bits+6 || scale_bits+index_bits+9-lower>2*search_bits,
    error("Insufficient lattice separation"));
print("Certified lattice length at least 2^",lower," and X < 2^",(scale_bits+index_bits+9-lower)/2,".");
print("Ratio four is excluded by the verified centered search.");
}
