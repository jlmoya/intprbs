//
// This help file was automatically generated from intprb_getvarprbs.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of intprb_getvarprbs.sci
//

// Get the matrix of variable size problems
prbmat = intprb_getvarprbs()
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_getvarprbs.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
