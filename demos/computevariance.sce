// Copyright (C) 2010 - DIGITEO - Michael Baudin
//
// This file must be used under the terms of the GNU LGPL license.

// Demonstrates various ways of computing the variance

function [ n , mu , v ] = variancestep_start ( )
  // Returns the starting values for the step-by-step (mean,variance) computation.
  //
  // Calling Sequence
  //   [ n , mu , v ] = variancestep_start ( )
  //
  // Parameters
  //   n : a 1 x 1 matrix of floating point integersthe starting value of the number of values
  //   mu : a 1 x 1 matrix of doubles, the starting value of the mean
  //   v : a 1 x 1 matrix of doubles, the starting value of the sample variance, as the sum of squares divided by with n-1 
  //
  // Description
  // This routine is used in an algorithm which uses the step-by-step 
  // variance computation.
  //
  // Examples
  //   x = 1 : 10
  //   [ n , mu , v ] = variancestep_start ( );
  //   for i = 1 : 10
  //     [ n , mu , v ] = variancestep_update ( n , mu , v , x(i) );
  //   end
  //   [ n , mu , v ] = variancestep_stop ( n , mu , v );
  //   disp( [mean(x) mu ] )
  //   disp( [variance(x) v ] )
  //
  // Authors
  //   Michael Baudin - 2010 - DIGITEO
  //
  // Bibliography
  // Donald E. Knuth (1998). The Art of Computer Programming, volume 2: Seminumerical Algorithms, 3rd edn., p. 232. Boston: Addison-Wesley.
  // http://en.wikipedia.org/wiki/Algorithms_for_calculating_variance

  n = 0
  mu = 0
  v = 0
endfunction

function [ n , mu , v ] = variancestep_update ( n , mu , v , x )
  // Update values for the step-by-step (mean,variance) computation.
  //
  // Calling Sequence
  //   [ n , mu , v ] = variancestep_update ( n , mu , v , x )
  //
  // Parameters
  //   n : a 1 x 1 matrix of floating point integers, the number of values
  //   mu : a 1 x 1 matrix of doubles, the mean
  //   v : a 1 x 1 matrix of doubles, the sample variance, as the sum of squares divided by with n-1 
  //   x : a 1 x 1 matrix of doubles, the new value to be taken into account
  //
  // Description
  // This routine is used in an algorithm which uses the step-by-step 
  // variance computation.
  // During the update, the variable v holds the sum of squares, not 
  // the sample variance.
  //
  // Authors
  //   Michael Baudin - 2010 - DIGITEO
  //
  // Bibliography
  // Donald E. Knuth (1998). The Art of Computer Programming, volume 2: Seminumerical Algorithms, 3rd edn., p. 232. Boston: Addison-Wesley.
  // http://en.wikipedia.org/wiki/Algorithms_for_calculating_variance
  
  n = n + 1
  delta = x - mu
  mu = mu + delta/n
  // This expression uses the new value of mean
  v = v + (x - mu) * delta
endfunction

function [ n , mu , v ] = variancestep_stop ( n , mu , v )
  // Finish the computation of the step-by-step (mean,variance) computation.
  //
  // Calling Sequence
  //   [ n , mu , v ] = variancestep_stop ( n , mu , v )
  //
  // Parameters
  //   n : a 1 x 1 matrix of floating point integers, the number of values
  //   mu : a 1 x 1 matrix of doubles, the mean
  //   v : a 1 x 1 matrix of doubles, the sample variance, as the sum of squares divided by with n-1 
  //
  // Description
  // This routine is used in an algorithm which uses the step-by-step 
  // variance computation.
  // The sum of squares stored in v is divided by n - 1.
  //
  // Authors
  //   Michael Baudin - 2010 - DIGITEO
  //
  // Bibliography
  // Donald E. Knuth (1998). The Art of Computer Programming, volume 2: Seminumerical Algorithms, 3rd edn., p. 232. Boston: Addison-Wesley.
  // http://en.wikipedia.org/wiki/Algorithms_for_calculating_variance
  
  v = v / (n - 1)
endfunction

function [ mu , v ] = varianceblock_update ( xa , xb , mua , mub , va , vb )
  // Update the mean and the variance of x, given the mean and the value of disjoint parts of x.
  //
  // Calling Sequence
  //   [ mu , v ] = varianceblock_update ( xa , xb , mua , mub , va , vb )
  //
  // Parameters
  //   xa : a na x 1 matrix of doubles
  //   xb : a nb x 1 matrix of doubles
  //   mua : a 1 x 1 matrix of doubles, the mean of the matrix xa
  //   mub : a 1 x 1 matrix of doubles, the mean of the matrix xb
  //   va : a 1 x 1 matrix of doubles, the variance of the matrix xa, as the sum of squares divided by with na-1 
  //   vb : a 1 x 1 matrix of doubles, the variance of the matrix xb, as the sum of squares divided by with nb-1 
  //   mu : a 1 x 1 matrix of doubles, the mean of x, the union of xa and xb
  //   v : a 1 x 1 matrix of doubles, the sample variance, as a sum of squares divided by with n-1 
  //
  // Description
  // The algorithm uses an updating scheme of the mean and the variance
  // in order to update them block by block.
  // It uses a decomposition of the array x into the two arrays xa and xb, 
  // with their associated means mua and mub and their variances va and vb.
  // The purpose of the computation is to show that the mean and the 
  // variance can be computed without accessing to the whole array x at once.
  // The routine has no direct use, since the vectorization used in the 
  // built-in variance function is faster.
  // But it can be used as a template for other uses.
  //
  // Examples
  // xa = (1 : 10)'
  // xb = (11 : 20)'
  // mua = mean(xa)
  // muv = mean(xv)
  // va = variance(xa)
  // vb = variance(xb)
  // [ mu , v ] = varianceblock_update ( xa , xb , mua , mub , va , vb )
  // x = [xa' xb']'
  // disp ( [ mean(x) mu ] )
  // disp ( [ variance(x) v ] )
  //
  // Authors
  //   Michael Baudin - 2010 - DIGITEO
  //
  // Bibliography
  // http://en.wikipedia.org/wiki/Algorithms_for_calculating_variance
  
  na = size(xa,"*")
  nb = size(xb,"*")
  M2a = va * (na - 1)
  M2b = vb * (nb - 1)
  delta = mub - mua
  mu = (na * mua + nb * mub) / (na + nb)
  M2 = M2a + M2b + delta^2 * na * nb / (na + nb)
  v = M2 / (na + nb - 1)
endfunction

// Compares variance, variancestep, varianceblock
x = 1 : 10
disp ( [ variance(x) variancestep(x) varianceblock(x) ] )


// Compare mean, variance and step-by-step (mean,variance)
x = 1 : 10
[ n , mu , v ] = variancestep_start ( );
for i = 1 : 10
  [ n , mu , v ] = variancestep_update ( n , mu , v , x(i) );
end
[ n , mu , v ] = variancestep_stop ( n , mu , v );
disp( [mean(x) mu ] )
disp( [variance(x) v ] )

// Compare mean, variance and block-by-block (mean,variance)
xa = (1 : 10)'
xb = (11 : 20)'
mua = mean(xa)
mub = mean(xb)
va = variance(xa)
vb = variance(xb)
[ mu , v ] = varianceblock_update ( xa , xb , mua , mub , va , vb )
x = [xa' xb']'
disp ( [ mean(x) mu ] )
disp ( [ variance(x) v ] )

