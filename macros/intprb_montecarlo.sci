// Copyright (C) 2010 - DIGITEO - Michael Baudin
//
// This file must be used under the terms of the GNU LGPL license.

function [ integr , accur , varf , evalf , iter ] = intprb_montecarlo ( varargin )
  // Estimates a multidimensional integral using iterated Monte Carlo.
  //
  // Calling Sequence
  //   integr = intprb_montecarlo ( func , n )
  //   integr = intprb_montecarlo ( func , n , lowb , uppb , maxevalf 
  //   integr = intprb_montecarlo ( func , n , lowb , uppb , maxevalf , minevalf )
  //   integr = intprb_montecarlo ( func , n , lowb , uppb , maxevalf , minevalf , tolrel )
  //   integr = intprb_montecarlo ( func , n , lowb , uppb , maxevalf , minevalf , tolrel , tolabs )
  //   integr = intprb_montecarlo ( func , n , lowb , uppb , maxevalf , minevalf , tolrel , tolabs , factsig )
  //   integr = intprb_montecarlo ( func , n , lowb , uppb , maxevalf , minevalf , tolrel , tolabs , factsig , randgen )
  //   integr = intprb_montecarlo ( func , n , lowb , uppb , maxevalf , minevalf , tolrel , tolabs , factsig , randgen , verbose )
  //   [ integr , accur , varf , evalf ] = intprb_montecarlo ( ... )
  //
  // Parameters
  //   func : the name of the function to be evaluated. 
  //   n: a 1 x 1 matrix of floating point integers, the spatial dimension.
  //   lowb : a n x 1 matrix of doubles, the lower bound of integration (default = zeros(n,1))
  //   uppb : a n x 1 matrix of doubles, the upper bound of integration (default = ones(n,1))
  //   maxevalf : a 1 x 1 matrix of floating point integers, the maximum number of function evaluations. (default = 10^4)
  //   minevalf : a 1 x 1 matrix of floating point integers, the minimum number of function evaluations. (default = 10^2)
  //   tolrel : a 1 x 1 matrix of floating point integers, the relative tolerance on the accuracy. (default = 10^-2)
  //   tolabs : a 1 x 1 matrix of floating point integers, the absolute tolerance on the accuracy. (default = 10^-2)
  //   factsig : a 1 x 1 matrix of floating point integers, the multiplier of the standard deviation used in the stopping rule. (default = 2)
  //   randgen : a function, the random number generator. (default = grand)
  //   verbose : a 1 x 1 matrix of boolean, set to %t to enable verbose messages. (default = %f)
  //   integr : a 1 x 1 matrix of doubles, the approximate value of the integral, the mean of the function.
  //   accur : a 1 x 1 matrix of doubles, the estimated error on the integral.
  //   varf : a 1 x 1 matrix of doubles, the approximate value of the variance.
  //   evalf : a 1 x 1 matrix of floating point integers, the actual number of calls to the function.
  //   iter : a 1 x 1 matrix of floating point integers, the number of loops in the algorithm
  //
  // Description
  // The algorithm uses a Monte-Carlo method to estimate the integral.
  // It tries to minimize the number of calls to the function, while maintaining good 
  // performance using vectorization.
  // The performance is achieved by calling the function and giving 
  // it never less than minevalf experiments to perform by call.
  // Minimization of the number of calls is achieved by trying 
  // to get the expected accuracy with the lowest possible 
  // amount of calls to the function, never exceeding maxevalf 
  // total function calls.
  //
  // If an optional input argument is equal to the empty matrix, it 
  // is set to its default value.
  //
  // The function should have header y = func( m , n , x ) where m is a floating point
  // integer representing the number of experiments to perform and 
  // x is a m x n matrix of doubles.
  // The uniform random number generator must have header y = randgen ( m , n ) where 
  // m is a 1 x 1 matrix of floating point integers, the number of experiments to be performed
  // and y is a m x n matrix of doubles in the interval [0,1].
  //
  // On output, the number of calls to the function, evalf, is between minevalf and maxevalf.
  // In order to get good performance, the number of calls to the function is generally 
  // not lower than minevalf. 
  //
  // The error is estimated as accur = varf * stdy / sqrt(evalf), where stdy is the standard
  // deviation associated with the outputs of the function. The default value varf = 2
  // ensures that the probability that the actual integral is in the interval [integr-accur,integr+accur]
  // is greater than 95%. This is because the Monte-Carlo estimate follows a Normal (Laplace-Gauss) law,
  // with variance variance(f)/sqrt(evalf). The probability 95% comes as the approximate probability 
  // that a normal variable is in the range [mu-2*sigma,mu+2*sigma]. 
  // Larger values of the parameter varf will result in a tighter
  // estimate of that probability, hence, a more accurate estimate of the integral.
  //
  // If the randgen input argument is the empty matrix, the grand function is used to produce 
  // the uniform random numbers.
  //
  // The algorithm stops if the condition accur < tolrel * integr + tolabs is met.
  // The default value of tolrel and tolabs is 10^-2. This corresponds to the order of magnitude 
  // of the expected accuracy for a function with mean zero and variance one, if the number of simulations 
  // is equal to 10^4 and varf = 2 (in this case, we have 2 * 1 / sqrt(10^2) = 2.10^-2).
  //
  // TODO : add optionnal parameters for the function, for the random number generator
  //
  // Examples
  //
  // Authors
  //   Michael Baudin - 2010 - DIGITEO
  //
  // Bibliography
  //    "Methods of Numerical Integration", Second Edition, Philip Davis, Philip Rabinowitz, Dover, 2007,
  //    GSL/src/monte/plain.c, "Gnu Scientific Library"
  //    genz/software/fort77/mvtexoh.f/RCRUDE, "Crude Monte-Carlo Algorithm with simple antithetic variates and weighted results on restart", Alan Genz

  [lhs, rhs] = argn();
  if ( rhs < 2 | rhs > 11 ) then
    errmsg = msprintf(gettext("%s: Unexpected number of input arguments : %d provided while at most 1 is expected."), "intprb_montecarlo", rhs);
    error(errmsg)
  end
  //
  func = varargin(1)
  n = varargin(2)
  lowb = zeros(n,1)
  if ( rhs >= 3 ) then
    if ( varargin(3) <> [] ) then
      lowb = varargin(3)
    end
  end
  uppb = ones(n,1)
  if ( rhs >= 4 ) then
    if ( varargin(4) <> [] ) then
      uppb = varargin(4)
    end
  end
  maxevalf =  10^6
  if ( rhs >= 5 ) then
    if ( varargin(5) <> [] ) then
      maxevalf = varargin(5)
    end
  end
  minevalf = 10^4
  if ( rhs >= 6 ) then
    if ( varargin(6) <> [] ) then
      minevalf = varargin(6)
    end
  end
  tolrel = 10^-2
  if ( rhs >= 7) then
    if ( varargin(7) <> [] ) then
      tolrel = varargin(7)
    end
  end
  tolabs = 10^-2
  if ( rhs >= 8 ) then
    if ( varargin(8) <> [] ) then
      tolabs = varargin(8)
    end
  end
  factsig = 2
  if ( rhs >= 9 ) then
    if ( varargin(9) <> [] ) then
      factsig = varargin(9)
    end
  end
  body = [
    "x=grand ( m , n , ""def"")"
  ];
  prot=funcprot();
  funcprot(0);
  deff("x=randgen(m,n)",body);
  funcprot(prot);
  if ( rhs >= 10 ) then
    if ( varargin(10) <> [] ) then
      randgen = varargin(10)
    end
  end
  verbose = %f
  if ( rhs >= 11 ) then
    if ( varargin(11) <> [] ) then
      verbose = varargin(11)
    end
  end
  //
  // Check input arguments
  if ( n < 1 ) then
    errmsg = msprintf(gettext("%s: Unexpected number of dimensions : %d provided while a positive number is expected."), "intprb_montecarlo", n);
    error(errmsg)
  end
  if ( maxevalf < 1 ) then
    errmsg = msprintf(gettext("%s: Unexpected maxevalf : %d provided while a positive number is expected."), "intprb_montecarlo", maxevalf);
    error(errmsg)
  end
  if ( minevalf < 1 ) then
    errmsg = msprintf(gettext("%s: Unexpected minevalf : %d provided while a positive number is expected."), "intprb_montecarlo", minevalf);
    error(errmsg)
  end
  if ( minevalf > maxevalf ) then
    errmsg = msprintf(gettext("%s: Unexpected minevalf : %d provided while it is expected to be greater than maxevalf = %d."), "intprb_montecarlo", minevalf,maxevalf);
    error(errmsg)
  end
  if ( tolrel < 0 ) then
    errmsg = msprintf(gettext("%s: Unexpected tolrel : %e provided while it is expected to be positive."), "intprb_montecarlo", tolrel);
    error(errmsg)
  end
  if ( tolabs < 0 ) then
    errmsg = msprintf(gettext("%s: Unexpected tolabs : %e provided while it is expected to be positive."), "intprb_montecarlo", tolabs);
    error(errmsg)
  end
  if ( factsig < 1 ) then
    errmsg = msprintf(gettext("%s: Unexpected factsig : %e provided while it is expected to be greater than 1."), "intprb_montecarlo", factsig);
    error(errmsg)
  end
  if ( typeof(verbose) <> "boolean" ) then
    errmsg = msprintf(gettext("%s: Unexpected verbose : a boolean is expected, but current type is %s."), "intprb_montecarlo",typeof(verbose));
    error(errmsg)
  end
  if ( typeof(randgen) <> "function" ) then
    errmsg = msprintf(gettext("%s: Unexpected randgen : a function is expected, but current type is %s."), "intprb_montecarlo",typeof(randgen));
    error(errmsg)
  end
  //
  evalf = 0
  iy = 1
  integr = 0
  accur = %inf
  varf = 0
  volume = prod ( uppb - lowb )
  iter = 1
  mu = 0
  v = 0
  while ( %t )
    if ( verbose ) then
      mprintf("#%-5d evalf=%-10d integr=%+.7e varf=%.7e accur=%.7e\n",iter,evalf,integr,varf,accur)
    end
    if ( accur <= tolrel * integr + tolabs ) then
      if ( verbose ) then
        mprintf("Accuracy achieved : accur = %e <= tolrel * integr + tolabs = %e * %e + %e\n",accur , tolrel , integr , tolabs)
      end
      break
    end
    if ( evalf + minevalf > maxevalf ) then
      if ( verbose ) then
        mprintf("Maximum number of evaluations reached : evalf + minevalf = %e + %e > maxevalf = %e\n", evalf , minevalf , maxevalf)
      end
      break
    end
    iter = iter + 1
    u = randgen ( minevalf , n );
    x = ones(minevalf,1) * lowb' + (ones(minevalf,1) * (uppb - lowb)') .* u;
    output = func ( minevalf , n , x );
    if ( size(output) <> [minevalf 1] ) then
      msg = msprintf(gettext("%s: Error: The expected shape of y = func(m,n,x) is [%d,%d], while computed shape is [%d,%d].") , "intprb_montecarlo",m,1,size(output,"r"),size(output,"c"));
      error ( msg )
    end
    //
    // Use a block-by-block recurrence for the mean, the variance
    mub = mean(output)
    // Do not use the variance function : saves the evaluation of the mean
    vb = sum((output-mub).^2) / (minevalf - 1)
    [ mu , v ] = intprb_muvblockupdate ( evalf , minevalf , mu , mub , v , vb )
    //
    // Compute the integral, the variance
    integr = volume * mu
    varf = volume^2 * v
    // A naive formula would be : varf = volume^2 * ( mean(y.^2) - mu^2)
    accur = factsig * sqrt(varf) / sqrt(evalf + minevalf)
    //
    // Update variables
    y(iy:iy+minevalf-1) = output;
    iy = iy + minevalf
    evalf = evalf + minevalf
  end
endfunction

