# Non-project synthesis and implementation flow for one generated XORmap core.
# Usage: vivado ... -source route_core.tcl -tclargs HDL TOP OUTDIR PERIOD_NS ?PART?

if {$argc != 4 && $argc != 5} {
    error "usage: route_core.tcl HDL TOP OUTDIR PERIOD_NS ?PART?"
}

set hdl       [file normalize [lindex $argv 0]]
set top       [lindex $argv 1]
set outdir    [file normalize [lindex $argv 2]]
set period_ns [lindex $argv 3]
set part      [expr {$argc == 5 ? [lindex $argv 4] : "xc7z007sclg225-1"}]
set sim_top   xormap_post

file mkdir $outdir
set vivado_threads 8
if {[info exists ::env(XORMAP_VIVADO_THREADS)]} {
    set vivado_threads $::env(XORMAP_VIVADO_THREADS)
}
set_param general.maxThreads $vivado_threads

set xdc [file join $outdir core_clock.xdc]
set fh [open $xdc w]
puts $fh "create_clock -name clk -period $period_ns \[get_ports clk\]"
close $fh

read_vhdl -vhdl2008 $hdl
read_xdc $xdc
synth_design -top $top -part $part -mode out_of_context

# Fixed OOC clock location makes routing repeatable and avoids an incomplete
# clock-location constraint warning. It is not a substitute for board signoff.
set_property HD.CLK_SRC BUFGCTRL_X0Y0 [get_ports clk]

write_checkpoint -force [file join $outdir post_synth.dcp]
report_utilization -file [file join $outdir utilization_synth.rpt]

opt_design
place_design
phys_opt_design
route_design

write_checkpoint -force [file join $outdir routed.dcp]
report_utilization -file [file join $outdir utilization_route.rpt]
report_timing_summary -report_unconstrained -file [file join $outdir timing_summary.rpt]
report_timing -delay_type max -max_paths 10 -file [file join $outdir timing_paths.rpt]
report_power -file [file join $outdir power_vectorless.rpt]

write_verilog -force -mode timesim -rename_top $sim_top -sdf_anno true \
    -sdf_file [file join $outdir post_timesim.sdf] \
    [file join $outdir post_timesim.v]
write_sdf -force -mode timesim -rename_top $sim_top \
    [file join $outdir post_timesim.sdf]

exit
