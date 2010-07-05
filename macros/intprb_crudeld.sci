// Copyright (C) 2010 - DIGITEO - Michael Baudin
//
// This file must be used under the terms of the GNU LGPL license.

function [ integr , evalf ] = intprb_crudeld ( varargin )
  // Estimates a multidimensional integral using a Low Discrepancy sequence.
  //
  // Calling Sequence
  //   integr = intprb_crudeld ( func , n )
  //   integr = intprb_crudeld ( func , n , ldseq )
  //   integr = intprb_crudeld ( func , n , ldseq , callf )
  //   integr = intprb_crudeld ( func , n , ldseq , callf , lowb )
  //   integr = intprb_crudeld ( func , n , ldseq , callf , lowb , uppb )
  //   [ integr , evalf ] = intprb_crudeld ( ... )
  //
  // Parameters
  //   func : the function to be evaluated. If func is a list, the first element is expected to be a function and the remaining elements of the list are input arguments of the function, which are appended at the end.
  //   n: a 1 x 1 matrix of floating point integers, the spatial dimension.
  //   ldseq : a 1 x 1 matrix of strings, the name of the sequence (Default = "sobol").
  //   callf : a 1 x 1 matrix of floating point integers, the number of calls to the function (default = 1.e3)
  //   lowb : a n x 1 matrix of doubles, the lower bound of integration (default = zeros(n,1))
  //   uppb : a n x 1 matrix of doubles, the upper bound of integration (default = ones(n,1))
  //   randgen : a function, the random number generator. (default = grand)
  //   integr : a 1 x 1 matrix of doubles, the approximate value of the integral, the mean of the function.
  //   evalf : a 1 x 1 matrix of floating point integers, the actual number of function evaluations. We have evalf <= callf.
  //
  // Description
  // The algorithm uses a crude Low Discrepancy sequence to estimate the integral.
  // The "lowdisc" module must be installed to use this function.
  // To install this module, run 
  //
  // atomsInstall("lowdisc")
  //
  // then restart Scilab.
  //
  // The function should have header y = func( m , n , x ) where 
  // n is a floating point representing the spatial dimension, 
  // m is a floating point integer representing the number of experiments to perform and
  // x is a m x n matrix of doubles.
  // 
  // It might happen that the function requires additionnal 
  // arguments to be evaluated.
  // In this case, we can use the following feature.
  // The function func can also be a list, with header y = f ( m , n , x , a1 , a2 , ... ).
  // In this case the func variable should hold the list (f,a1,a2,...) and the 
  // input arguments a1, a2, will be automatically be appended at the 
  // end of the calling sequence of rg.
  //
  // Some low discrepancy sequences have an optimal number of experiments,
  // which may be different from callf. 
  // This number allows to reduce the discrepancy of the sequence.
  // When this optimal number is known, it is used, based on the "suggest" functions
  // provided in the Low Discrepancy module.
  // The output parameter evalf is the largest integer lower than callf which 
  // allows to get such an optimum discrepancy.
  //
  // If an optional input argument is equal to the empty matrix, it 
  // is set to its default value.
  //
  // TODO : add a configurable low discrepancy sequence - ldseq might be a list, 
  // where the first element is a function and remaining elements are input arguments.
  //
  // Examples
  // // A basic example
  // function r = sumfunction (m,n,x)
  //   // sum of n variables
  //   // Expectation = 0, Variance = 1
  //   v = n/12
  //   e = n/2
  //   r = sqrt(1/v) * (sum(x,"c") - e)
  // endfunction
  // grand("setsd",123456);
  // n = 10;
  // integr = intprb_crudeld ( sumfunction , n )
  //
  // // Customize the bounds
  // // integral_10^30 sqrt(x)  = 88.46266043324404
  // // E(f) = integral_10^30 sqrt(x)  * 1/20 = 4.423133021662201
  // // V(f) = integral_10^30 (sqrt(x) - 4.423133021662201 )^2 * 1/20 = 0.4358942726814049
  // function r = sqrtfunction (m,n,x)
  //   r = sqrt(x)
  // endfunction
  // grand("setsd",123456);
  // n = 1;
  // callf = [];
  // lowb = 10;
  // uppb = 30;
  // integr = intprb_crudeld ( sqrtfunction , n , callf , lowb , uppb )
  //
  // // Customize the random number generator
  // function r = shragerand ( m , n )
  //   global shrageseed
  //   r = zeros(m,n)
  //   for k = 1 : m
  //     for i = 1 : n
  //       [ value , shrageseed ] = intprb_shragerandom ( shrageseed );
  //       r(k,i) = value
  //     end
  //   end
  // endfunction
  // global shrageseed;
  // shrageseed = 123456;
  // n = 3;
  // callf = 100;
  // lowb = [];
  // uppb = [];
  // integr = intprb_crudeld ( sumfunction , n , callf , lowb , uppb , shragerand )
  //
  // Authors
  //   Michael Baudin - 2010 - DIGITEO
  //
  // Bibliography
  //    "Methods of Numerical Integration", Second Edition, Philip Davis, Philip Rabinowitz, Dover, 2007,
  //    GSL/src/monte/plain.c, "Gnu Scientific Library"
  //    genz/software/fort77/mvtexoh.f/RCRUDE, "Crude Monte-Carlo Algorithm with simple antithetic variates and weighted results on restart", Alan Genz

  [lhs, rhs] = argn();
  if ( rhs < 2 | rhs > 6 ) then
    errmsg = msprintf(gettext("%s: Unexpected number of input arguments : %d provided while the number of expected is between %d and %d."), "intprb_montecarlo", rhs, 2 , 6);
    error(errmsg)
  end
  //
  func = varargin(1)
  n = varargin(2)
  ldseq = "sobolf"
  if ( rhs >= 3 ) then
    if ( varargin(3) <> [] ) then
      ldseq = varargin(3)
    end
  end
  callf = 1.e3
  if ( rhs >= 4 ) then
    if ( varargin(4) <> [] ) then
      callf = varargin(4)
    end
  end
  lowb = zeros(n,1)
  if ( rhs >= 5 ) then
    if ( varargin(5) <> [] ) then
      lowb = varargin(5)
    end
  end
  uppb = ones(n,1)
  if ( rhs >= 6 ) then
    if ( varargin(6) <> [] ) then
      uppb = varargin(6)
    end
  end
  //
  // Check input arguments
  if ( n < 1 ) then
    errmsg = msprintf(gettext("%s: Unexpected number of dimensions : %d provided while a positive number is expected."), "intprb_crudeld", n);
    error(errmsg)
  end
  if ( callf < 1 ) then
    errmsg = msprintf(gettext("%s: Unexpected number of function calls : %d provided while a positive number is expected."), "intprb_crudeld", callf);
    error(errmsg)
  end
  if ( typeof(ldseq) <> "string" ) then
    errmsg = msprintf(gettext("%s: Unexpected randgen : a function or list is expected, but current type is %s."), "intprb_crudeld",typeof(randgen));
    error(errmsg)
  end
  if ( and ( type(func) <> [ 11 13 15 ] ) ) then
    errmsg = msprintf(gettext("%s: Unexpected func : a function or list is expected, but current type is %s."), "intprb_crudeld",typeof(func));
    error(errmsg)
  end
  //
  // Check that the lowdisc module is there
  isld = atomsIsLoaded("lowdisc")
  if ( ~isld ) then
    errmsg = msprintf(gettext("%s: The Low Discrepancy module is not installed. Type atomsInstall(""lowdisc"") to install this module, then restart Scilab."), "intprb_crudeld");
    error(errmsg)
  end
  //
  // Generate the experiments
  lds = lowdisc_new(ldseq);
  lds = lowdisc_configure(lds,"-dimension",n);
  select ldseq
  case "fauref"
    base = lowdisc_get(lds,"-faurefprime");
  case "faure"
    base = lowdisc_get(lds,"-faureprime");
  case "halton"
    // Nothing to do
  case "haltonf"
    // Nothing to do
  case "niederreiter-base-2"
    base = 2
  case "niederreiterf"
    base = lowdisc_niederbase ( n );
  case "reversehalton"
    // Nothing to do
  case "reversehaltonf"
    // Nothing to do
  case "sobol"
    // Nothing to do
  case "sobolf"
    // Nothing to do
  else
    lds = lowdisc_destroy(lds);
    msg = msprintf(gettext("%s: Cannot compute base: Unexpected sequence %s.") , "intprb_crudeld",ldseq);
    error ( msg )
  end
  if ( or ( ldseq == [ "faure" "fauref" ] ) ) then
    [evalf,skip,leap] = lowdisc_fauresuggest ( n , base , callf )
  elseif ( or ( ldseq == [ "halton" "haltonf" ] ) ) then
    [evalf,skip,leap] = lowdisc_haltonsuggest ( n , callf )
  elseif ( or ( ldseq == [ "niederreiter-base-2" "niederreiterf" ] ) ) then
    [evalf,skip,leap] = lowdisc_niedersuggest ( n , base , callf )
  elseif ( or ( ldseq == [ "reversehalton" "reversehaltonf" ] ) ) then
    // No parameter
    evalf = callf
    skip = 0
    leap = 0
  elseif ( or ( ldseq == [ "sobol" "sobolf" ] ) ) then
    purpose = 1
    [evalf,skip,leap] = lowdisc_sobolsuggest ( n , callf , purpose )
  else
    lds = lowdisc_destroy(lds);
    msg = msprintf(gettext("%s: Cannot compute [evalf,skip,leap] Unexpected sequence %s.") , "intprb_crudeld",ldseq);
    error ( msg )
  end
  lds = lowdisc_configure(lds,"-skip",skip);
  lds = lowdisc_configure(lds,"-leap",leap);
  lds = lowdisc_startup (lds);
  [lds,u]=lowdisc_next(lds,evalf);
  lds = lowdisc_destroy(lds);
  //
  x = ones(evalf,1) * lowb' + (ones(evalf,1) * (uppb - lowb)') .*u;
  if ( type(func)==15 ) then
    // List or tlist
    R = func(1); 
    y = R ( evalf , n , func(2:$)); 
  elseif ( type(func)==13 | type(func)==11 ) then
    // Macro or compiled macro
    y = func ( evalf , n , x );
  else
    msg = msprintf(gettext("%s: Unknown type %d for func.") , "intprb_crudeld",type(func));
    error ( msg )
  end
  if ( size(y) <> [evalf 1] ) then
    msg = msprintf(gettext("%s: Error: The expected shape of y = func(m,n,x) is [%d,%d], while computed shape is [%d,%d].") , "intprb_crudeld",m,1,size(y,"r"),size(y,"c"));
    error ( msg )
  end
  volume = prod ( uppb - lowb )
  mu = mean(y)
  integr = volume * mu
endfunction


