//
// This help file was automatically generated from intprb_muvblockupdate.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of intprb_muvblockupdate.sci
//

// Compare our algorithm with the functions (mean,variance)
na = 10
nb = 10
xa = (1 : na)'
xb = (11 : 20)'
mua = mean(xa)
mub = mean(xb)
va = variance(xa)
vb = variance(xb)
[ mu , v ] = intprb_muvblockupdate ( na , nb , mua , mub , va , vb )
x = [xa' xb']'
disp ( [ mean(x) mu ] )
disp ( [ variance(x) v ] )
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_muvblockupdate.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
