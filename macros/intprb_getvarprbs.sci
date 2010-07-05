// Copyright (C) 2010 - DIGITEO - Michael Baudin
//
// This file must be used under the terms of the GNU LGPL license.





function prb_n = intprb_getvarprbs()
  // Returns the array of problems with variable n.
  //
  // Calling Sequence
  //   prb_n = intprb_getvarprbs()
  //
  // Parameters
  //   prb_n: a matrix of floating point integers, the problems with n variable
  //
  // Description
  // For these problems, the user can set the size of the 
  // problem to an arbitrary value.
  //
  // Examples
  //   // Get the matrix of variable size problems
  //   prbmat = intprb_getvarprbs()
  //
  // Authors
  //   Michael Baudin - 2010 - DIGITEO
  
  nprobmax = intprb_getproblems()
  prb_n = []
  for nprob = 1 : nprobmax
    vardim = intprb_getfunc([],[],[],[],nprob,6)
    if ( vardim ) then
      prb_n ($+1) = nprob
    end
  end
endfunction

