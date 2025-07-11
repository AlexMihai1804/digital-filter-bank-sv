set script_dir [file dirname [file normalize [info script]]]
set repo_dir [file normalize [file join $script_dir ..]]
set project_name digital_filter_bank
set project_dir [file normalize [file join $repo_dir build $project_name]]

create_project $project_name $project_dir -part xc7s50csga324-1 -force
set_property target_language Verilog [current_project]
set_property simulator_language Mixed [current_project]

add_files -norecurse [list \
    [file join $repo_dir rtl package_global.sv] \
    [file join $repo_dir rtl regs.sv] \
    [file join $repo_dir rtl sync.sv] \
    [file join $repo_dir rtl filt.sv] \
    [file join $repo_dir rtl top.sv] \
]

add_files -fileset sim_1 -norecurse [list \
    [file join $repo_dir tb package_tb_regs.sv] \
    [file join $repo_dir tb tb_sync.sv] \
    [file join $repo_dir tb tb_filt.sv] \
    [file join $repo_dir tb tb_regs.sv] \
    [file join $repo_dir tb tb_top.sv] \
]

set_property top top [get_filesets sources_1]
set_property top tb_top [get_filesets sim_1]

update_compile_order -fileset sources_1
update_compile_order -fileset sim_1

puts "Vivado project created in $project_dir"
puts "No constraints are added by this script."
