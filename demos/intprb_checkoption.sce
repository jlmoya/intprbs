mode(1)
//
// Demo of intprb_checkoption.sci
//

// The function takes a string argument, either "r" or "c".
function myfunction ( x )
intprb_checkoption ( "myfunction" , x , "x" , 1 , ["r" "c"] )
disp("This is the string:" + x)
endfunction
// Calling sequences which work
myfunction ( "r" )
myfunction ( "c" )
// Calling sequences which generate an error
myfunction ( "Scilab" )
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_checkoption.sce";
dname = get_absolute_file_path(filename);
editor ( dname + filename );
