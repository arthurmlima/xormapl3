if {![info exists ::env(XORMAP_PERIOD_NS)]} {
    error "XORMAP_PERIOD_NS is not set"
}
if {![info exists ::env(XORMAP_SAIF)]} {
    error "XORMAP_SAIF is not set"
}

set period_ps [expr {round(1000.0*$::env(XORMAP_PERIOD_NS))}]
set warmup_ps [expr {122*$period_ps}]
set measure_ps [expr {1000*$period_ps}]

run $warmup_ps ps
open_saif $::env(XORMAP_SAIF)
log_saif [get_objects -r /tb_post/dut/*]
run $measure_ps ps
close_saif
quit
