//
// This help file was automatically generated from intprb_getcrudeld.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of intprb_getcrudeld.sci
//

// Consider problem #1
nprob = 1;
[n,p] = intprb_getsetup(nprob);
callf = 1.e4;
// Get the exact result
e = intprb_getexpect(n,p,nprob)
// Use a Low Discrepancy sequence
integr = intprb_getcrudeld ( nprob , n , p , callf )
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_getcrudeld.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
