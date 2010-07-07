// Copyright (C) 2010 - DIGITEO - Michael Baudin
//
// This file must be used under the terms of the GNU LGPL license.





function result = intprb_getproblems(varargin)
  // Lists the problems.
  //
  // Calling Sequence
  //   nprobmax = intprb_getproblems()
  //   str = intprb_getproblems(nprob)
  //   str = intprb_getproblems(prbmat,verbose)
  //
  // Parameters
  //   nprobmax: a floating point integer, the maximum problem number. Valid problem numbers are then produced by 1:nprobmax.
  //   prbmat: a matrix of floating point integers, the problem numbers
  //   verbose: a boolean, if true then prints the problem description (default = true).
  //   str: a string describing the problem
  //
  // Description
  // This function lists the respective information associated with the test   
  // function number in prbmat. There is a direct map from the problem 
  // name to the function name. For example, the "SUM" problem corresponds to the 
  // "intprb_sum" function which is in the "intprb_sum.sci" file. 
  // The numbers in parenthesis (n) means that the files include 
  // parameters for varying the dimension of the problem.
  //
  // Examples
  //   // Display one problem at a time
  //   intprb_getproblems(1);
  //   intprb_getproblems(3);
  //
  //   // Display all problems
  //   nprobmax = intprb_getproblems()
  //   intprb_getproblems(1:nprobmax);
  //
  //   // Get all problems
  //   nprobmax = intprb_getproblems()
  //   str = intprb_getproblems(1:nprobmax,%f)
  //
  //   // Do a Monte-Carlo on all problems
  //   nprobmax = intprb_getproblems();
  //   for nprob = 1 : nprobmax
  //     shortname = intprb_getname(nprob);
  //     longname = intprb_getname(nprob,%t);
  //     mprintf("=======================\n");
  //     mprintf("Problem #%d : %s (%s)\n",nprob,longname,shortname);
  //     [n,p]=intprb_getsetup(nprob);
  //     e = intprb_getexpect(n,p,nprob);
  //     v = intprb_getvariance(n,p,nprob);
  //     for m = logspace(3,5,7)
  //       x = grand(m,n,"def");
  //       f = intprb_getfcn(m,n,x,p,nprob);
  //       meanm = mean(f);
  //       varm = variance(f);
  //       mprintf("%10d %+7.5f %.7f %.7f\n",m,meanm,varm,varm/m);
  //     end
  //   end
  //
  // Authors
  //   Michael Baudin - 2010 - DIGITEO
  
  [lhs, rhs] = argn();
  if ( rhs > 2 ) then
    errmsg = msprintf(gettext("%s: Unexpected number of input arguments : %d provided while at most 1 is expected."), "intprb_getproblems", rhs);
    error(errmsg)
  end
  //
  namematrix = intprb_getname()
  //
  if (rhs == 0) then
    if ( lhs <> 1 ) then
      errmsg = msprintf(gettext("%s: Unexpected number of output arguments : %d provided while %d is expected."), "intprb_getproblems", rhs,1);
      error(errmsg)
    end
    // The maximum number of problems available
    result = size ( namematrix , "*" )
    return;
  end
  //
  prbmat = varargin(1)
  if ( rhs < 2 ) then
    verbose = %t
  else
    verbose = varargin(2)
  end
  //
  if ( size(prbmat,"r") <> 1 ) then
    errmsg = msprintf(gettext("%s: Unexpected number rows in prbmat : %d provided while 1 is expected."), "intprb_getname", size(prbmat,"r"));
    error(errmsg)
  end
  //
  str(1) = "No.    file            n    Name"
  str(2) = "---    ----            -    ----"
  k = 3
  //
  // Make the report
  for nprob = prbmat
    n = intprb_getfunc([],[],[],[],nprob,4)
    sname = intprb_getname ( nprob )
    uname = convstr(sname,"u")
    lname = intprb_getfunc([],[],[],[],nprob,5)
    isvarying = intprb_getfunc([],[],[],[],nprob,6)
    if ( isvarying ) then
      str_n = "(" + string(n) + ")"
    else
      str_n = string(n)
    end
    str(k) = msprintf("# %2d.  %-15s %-4s %-10s", nprob,uname,str_n,lname)
    k = k + 1
  end
  if ( verbose ) then
    for i = 1 : k-1
      mprintf("%s\n",str(i))
    end
  end
  result = str
  // 
endfunction


