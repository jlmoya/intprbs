//
// This help file was automatically generated from intprb_getname.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of intprb_getname.sci
//

// Get all short names
name = intprb_getname()
halt()   // Press return to continue
 
// Get the name for Sum test case
nprob = 1
name = intprb_getname(nprob)
halt()   // Press return to continue
 
// Get all names at once
nprobmax = intprb_getproblems();
name = intprb_getname(1:nprobmax)
halt()   // Press return to continue
 
// Given a short name, find the problem number
shortname = "roosarnold1"
nprob = find(intprb_getname()==shortname)
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_getname.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
