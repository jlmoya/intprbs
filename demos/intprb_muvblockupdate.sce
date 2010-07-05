mode(1)
//
// Demo of intprb_muvblockupdate.sci
//

xa = (1 : na)'
na = size(xa,"*")
xb = (11 : 20)'
nb = size(xb,"*")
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
editor ( dname + filename );
