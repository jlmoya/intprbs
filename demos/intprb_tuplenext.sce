mode(1)
//
// Demo of intprb_tuplenext.sci
//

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
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_tuplenext.sce";
dname = get_absolute_file_path(filename);
editor ( dname + filename );
