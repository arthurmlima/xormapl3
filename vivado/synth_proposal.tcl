# Common out-of-context synthesis flow for one generated proposal.
# Usage: vivado ... -source synth_proposal.tcl -tclargs HDL TOP OUTDIR PERIOD_NS ?PART?

if {$argc != 4 && $argc != 5} {
    error "usage: synth_proposal.tcl HDL TOP OUTDIR PERIOD_NS ?PART?"
}

set hdl       [file normalize [lindex $argv 0]]
set top       [lindex $argv 1]
set outdir    [file normalize [lindex $argv 2]]
set period_ns [lindex $argv 3]
set part      [expr {$argc == 5 ? [lindex $argv 4] : "xc7z007sclg225-1"}]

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

report_utilization -file [file join $outdir utilization_synth.rpt]
report_timing_summary -report_unconstrained -file [file join $outdir timing_synth_summary.rpt]
report_timing -delay_type max -max_paths 10 -file [file join $outdir timing_synth_paths.rpt]

exit
