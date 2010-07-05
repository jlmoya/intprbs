mode(1)
//
// Demo of intprb_crudeld.sci
//

// A basic example
function r = sumfunction (m,n,x)
// sum of n variables
// Expectation = 0, Variance = 1
v = n/12
e = n/2
r = sqrt(1/v) * (sum(x,"c") - e)
endfunction
n = 10;
integr = intprb_crudeld ( sumfunction , n )
halt()   // Press return to continue
 
// Customize the Low Discrepancy sequence
dim_num = 10;
ldseq = "haltonf";
integr = intprb_crudeld ( sumfunction , dim_num , ldseq );
halt()   // Press return to continue
 
// Customize the bounds
// integral_10^30 sqrt(x)  = 88.46266043324404
// E(f) = integral_10^30 sqrt(x)  * 1/20 = 4.423133021662201
// V(f) = integral_10^30 (sqrt(x) - 4.423133021662201 )^2 * 1/20 = 0.4358942726814049
function r = sqrtfunction (m,n,x)
r = sqrt(x)
endfunction
n = 1;
callf = [];
ldseq = [];
lowb = 10;
uppb = 30;
integr = intprb_crudeld ( sqrtfunction , n , callf , ldseq , lowb , uppb )
halt()   // Press return to continue
 
// Customize the low Discrepancy sequence.
// Uses our own generator (here, a basic random number generator).
function u = shragerand ( m , n )
global shrageseed
u = zeros(m,n)
for k = 1 : m
for i = 1 : n
[ value , shrageseed ] = intprb_shragerandom ( shrageseed );
u(k,i) = value
end
end
endfunction
global shrageseed;
shrageseed = 123456;
dim_num = 3;
callf = 1000;
integr = intprb_crudeld ( sumfunction , dim_num , shragerand )
halt()   // Press return to continue
 
// Customize randgen, which has additionnal parameters.
function u = mygen ( m , n , seed , gentype )
grand ( "setgen" , gentype )
grand ( "setsd" , seed )
u = grand ( m , n , "def" )
endfunction
dim_num = 3;
ldseq = list(mygen,123456,"urand");
integr = intprb_crudeld ( sumfunction , dim_num , ldseq )
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_crudeld.sce";
dname = get_absolute_file_path(filename);
editor ( dname + filename );
