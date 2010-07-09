// Copyright (C) 2010 - DIGITEO - Michael Baudin
//
// This file must be used under the terms of the GNU LGPL license.

mprintf("Demonstrates various ways of computing the variance\n");


mprintf("Compares variance, variancestep, varianceblock\n");
x = 1 : 10
disp ( [ variance(x) variancestep(x) varianceblock(x) ] )


// Compare mean, variance and step-by-step (mean,variance)
x = 1 : 10
[ n , mu , v ] = intprb_muvstepstart ( );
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

