// Copyright (C) 2010 - DIGITEO - Michael Baudin
//
// This file must be used under the terms of the GNU LGPL license.




// Check the performances of all sequences
callf = 1000;
n = 4;
seqmat = lowdisc_methods ();
mprintf("%-20s %10s %10s %10s\n","Name","Eval f", "Time (s)", "T/10^3 Nb")
k = 0;
for ldseq = seqmat'
  k = k + 1;
  t1 = timer();
  [ evalf , u ] = ldgen ( callf , n , ldseq );
  perf(k) = timer();
  bynb(k) = 1.e3 * perf(k) / (n * evalf);
  mprintf("%-20s %10d %10f %10f\n",ldseq,evalf,perf(k),bynb(k))
end


