mode(1)
//
// Demo of intprb_checkscalar.sci
//

// The function takes a scalar of double.
function y = myfunction ( x )
intprb_checkscalar ( "myfunction" , x , "x" , 1 )
y = x
endfunction
// Calling sequences which work
y = myfunction ( 1 )
y = myfunction ( 0 )
// Calling sequences which generate an error
y = myfunction ( ones(2,3) )
y = myfunction ( zeros(1,2) )
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_checkscalar.sce";
dname = get_absolute_file_path(filename);
editor ( dname + filename );
