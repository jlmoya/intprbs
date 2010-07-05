// Copyright (C) 2010 - DIGITEO - Michael Baudin
//
// This file must be used under the terms of the GNU LGPL license.





// <-- JVM NOT MANDATORY -->
// <-- ENGLISH IMPOSED -->


//
// assert_close --
//   Returns 1 if the two real matrices computed and expected are close,
//   i.e. if the relative distance between computed and expected is lesser than epsilon.
// Arguments
//   computed, expected : the two matrices to compare
//   epsilon : a small number
//
function flag = assert_close ( computed, expected, epsilon )
  if ( and(expected==0.0) ) then
    shift = norm(computed-expected);
  else
    shift = norm(computed-expected)/norm(expected);
  end
  if ( shift < epsilon ) then
    flag = 1;
  else
    flag = 0;
  end
  if flag <> 1 then pause,end
endfunction
//
// assert_equal --
//   Returns 1 if the two real matrices computed and expected are equal.
// Arguments
//   computed, expected : the two matrices to compare
//   epsilon : a small number
//
function flag = assert_equal ( computed , expected )
  if ( and ( computed==expected ) ) then
    flag = 1;
  else
    flag = 0;
  end
  if flag <> 1 then pause,end
endfunction
////////////////////////////////////////

function r = sumfunction (m,n,x)
  // sum of n variables
  // Expectation = 0, Variance = 1
  // Reference
  //   "Computational investigations of low-discrepancy sequences", Kocis,
  //   L. and Whiten, W. J. 1997. ACM Trans. Math. Softw. 23, 2 (Jun. 1997),
  //   266-294. 
  //   This is function F1.

    // The function value
    // The expectation of f (before scaling)
    v = n/12
    // The variance of f (before scaling)
    e = n/2
    r = sqrt(1/v) * (sum(x,"c") - e)
endfunction
//
stacksize("max")
//
//////////////////////////////////////////
//
// Test with default settings
grand("setsd",123456);
dim_num = 10;
[ integr , accur , varf , evalf , iter ] = intprb_montecarlo ( sumfunction , dim_num );
assert_close ( integr , 0 , 1.e-1 );
assert_equal ( accur < 1.e-1 , %t );
assert_equal ( varf < 10 , %t );
assert_equal ( evalf > 1.e3 , %t );
assert_equal ( iter==5 , %t );
//
// Test with customized maximum number of evaluations
grand("setsd",123456);
dim_num = 10;
maxevalf = 10000;
lowb = [];
uppb = [];
[ integr , accur , varf , evalf , iter ] = intprb_montecarlo ( sumfunction , dim_num , lowb , uppb , maxevalf );
assert_close ( integr , 0 , 1.e-1 );
assert_equal ( accur < 1.e-1 , %t );
assert_equal ( varf < 10 , %t );
assert_equal ( evalf == maxevalf , %t );
//
// Test with customized minimum number of evaluations
grand("setsd",123456);
dim_num = 10;
maxevalf = 1.e3;
minevalf = 1.e3;
lowb = [];
uppb = [];
[ integr , accur , varf , evalf , iter ] = intprb_montecarlo ( sumfunction , dim_num , lowb , uppb , maxevalf , minevalf );
assert_close ( integr , 0 , 1.e-1 );
assert_equal ( accur < 1.e-1 , %t );
assert_equal ( varf < 10 , %t );
assert_equal ( evalf == minevalf , %t );
//
// Test verbose
grand("setsd",123456);
dim_num = 10;
lowb = [];
uppb = [];
maxevalf = [];
minevalf = [];
tolrel = [];
tolabs = [];
factsig = [];
randgen = [];
[ integr , accur , varf , evalf , iter ] = intprb_montecarlo ( sumfunction , dim_num , lowb , uppb , maxevalf , minevalf , tolrel , tolabs , factsig , randgen , %t );
assert_close ( integr , 0 , 1.e-1 );
assert_equal ( accur < 1.e-1 , %t );
assert_equal ( varf < 10 , %t );
assert_equal ( evalf > 1.e3 , %t );
//
// Test tolrel
grand("setsd",123456);
dim_num = 10;
lowb = [];
uppb = [];
maxevalf = 1.e5;
minevalf = [];
tolrel = 1.e-3;
[ integr , accur , varf , evalf , iter ] = intprb_montecarlo ( sumfunction , dim_num , lowb , uppb , maxevalf , minevalf , tolrel );
assert_close ( integr , 0 , 1.e-2 );
assert_equal ( accur < 1.e-2 , %t );
assert_equal ( varf < 10 , %t );
assert_equal ( evalf > 1.e4 , %t );
//
// Test tolabs
grand("setsd",123456);
dim_num = 10;
lowb = [];
uppb = [];
maxevalf = 1.e5;
minevalf = [];
tolrel = [];
tolabs = 1.e-3;
[ integr , accur , varf , evalf , iter ] = intprb_montecarlo ( sumfunction , dim_num , lowb , uppb , maxevalf , minevalf , tolrel , tolabs );
assert_close ( integr , 0 , 1.e-2 );
assert_equal ( accur < 1.e-2 , %t );
assert_equal ( varf < 10 , %t );
assert_equal ( evalf > 1.e4 , %t );
// TODO : factsig, randgen.
//
// Test with customized bounds
// integral_10^30 sqrt(x) = 88.462660433244027144734
// integral_10^30 (sqrt(x) - 88.462660433244027144734 )^2 = 141261.56123669446
function r = sqrtfunction (m,n,x)
  r = sqrt(x)
endfunction
grand("setsd",123456);
dim_num = 1;
lowb = 10;
uppb = 30;
[ integr , accur , varf , evalf , iter ] = intprb_montecarlo ( sqrtfunction , dim_num , lowb , uppb );
//[ integr , accur , varf , evalf , iter ] = intprb_montecarlo ( sqrtfunction , dim_num , lowb , uppb , [] , [] , [] , [] , [] , [] , %t );
assert_close ( integr , 88.462660433244027 , 1.e-2 );
assert_equal ( accur < 1 , %t );
assert_equal ( varf < 1.e3 , %t ); // 174.46067
assert_equal ( evalf > 1.e3 , %t );
//
// Test factsig
grand("setsd",123456);
dim_num = 10;
lowb = [];
uppb = [];
maxevalf = [];
minevalf = [];
tolrel = [];
tolabs = 1.e-1;
factsig = 3;
[ integr , accur , varf , evalf , iter ] = intprb_montecarlo ( sumfunction , dim_num , lowb , uppb , maxevalf , minevalf , tolrel , tolabs , factsig );
// If not customized, it would be 500
assert_equal ( evalf == 10000 , %t ); 

