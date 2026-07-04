############################################################
## This file is generated automatically by Vitis HLS.
## Please DO NOT edit it.
## Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
############################################################
open_project lenet_hls
set_top lenet
add_files lenet_hls/param.h
add_files lenet_hls/op.h
add_files lenet_hls/net.h
add_files lenet_hls/net.cpp
add_files lenet_hls/param/fc3_weights.h
add_files lenet_hls/param/fc3_bias.h
add_files lenet_hls/param/fc2_weights.h
add_files lenet_hls/param/fc2_bias.h
add_files lenet_hls/param/fc1_weights.h
add_files lenet_hls/param/fc1_bias.h
add_files lenet_hls/param/conv2_weights.h
add_files lenet_hls/param/conv2_bias.h
add_files lenet_hls/param/conv1_weights.h
add_files lenet_hls/param/conv1_bias.h
add_files -tb lenet_hls/imgs -cflags "-Wno-unknown-pragmas" -csimflags "-Wno-unknown-pragmas"
add_files -tb lenet_hls/tbutils.h -cflags "-Wno-unknown-pragmas" -csimflags "-Wno-unknown-pragmas"
add_files -tb lenet_hls/tb_net.cpp -cflags "-Wno-unknown-pragmas" -csimflags "-Wno-unknown-pragmas"
open_solution "solution1" -flow_target vivado
set_part {xc7z020-clg400-1}
create_clock -period 10 -name default
config_export -format ip_catalog -rtl verilog
source "./lenet_hls/solution1/directives.tcl"
csim_design
csynth_design
cosim_design
export_design -rtl verilog -format ip_catalog
