// Copyright (C) 2010 - DIGITEO - Michael Baudin
//
// This file must be used under the terms of the GNU LGPL license.

function [ evalf , u ] = intprb_ldgen ( callf , n , ldseq )
  // Returns uniform numbers from a low discrepancy sequence.
  //
  // Calling Sequence
  //   [ evalf , u ] = intprb_ldgen ( n , callf , ldseq )
  //
  // Parameters
  //   callf : a 1 x 1 matrix of floating point integers, the number of calls to the function.
  //   n: a 1 x 1 matrix of floating point integers, the spatial dimension.
  //   ldseq : a 1 x 1 matrix of strings, the name of the sequence.
  //   evalf : a 1 x 1 matrix of floating point integers, the actual number of function evaluations. We have evalf >= callf.
  //   u : a evalf x n matrix of doubles, the uniform random numbers in [0,1]^n.
  //
  // Description
  // In dimension n, generate more than callf experiments with
  // low discrepancy sequence ldseq.
  // Returns the number of suggested function evaluations evalf
  // and the uniform numbers u in [0,1]^n.
  //
  // Examples
  // // Generate more than 100 points from a Halton sequence in dimension 4
  // callf = 100
  // n = 4
  // ldseq = "halton"
  // [ evalf , u ] = ldgen ( callf , n , ldseq )
  //
  // Authors
  //   Michael Baudin - 2010 - DIGITEO

  lds = lowdisc_new(ldseq);
  lds = lowdisc_configure(lds,"-dimension",n);
  select ldseq
  case "fauref"
    base = lowdisc_get(lds,"-faurefprime");
  case "faure"
    base = lowdisc_get(lds,"-faureprime");
  case "halton"
    // Nothing to do
  case "haltonf"
    // Nothing to do
  case "niederreiter-base-2"
    base = 2
  case "niederreiterf"
    base = lowdisc_niederbase ( n );
  case "reversehalton"
    // Nothing to do
  case "reversehaltonf"
    // Nothing to do
  case "sobol"
    // Nothing to do
  case "sobolf"
    // Nothing to do
  else
    lds = lowdisc_destroy(lds);
    msg = msprintf(gettext("%s: Cannot compute base: Unexpected sequence %s.") , "intprb_crudeld",ldseq);
    error ( msg )
  end
  if ( or ( ldseq == [ "faure" "fauref" ] ) ) then
    [evalf,skip,leap] = lowdisc_fauresuggest ( n , base , callf )
  elseif ( or ( ldseq == [ "halton" "haltonf" ] ) ) then
    [evalf,skip,leap] = lowdisc_haltonsuggest ( n , callf )
  elseif ( or ( ldseq == [ "niederreiter-base-2" "niederreiterf" ] ) ) then
    [evalf,skip,leap] = lowdisc_niedersuggest ( n , base , callf )
  elseif ( or ( ldseq == [ "reversehalton" "reversehaltonf" ] ) ) then
    // No parameter
    evalf = callf
    skip = 0
    leap = 0
  elseif ( or ( ldseq == [ "sobol" "sobolf" ] ) ) then
    purpose = 1
    [evalf,skip,leap] = lowdisc_sobolsuggest ( n , callf , purpose )
  else
    lds = lowdisc_destroy(lds);
    msg = msprintf(gettext("%s: Cannot compute [evalf,skip,leap] Unexpected sequence %s.") , "intprb_crudeld",ldseq);
    error ( msg )
  end
  lds = lowdisc_configure(lds,"-skip",skip);
  lds = lowdisc_configure(lds,"-leap",leap);
  lds = lowdisc_startup (lds);
  [lds,u]=lowdisc_next(lds,evalf);
  lds = lowdisc_destroy(lds);
endfunction

