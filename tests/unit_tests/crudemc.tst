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
[ integr , accur , varf ] = intprb_crudemc ( sumfunction , dim_num );
assert_close ( integr , 0 , 1.e-1 );
assert_equal ( accur < 2.e-1 , %t );
assert_close ( varf , 1 , 1.e-1 );
//
// Customize callf
grand("setsd",123456);
dim_num = 10;
callf = 1.e5;
[ integr , accur , varf ] = intprb_crudemc ( sumfunction , dim_num , callf );
assert_close ( integr , 0 , 1.e-2 );
assert_equal ( accur < 1.e-2 , %t );
assert_close ( varf , 1 , 1.e-2 );
//
// Test with customized bounds
// integral_10^30 sqrt(x)  = 88.46266043324404
// E(f) = integral_10^30 sqrt(x)  * 1/20 = 4.423133021662201
// V(f) = integral_10^30 (sqrt(x) - 4.423133021662201 )^2 * 1/20 = 0.4358942726814049
function r = sqrtfunction (m,n,x)
  r = sqrt(x)
endfunction
grand("setsd",123456);
dim_num = 1;
callf = [];
lowb = 10;
uppb = 30;
[ integr , accur , varf ] = intprb_crudemc ( sqrtfunction , dim_num , callf , lowb , uppb );
assert_close ( integr , 88.462660433244027 , 1.e-2 );
assert_equal ( accur < 2.e-1 , %t );
assert_close ( varf , 0.4358942726814049 , 1.e-1 );
//
// Customize randgen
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
lowb = [];
uppb = [];
[ integr , accur , varf ] = intprb_crudemc ( sumfunction , dim_num , callf , lowb , uppb , shragerand );
assert_close ( integr , 0 , 1.e-1 );
assert_equal ( accur < 1.e-1 , %t );
assert_close ( varf , 1 , 1.e-1 );

//
// Customize randgen, which has additionnal parameters
function u = mygen ( m , n , seed , gentype )
  grand ( "setgen" , gentype )
  grand ( "setsd" , seed )
  u = grand ( m , n , "def" )
endfunction
dim_num = 3;
callf = 1000;
lowb = [];
uppb = [];
randgen = list(mygen,123456,"urand");
[ integr , accur , varf ] = intprb_crudemc ( sumfunction , dim_num , callf , lowb , uppb , randgen );
assert_close ( integr , 0 , 1.e-1 );
assert_equal ( accur < 1.e-1 , %t );
assert_close ( varf , 1 , 1.e-1 );

//
// Customize the function :
// use a function which has additionnal parameters.
function r = sumfunction2 (m,n,x,e,v)
    r = sqrt(1/v) * (sum(x,"c") - e)
endfunction
dim_num = 3;
callf = 1000;
lowb = [];
uppb = [];
func = list(sumfunction2,dim_num/2,dim_num/12);
[ integr , accur , varf ] = intprb_crudemc ( sumfunction , dim_num );
assert_close ( integr , 0 , 1.e-1 );
assert_equal ( accur < 1.e-1 , %t );
assert_close ( varf , 1 , 1.e-1 );

