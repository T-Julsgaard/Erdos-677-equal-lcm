\\ Run after verify_677_cover_local_descent.gp.
\\ Verify four independent points on the surviving length-five cover.
default(recover, 0); \\ A failed check stops gp with exit status 1.

from_cover_power_basis(v) = Mod(Polrev(v,y),K.pol);
{require(K.pol == y^6-6*y^4-6*y^3+54*y^2-12*y+14,
    "the point coordinates use a different power basis");}

{third_point = apply(from_cover_power_basis, [
    [32821882576/93124583577, 1743079279360/1583117920809, 16138620112/93124583577,
        -159134915648/1583117920809, -69648807856/1583117920809, 277589488/1583117920809],
    [45088639388979200, -90962931402156800, 5045859035920640, -500272000847360,
        -5080050580816960, -2737758795544640]/111177622224653643
]);}
{fourth_point = apply(from_cover_power_basis, [
    [284682824608/175901991201, 140700726176/175901991201, 1033172786080/175901991201,
        34916972096/175901991201, -10318001968/10347175953, -63218037424/175901991201],
    [163138357329920/16945225152363, -3289061985172480/457521079113801, 17403523895434240/457521079113801,
        -137120457547520/152507026371267, -3751363235890240/457521079113801, -1313872242882560/457521079113801]
]);}

odd_index_points = [P,R,third_point,fourth_point];
for(i = 1, #odd_index_points, require(ellisoncurve(E,odd_index_points[i]),"invalid global point"));
require(#nfroots(K,original_polynomial)==0, "unexpected rational 2-torsion");
local_classes = Mat(apply(pt -> local_vector(dyadic_data,embed(pt[1])-division_root),odd_index_points));
require(matrank(local_classes)==4 && matsize(selmer_space)==[42,4], "rank was not determined");
print("Verified rank four and a four-point subgroup of odd index.");
