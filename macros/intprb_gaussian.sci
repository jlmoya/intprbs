// Copyright (C) 2010 - DIGITEO - Michael Baudin
// Copyright (C) 2007 - John Burkardt
// Copyright (C) 1987 - Alan Genz
//
// This file must be used under the terms of the GNU LGPL license.

function r = intprb_gaussian (m,n,x,p,option)
  
  // Gaussian function by Genz
  // Reference
  //    Alan Genz,
  //    A Package for Testing Multiple Integration Subroutines,
  //    in Numerical Integration:
  //    Recent Developments, Software and Applications,
  //    edited by Patrick Keast, Graeme Fairweather,
  //    D Reidel, 1987, pages 337-340,
  //    LC: QA299.3.N38.
  
  if ( option<1 | option>7 ) then
    msg = msprintf(gettext("%s: Error: The option value is %d, while either %d to %d are expected.") , "intprb_gaussian",option,1,7);
    error ( msg )
  end
  //
  select option
  case 1 then
    // The function value
    palpha = p(1:n)
    pbeta = p(n+1:2*n)
    // The expectation
    ab = sqrt ( 2.0 );
    Mean = zeros(n,1)
    Std = ones(n,1)
    phi1 = cdfnor ( "PQ", ( 1.0 - pbeta ) * ab .* palpha , Mean , Std )
    phi2 = cdfnor ( "PQ",       - pbeta   * ab .* palpha , Mean , Std )
    pional = sqrt ( %pi ) ./ palpha
    e = prod ( pional .* ( phi1 -  phi2) );
    //
    malpha = ones(m,1) * palpha'
    mbeta = ones(m,1) * pbeta'
    total = sum ( ( malpha .* ( x - mbeta ) ).^2 , "c" );
    r = exp ( - total ) - e;
  case 2 then
    // The expectation
    r = 0
  case 3 then
    // The variance
    r = []
  case 4
    // The default number of variables
    r = 6
  case 5
    // The full name of the test case
    r = "Genz - Gaussian"
  case 6
    // Set true if the dimension is variable
    r = %t
  case 7
    // The parameters
    //palpha = grand(n,1,"def") would be faster, but not as close to the original source code
    seed = 123456
    palpha = zeros(n,1)
    pbeta = zeros(n,1)
    for i = 1 : n
      [ value, seed ] = intprb_shragerandom ( seed )
      palpha(i) = value
      [ value, seed ] = intprb_shragerandom ( seed )
      pbeta(i) = value
    end
    // Scale a as recommended in Genz in testpack.f : s/100.0
    suma = sum(palpha)
    scale = n / 100
    palpha = palpha / suma / scale
    r(1:n) = palpha
    r(n+1:2*n) = pbeta
  end
endfunction

