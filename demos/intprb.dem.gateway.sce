// This file is released into the public domain
// This help file was generated using helpupdate at 2010/7/9 - 11:30:51
demopath = get_absolute_file_path("intprb.dem.gateway.sce");
subdemolist = [
"intprb_tuplenext", "intprb_tuplenext.sce"; ..
"intprb_shragerandom", "intprb_shragerandom.sce"; ..
"intprb_muvstepupdate", "intprb_muvstepupdate.sce"; ..
"intprb_muvstepstop", "intprb_muvstepstop.sce"; ..
"intprb_muvstepstart", "intprb_muvstepstart.sce"; ..
"intprb_muvblockupdate", "intprb_muvblockupdate.sce"; ..
"intprb_montecarlo", "intprb_montecarlo.sce"; ..
"intprb_ldgen", "intprb_ldgen.sce"; ..
"intprb_getvarprbs", "intprb_getvarprbs.sce"; ..
"intprb_getvariance", "intprb_getvariance.sce"; ..
"intprb_getsetup", "intprb_getsetup.sce"; ..
"intprb_getproblems", "intprb_getproblems.sce"; ..
"intprb_getname", "intprb_getname.sce"; ..
"intprb_getfcn", "intprb_getfcn.sce"; ..
"intprb_getexpect", "intprb_getexpect.sce"; ..
"intprb_getdim", "intprb_getdim.sce"; ..
"intprb_getcrudemc", "intprb_getcrudemc.sce"; ..
"intprb_getcrudeld", "intprb_getcrudeld.sce"; ..
"intprb_crudemc", "intprb_crudemc.sce"; ..
"intprb_crudeld", "intprb_crudeld.sce"; ..
"intprb_contour", "intprb_contour.sce"; ..
"intprb_checkvector", "intprb_checkvector.sce"; ..
"intprb_checktype", "intprb_checktype.sce"; ..
"intprb_checksquare", "intprb_checksquare.sce"; ..
"intprb_checkscalar", "intprb_checkscalar.sce"; ..
"intprb_checkrhs", "intprb_checkrhs.sce"; ..
"intprb_checkoption", "intprb_checkoption.sce"; ..
"intprb_checklhs", "intprb_checklhs.sce"; ..
"intprb_checkdims", "intprb_checkdims.sce"; ..
"genzphi", "genzphi.sce"; ..
"computevariance", "computevariance.sce"; ..
"bench_mc", "bench_mc.sce"; ..
"bench_lowdisc", "bench_lowdisc.sce"; ..
"bench_ldgen", "bench_ldgen.sce"; ..
];
subdemolist(:,2) = demopath + subdemolist(:,2)
