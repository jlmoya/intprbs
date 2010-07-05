mode(1)
//
// Demo of intprb_getexpect.sci
//

// Get expectation for the Sum test case
nprob = 1
[n,p] = intprb_getsetup(nprob)
e=intprb_getexpect(n,p,nprob)
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_getexpect.sce";
dname = get_absolute_file_path(filename);
editor ( dname + filename );
