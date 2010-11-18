//
// This help file was automatically generated from intprb_ldgen.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of intprb_ldgen.sci
//

// Generate more than 100 points from a Halton sequence in dimension 4
callf = 100
n = 4
ldseq = "halton"
[ evalf , u ] = intprb_ldgen ( callf , n , ldseq )
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_ldgen.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
