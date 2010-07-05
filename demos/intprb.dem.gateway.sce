// This file is released into the public domain
// This help file was generated using helpupdate at 2010/6/24 - 16:3:24
demopath = get_absolute_file_path("intprb.dem.gateway.sce");
subdemolist = [
"intprb_tuplenext", "intprb_tuplenext.sce"; ..
"intprb_shragerandom", "intprb_shragerandom.sce"; ..
"intprb_getvarprbs", "intprb_getvarprbs.sce"; ..
"intprb_getvariance", "intprb_getvariance.sce"; ..
"intprb_getsetup", "intprb_getsetup.sce"; ..
"intprb_getproblems", "intprb_getproblems.sce"; ..
"intprb_getname", "intprb_getname.sce"; ..
"intprb_getfcn", "intprb_getfcn.sce"; ..
"intprb_getexpect", "intprb_getexpect.sce"; ..
"intprb_getdim", "intprb_getdim.sce"; ..
"bench_lowdisc", "bench_lowdisc.sce"; ..
"bench_grand", "bench_grand.sce"; ..
];
subdemolist(:,2) = demopath + subdemolist(:,2)
