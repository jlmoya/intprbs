//
// This help file was automatically generated from intprb_getfcn.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of intprb_getfcn.sci
//

// Get function value at [1 1 1] for Sum test case
nprob = 1
[n,p] = intprb_getsetup(nprob)
x = ones(1,n)
m = 1
f = intprb_getfcn(m,n,x,p,nprob)
halt()   // Press return to continue
 
// Get function value for randomized experiments for Sum test case
nprob = 1
[n,p] = intprb_getsetup(nprob)
m = 10
x = grand(m,n,"def")
f = intprb_getfcn(m,n,x,p,nprob)
// Print summary statistics
[min(f) max(f) mean(f) st_deviation(f)]
halt()   // Press return to continue
 
// Perform a Monte-Carlo on Sum
nprob = 1;
[n,p] = intprb_getsetup(nprob)
e = intprb_getexpect(n,p,nprob)
v = intprb_getvariance(n,p,nprob)
for m = logspace(3,5,3)
x = grand(m,n,"def");
f = intprb_getfcn(m,n,x,p,nprob);
meanm = mean(f);
varm = variance(f);
mprintf("%10d %+7.5f %.7f %.7f\n",m,meanm,varm,varm/m);
end
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_getfcn.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
