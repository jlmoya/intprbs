//
// This help file was automatically generated from intprb_getvariance.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of intprb_getvariance.sci
//

// Get v for Sum test case
nprob = 1
[n,p] = intprb_getsetup(nprob)
v=intprb_getvariance(n,p,nprob)
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_getvariance.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
