//
// This help file was automatically generated from intprb_contour.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of intprb_contour.sci
//

// Draw the contour of the SUM  function
f = scf(100001);
mprintf("Please wait...\n")
intprb_contour ( 1 )
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_contour.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
