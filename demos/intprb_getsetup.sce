mode(1)
//
// Demo of intprb_getsetup.sci
//

// Get the parameters for Sum test case
nprob = 1
[n,p] = intprb_getsetup(nprob)
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_getsetup.sce";
dname = get_absolute_file_path(filename);
editor ( dname + filename );
