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
grand("setsd",123456);
n = 10;
integr = intprb_crudeld ( sumfunction , n )
halt()   // Press return to continue
 
// Customize the bounds
// integral_10^30 sqrt(x)  = 88.46266043324404
// E(f) = integral_10^30 sqrt(x)  * 1/20 = 4.423133021662201
// V(f) = integral_10^30 (sqrt(x) - 4.423133021662201 )^2 * 1/20 = 0.4358942726814049
function r = sqrtfunction (m,n,x)
r = sqrt(x)
endfunction
grand("setsd",123456);
n = 1;
callf = [];
lowb = 10;
uppb = 30;
integr = intprb_crudeld ( sqrtfunction , n , callf , lowb , uppb )
halt()   // Press return to continue
 
// Customize the random number generator
function r = shragerand ( m , n )
global shrageseed
r = zeros(m,n)
for k = 1 : m
for i = 1 : n
[ value , shrageseed ] = intprb_shragerandom ( shrageseed );
r(k,i) = value
end
end
endfunction
global shrageseed;
shrageseed = 123456;
n = 3;
callf = 100;
lowb = [];
uppb = [];
integr = intprb_crudeld ( sumfunction , n , callf , lowb , uppb , shragerand )
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_crudeld.sce";
dname = get_absolute_file_path(filename);
editor ( dname + filename );
