//
// This help file was automatically generated from intprb_shragerandom.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of intprb_shragerandom.sci
//

seed = 1
for i = 1 : 1000
[ value, seed ] = intprb_shragerandom ( seed );
end
// Must be : seed = 522329230
mprintf("seed = %d",seed)
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_shragerandom.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
