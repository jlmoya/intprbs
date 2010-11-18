//
// This help file was automatically generated from intprb_muvstepstart.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of intprb_muvstepstart.sci
//

// Compare our algorithm with the functions (mean,variance)
x = 1 : 10
[ n , mu , v ] = intprb_muvstepstart ( );
for i = 1 : 10
[ n , mu , v ] = intprb_muvstepupdate ( n , mu , v , x(i) );
end
[ n , mu , v ] = intprb_muvstepstop ( n , mu , v );
disp( [mean(x) mu ] )
disp( [variance(x) v ] )
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_muvstepstart.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
