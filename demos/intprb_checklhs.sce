mode(1)
//
// Demo of intprb_checklhs.sci
//

// The function takes 3 input arguments and 0/1 output arguments
function varargout = myfunction ( x1 , x2 , x3 )
[lhs, rhs] = argn()
intprb_checkrhs ( "myfunction" , rhs , 3 , 3 )
intprb_checklhs ( "myfunction" , lhs , 0 , 1 )
y = x1 + x2 + x3
if ( lhs >= 1 ) then
varargout(1) = y
end
endfunction
// Calling sequences which work
myfunction ( 1 , 2 , 3 )
y = myfunction ( 1 , 2 , 3 )
// Calling sequences which generate an error
[ y1 , y2 ] = myfunction ( 1 , 2 , 3 )
[ y1 , y2 , y3 ] = myfunction ( 1 , 2 , 3 )
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_checklhs.sce";
dname = get_absolute_file_path(filename);
editor ( dname + filename );
