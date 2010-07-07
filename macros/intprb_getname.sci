// Copyright (C) 2010 - DIGITEO - Michael Baudin
//
// This file must be used under the terms of the GNU LGPL license.





function name = intprb_getname(varargin)
  // Returns the name.
  //
  // Calling Sequence
  //   name = intprb_getname()
  //   name = intprb_getname(prbmat)
  //   name = intprb_getname(prbmat,longflag)
  //
  // Parameters
  //   prbmat: a column matrix of matrix of floating point integers, the problem number
  //   longflag : a 1 x 1 matrix of booleans, if true returns the "long name" - human readable - of the test case. If false, returns the short name. (default = %f)
  //   name: a column matrix of strings, the names of the problems
  //
  // Description
  // Selects the appropriate function based on nprob.
  // If no argument is provided, returns all the short names available in the data base.
  //
  // See the "Integration Problems User's Manual" available in the doc 
  // directory of this toolbox for a detailed description of this function.
  //
  // Examples
  //   // Get all short names
  //   name = intprb_getname()
  //
  //   // Get the name for Sum test case
  //   nprob = 1
  //   name = intprb_getname(nprob)
  //
  //   // Get all names at once
  //   nprobmax = intprb_getproblems();
  //   name = intprb_getname(1:nprobmax)
  //
  //   // Given a short name, find the problem number
  //   shortname = "roosarnold1"
  //   nprob = find(intprb_getname()==shortname)
  //
  // Authors
  //   Michael Baudin - 2010 - DIGITEO
  //
  // Bibliography
  //   "Integration Problems User's Manual", Michael Baudin, 2010

  [lhs,rhs]=argn();
  if ( rhs > 2 ) then
    errmsg = msprintf(gettext("%s: Unexpected number of input arguments : %d provided while at most 2 are expected."), "intprb_getname", rhs);
    error(errmsg)
  end
  //
  if ( rhs < 1 ) then
    prbmat = []
  else
    prbmat = varargin(1)
  end
  //
  if ( rhs < 2 ) then
    longflag = %f
  else
    longflag = varargin(2)
  end
  //
  namematrix = [
    "sum"
    "sqsum"
    "sumsqroot"
    "prodones"
    "prodexp"
    "prodcub"
    "prodx"
    "sumfifj"
    "sumf1fj"
    "hellekalek"
    "roosarnold1"
    "roosarnold2"
    "roosarnold3"
    "rst1"
    "rst2"
    "rst3"
    "sobolprod"
    "oscill"
    "prpeak"
    "corpeak"
    "gaussian"
    "c0"
    "discont"
    ];
  //
  // If the user only requested the list of names, return it.
  if ( prbmat == [] ) then
    name = namematrix
    return
  end
  //
  // Check prbmat
  if ( size(prbmat,"r") <> 1 ) then
    errmsg = msprintf(gettext("%s: Unexpected number rows in prbmat : %d provided while 1 is expected."), "intprb_getname", size(prbmat,"r"));
    error(errmsg)
  end
  //
  nprobmax = size ( namematrix , "*" )
  //
  k = 1
  for nprob = prbmat
    if ( nprob < 1 | nprob > nprobmax ) then
      error(msprintf("%s: The input argument nprob is %d but should be between 1 and %d.\n","intprb_getname",nprob,nprobmax))
    end
    if ( longflag == %f ) then
      name(k) = namematrix(nprob)
    else
      shortname = namematrix(nprob)
      execstr("longname = intprb_" + shortname + "([],[],[],[],5)")
      name(k) = longname
    end
    k = k + 1
  end
endfunction

