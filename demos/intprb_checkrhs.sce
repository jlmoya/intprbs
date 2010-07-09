mode(1)
//
// Demo of intprb_checkrhs.sci
//

// The function takes 2/3 input arguments and 0/1 output arguments
function y = myfunction ( varargin )
[lhs, rhs] = argn()
intprb_checkrhs ( "myfunction" , rhs , 2 , 3 )
intprb_checklhs ( "myfunction" , lhs , 0 , 1 )
x1 = varargin(1)
x2 = varargin(2)
if ( rhs >= 3 ) then
x3 = varargin(3)
else
x3 = 2
end
y = x1 + x2 + x3
endfunction
// Calling sequences which work
y = myfunction ( 1 , 2 )
y = myfunction ( 1 , 2 , 3 )
// Calling sequences which generate an error
y = myfunction ( 1 )
y = myfunction ( 1 , 2, 3, 4 )
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_checkrhs.sce";
dname = get_absolute_file_path(filename);
editor ( dname + filename );
