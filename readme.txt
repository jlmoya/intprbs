Integration Test Problems Toolbox

18/06/2010 : THIS WORK IS UNFINISHED YET.

Purpose

The goal of this toolbox is to provide integration test problems
in order to test integration algorithms.
This allows to test integration algorithms on a larger base of 
functions.
Developping these functions is error-prone, so that using this 
module allows to save much time.
Moreover, testing an algorithm leads to the difficulty 
of chosing a set of test functions.
But all functions are not equally difficult to integrate; 
while some are simple, other might be particularily difficult,
leading to poor results. 
Comparing two algorithms, each on a different set of functions 
will not lead to an accurate view of the algorithm.
This module allows to compare the algorithms more precisely.

In spirit, this module has the same motivations as the Unconstrained 
Optimization Scilab toolbox based on the More, Garbow and Hillstrom 
collection of functions.

Adding One Test Function

In order to add one new test function, we must perform the 
following modifications :
 * create a intprb_mynewf() function
 * update intprb_getname() and add "mynewf" at the end of namematrix 

TODO: 
 * gather more problems
 * finish multi-steps Monte-Carlo integration routine
 * create a routine to give the estimated number of iterations 
  This may work for smooth functions. For discontinuous functions, 
  for example where the function is nonzero only for a small region,
  the estimate may be be completely wrong.
 * add examples in intprb_montecarlo
 * finish to test intprb_montecarlo
 * add reference to the Manual in getexpect and getvar.

References

DONE
 * removed intprb_getdim, intprb_getparams
 * fixed Oscillatory function for scaling.
 * fixed corner peak, vectorized
 * fix discontinuous
 * finished crude Monte-Carlo integration routine
 * switched n and m in monte carlo and crude monte carlo : all functions now take m (the number of rows of x), then n (the number of columns)
 * finish crudeld.
 * finish benchmark ldgen
 * update the help pages


Authors

2010, Michael Baudin
2007, John Burkardt
1987, Alan Genz

Licence

This toolbox is released under the GNU LGPL license.


