mode(1)
//
// Demo of intprb_checksquare.sci
//

// The function takes a 2 x 3 matrix of doubles.
function y = myfunction ( x )
intprb_checksquare ( "myfunction" , x , "x" , 1 )
y = x
endfunction
// Calling sequences which work
y = myfunction ( ones(2,2) )
y = myfunction ( zeros(3,3) )
// Calling sequences which generate an error
y = myfunction ( ones(1,3) )
y = myfunction ( zeros(2,4) )
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_checksquare.sce";
dname = get_absolute_file_path(filename);
editor ( dname + filename );
