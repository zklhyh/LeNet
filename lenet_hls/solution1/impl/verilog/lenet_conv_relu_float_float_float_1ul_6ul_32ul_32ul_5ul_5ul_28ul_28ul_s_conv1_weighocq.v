// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2020.2 (64-bit)
// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// ==============================================================
`timescale 1 ns / 1 ps
module lenet_conv_relu_float_float_float_1ul_6ul_32ul_32ul_5ul_5ul_28ul_28ul_s_conv1_weighocq_rom (
addr0, ce0, q0, clk);

parameter DWIDTH = 32;
parameter AWIDTH = 3;
parameter MEM_SIZE = 6;

input[AWIDTH-1:0] addr0;
input ce0;
output reg[DWIDTH-1:0] q0;
input clk;

reg [DWIDTH-1:0] ram[0:MEM_SIZE-1];

initial begin
    $readmemh("./lenet_conv_relu_float_float_float_1ul_6ul_32ul_32ul_5ul_5ul_28ul_28ul_s_conv1_weighocq_rom.dat", ram);
end



always @(posedge clk)  
begin 
    if (ce0) 
    begin
        q0 <= ram[addr0];
    end
end



endmodule

`timescale 1 ns / 1 ps
module lenet_conv_relu_float_float_float_1ul_6ul_32ul_32ul_5ul_5ul_28ul_28ul_s_conv1_weighocq(
    reset,
    clk,
    address0,
    ce0,
    q0);

parameter DataWidth = 32'd32;
parameter AddressRange = 32'd6;
parameter AddressWidth = 32'd3;
input reset;
input clk;
input[AddressWidth - 1:0] address0;
input ce0;
output[DataWidth - 1:0] q0;



lenet_conv_relu_float_float_float_1ul_6ul_32ul_32ul_5ul_5ul_28ul_28ul_s_conv1_weighocq_rom lenet_conv_relu_float_float_float_1ul_6ul_32ul_32ul_5ul_5ul_28ul_28ul_s_conv1_weighocq_rom_U(
    .clk( clk ),
    .addr0( address0 ),
    .ce0( ce0 ),
    .q0( q0 ));

endmodule

