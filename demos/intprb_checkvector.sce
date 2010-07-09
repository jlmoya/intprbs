mode(1)
//
// Demo of intprb_checkvector.sci
//

// The function takes a vector of 3 doubles.
function y = myfunction ( x )
intprb_checkvector ( "myfunction" , x , "x" , 1 , 3 )
y = x
endfunction
// Calling sequences which work
y = myfunction ( ones(1,3) , 3 )
y = myfunction ( zeros(3,1) , 3 )
// Calling sequences which generate an error
// The following are not vectors
y = myfunction ( ones(2,3) , 3 )
y = myfunction ( zeros(3,2) , 3 )
// The following have the wrong number of entries
y = myfunction ( ones(1,3) , 2 )
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_checkvector.sce";
dname = get_absolute_file_path(filename);
editor ( dname + filename );
