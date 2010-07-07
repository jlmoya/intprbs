// Copyright (C) 2010 - DIGITEO - Michael Baudin
//
// This file must be used under the terms of the GNU LGPL license.



function integr = intprb_getcrudeld ( varargin )
  //  Uses a crude Quasi Monte-Carlo to estimate the integral.
  //
  // Calling Sequence
  //   integr = intprb_getcrudeld ( nprob , n , p , callf )
  //   integr = intprb_getcrudeld ( nprob , n , p , callf , ldseq )
  //
  //  Parameters
  //   nprob: the problem number
  //   n: a 1 x 1 matrix of floating point integers, the spatial dimension.
  //   p: a floating point matrix, the parameters of the problem
  //   callf : a 1 x 1 matrix of floating point integers, the number of calls to the function (default = 1.e4)
  //   ldseq : a 1 x 1 matrix of strings, the name of the sequence (Default = "sobolf"). The list of available sequences can be computed by lowdisc_methods().
  //   integr : a 1 x 1 matrix of doubles, the approximate value of the integral, the mean of the function.
  //   accur : a 1 x 1 matrix of doubles, the estimated error on the integral.
  //   varf : a 1 x 1 matrix of doubles, the approximate value of the variance of f.
  // 
  // Description
  //   Uses a crude Quasi Monte-Carlo to approximate the integral corresponding 
  //   to the nprob problem.
  //   The computation is based on a Low Discrepancy sequence.
  //   This function is a wrapper on intprb_crudeld.
  //
  // Examples
  // // Consider problem #1
  // nprob = 1;
  // [n,p] = intprb_getsetup(nprob);
  // callf = 1.e4;
  // // Get the exact result
  // e = intprb_getexpect(n,p,nprob)
  // // Use a Low Discrepancy sequence
  // integr = intprb_getcrudeld ( nprob , n , p , callf )
  //
  // Authors
  //  2010 - Michael Baudin (Scilab version)
  //

  [lhs, rhs] = argn();
  if ( rhs < 4 | rhs > 5 ) then
    errmsg = msprintf(gettext("%s: Unexpected number of input arguments : %d provided while the number of expected is between %d and %d."), "intprb_getcrudeld", rhs, 4 , 5);
    error(errmsg)
  end
  //
  nprob = varargin(1)
  n = varargin(2)
  p = varargin(3)
  callf = varargin(4)
  ldseq = "sobolf"
  if ( rhs >= 5 ) then
    if ( varargin(5) <> [] ) then
      ldseq = varargin(5)
    end
  end
  //
  // Check arguments
  assert_type ( nprob , "nprob" , 1 , "constant" )
  assert_type ( n , "n" , 2 , "constant" )
  assert_type ( p , "p" , 3 , "constant" )
  assert_type ( callf , "callf" , 4 , "constant" )
  assert_type ( ldseq , "ldseq" , 5 , "string" )
  //
  // Define a wrapper over the intprb function
  body = [
    "y = intprb_getfcn ( callf , n , x , p , nprob );"
  ];
  prot=funcprot();
  funcprot(0);
  deff("y = func ( callf , n , x , p , nprob )",body);
  funcprot(prot);
  //
  integr = intprb_crudeld ( func , n , ldseq , callf )
endfunction

// Generates an error if the given variable is not of expected type
function assert_type ( var , varname , ivar , expectedtype )
  if ( typeof ( var ) <> expectedtype ) then
    errmsg = msprintf(gettext("%s: Expected %s variable for variable %s at input #%d, but got %s instead."),"assert_typereal", expectedtype,varname , ivar , typeof(var) );
    error(errmsg);
  end
endfunction

