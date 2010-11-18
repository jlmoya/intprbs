//
// This help file was automatically generated from intprb_getproblems.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of intprb_getproblems.sci
//

// Display one problem at a time
intprb_getproblems(1);
intprb_getproblems(3);
halt()   // Press return to continue
 
// Display all problems
nprobmax = intprb_getproblems()
intprb_getproblems(1:nprobmax);
halt()   // Press return to continue
 
// Get all problems
nprobmax = intprb_getproblems()
str = intprb_getproblems(1:nprobmax,%f)
halt()   // Press return to continue
 
// Do a Monte-Carlo on all problems
stacksize("max");
nprobmax = intprb_getproblems();
for nprob = 1 : nprobmax
shortname = intprb_getname(nprob);
longname = intprb_getname(nprob,%t);
mprintf("=======================\n");
mprintf("Problem #%d : %s (%s)\n",nprob,longname,shortname);
[n,p]=intprb_getsetup(nprob);
e = intprb_getexpect(n,p,nprob);
v = intprb_getvariance(n,p,nprob);
for m = logspace(3,5,3)
x = grand(m,n,"def");
f = intprb_getfcn(m,n,x,p,nprob);
meanm = mean(f);
varm = variance(f);
mprintf("%10d %+7.5f %.7f %.7f\n",m,meanm,varm,varm/m);
clear("f");
clear("x");
end
end
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_getproblems.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
