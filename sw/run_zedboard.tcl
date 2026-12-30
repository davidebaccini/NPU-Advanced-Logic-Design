set script_dir [file dirname [file normalize [info script]]]
set repo_root  [file normalize [file join $script_dir ..]]

set bit_file      [file join $repo_root npu_4n hw sdt npu_4n.bit]
set ps7_init_file [file join $repo_root npu_4n hw sdt ps7_init.tcl]

if {![file exists $bit_file]} {
    error "Bitstream not found at: $bit_file"
}
if {![file exists $ps7_init_file]} {
    error "ps7_init.tcl not found at: $ps7_init_file"
}

set elf0_list [lsort [glob -nocomplain -directory [file join $repo_root npu_cpu0 build] *.elf]]
set elf1_list [lsort [glob -nocomplain -directory [file join $repo_root npu_cpu1 build] *.elf]]

if {[llength $elf0_list] == 0} {
    error "No Core 0 ELF found in [file join $repo_root npu_cpu0 build]. Run sw/build_vitis.bat first."
}
if {[llength $elf1_list] == 0} {
    error "No Core 1 ELF found in [file join $repo_root npu_cpu1 build]. Run sw/build_vitis.bat first."
}

set elf0 [lindex $elf0_list 0]
set elf1 [lindex $elf1_list 0]

puts "INFO: Bitstream : $bit_file"
puts "INFO: PS7 Init  : $ps7_init_file"
puts "INFO: CPU0 ELF  : $elf0"
puts "INFO: CPU1 ELF  : $elf1"

connect
targets -set -filter {name =~ "APU*"}
puts "INFO: Resetting APU..."
rst -system
after 500

puts "INFO: Programming FPGA bitstream..."
fpga $bit_file

puts "INFO: Running ps7_init and ps7_post_config..."
source $ps7_init_file
ps7_init
ps7_post_config

puts "INFO: Downloading Core 0 ELF..."
targets -set -filter {name =~ "ARM*#0"}
dow $elf0

puts "INFO: Downloading Core 1 ELF..."
targets -set -filter {name =~ "ARM*#1"}
dow $elf1

puts "INFO: Starting Core 1 (ps7_cortexa9_1)..."
con

puts "INFO: Starting Core 0 (ps7_cortexa9_0)..."
targets -set -filter {name =~ "ARM*#0"}
con

puts "INFO: Both cores are running. Connect a UART terminal (115200 8N1) to view ZedBoard output."
disconnect
