// Copyright (C) 2010 - DIGITEO - Michael Baudin
// Copyright (C) 2007 - John Burkardt
//
// This file must be used under the terms of the GNU LGPL license.


nprob = 1;
shortname = intprb_getname(nprob);
longname = intprb_getname(nprob,%t);
mprintf("=======================\n");
mprintf("Problem #%d : %s (%s)\n",nprob,longname,shortname);
[dim_num,p]=intprb_getsetup(nprob);
e = intprb_getexpect(dim_num,p,nprob);
var = intprb_getvariance(dim_num,p,nprob);
mprintf("Expectation = %+10.5f, Variance =%10.7f\n",e,var);
// Define a function with consistent header
//
body = [
  "[dim_num,p]=intprb_getsetup("+sci2exp(nprob)+")"
  "m = size(x,""r"")"
  "y = intprb_getfcn(dim_num,m,x,"+sci2exp(p)+","+sci2exp(nprob)+");"
  ];
prot=funcprot();
funcprot(0);
deff("y=func(dim_num,m,x)",body);
funcprot(prot);
//

a = zeros(dim_num,1);
b = ones(dim_num,1);
evalf = 100000;
result = intprb_montecarlo ( func , dim_num , a , b , evalf );
mprintf("Monte-Carlo : %e\n",result);

