# Apply post-route timing activity and create high-confidence power reports.
# Usage: vivado ... -source annotate_power.tcl -tclargs DCP SAIF OUTDIR

if {$argc != 3} {
    error "usage: annotate_power.tcl DCP SAIF OUTDIR"
}

set dcp    [file normalize [lindex $argv 0]]
set saif   [file normalize [lindex $argv 1]]
set outdir [file normalize [lindex $argv 2]]

open_checkpoint $dcp
read_saif -strip_path tb_post/dut \
    -out_file [file join $outdir unmatched_saif.rpt] $saif

report_switching_activity -signal_rate -static_probability -type register -all \
    -file [file join $outdir activity_registers.rpt]
report_switching_activity -signal_rate -static_probability -type lut -all \
    -file [file join $outdir activity_luts.rpt]
report_switching_activity -signal_rate -static_probability [get_nets -hierarchical] \
    -file [file join $outdir activity_all_nets.rpt]
report_power -advisory -file [file join $outdir power_timing_saif.rpt]
report_power -format xml -file [file join $outdir power_timing_saif.xml]
report_power -xpe [file join $outdir power_timing_saif.xpe]

exit
