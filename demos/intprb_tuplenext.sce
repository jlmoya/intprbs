//
// This help file was automatically generated from intprb_tuplenext.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of intprb_tuplenext.sci
//

// Displays all tuples of length 2 with elements between 1 and 3.
n = 2;
m1 = 1;
m2 = 3;
rnk = 0;
ic = [];
computed = [];
for i = 1 : 12
[ rnk, ic ] = intprb_tuplenext ( m1, m2, n, rnk, ic );
disp([rnk ic'])
end
// Notice that the vector [0 0] announces that the end has been reached.
// From there, the algorithm circles.
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_tuplenext.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
