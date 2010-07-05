mode(1)
//
// Demo of intprb_getcrudemc.sci
//

nprob = 1;
[n,p] = intprb_getsetup(nprob);
callf = 1.e4;
[ integr , accur , varf ] = intprb_getcrudemc ( nprob , n , p , callf )
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "intprb_getcrudemc.sce";
dname = get_absolute_file_path(filename);
editor ( dname + filename );
