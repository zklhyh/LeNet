// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2020.2 (64-bit)
// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// ==============================================================
`timescale 1 ns / 1 ps
module lenet_conv_relu_float_float_float_1ul_6ul_32ul_32ul_5ul_5ul_28ul_28ul_s_p_conv_out_1_ram (addr0, ce0, d0, we0, q0,  clk);

parameter DWIDTH = 32;
parameter AWIDTH = 10;
parameter MEM_SIZE = 784;

input[AWIDTH-1:0] addr0;
input ce0;
input[DWIDTH-1:0] d0;
input we0;
output reg[DWIDTH-1:0] q0;
input clk;

reg [DWIDTH-1:0] ram[0:MEM_SIZE-1];

initial begin
    $readmemh("./lenet_conv_relu_float_float_float_1ul_6ul_32ul_32ul_5ul_5ul_28ul_28ul_s_p_conv_out_1_ram.dat", ram);
end



always @(posedge clk)  
begin 
    if (ce0) begin
        if (we0) 
            ram[addr0] <= d0; 
        q0 <= ram[addr0];
    end
end


endmodule

`timescale 1 ns / 1 ps
module lenet_conv_relu_float_float_float_1ul_6ul_32ul_32ul_5ul_5ul_28ul_28ul_s_p_conv_out_1(
    reset,
    clk,
    address0,
    ce0,
    we0,
    d0,
    q0);

parameter DataWidth = 32'd32;
parameter AddressRange = 32'd784;
parameter AddressWidth = 32'd10;
input reset;
input clk;
input[AddressWidth - 1:0] address0;
input ce0;
input we0;
input[DataWidth - 1:0] d0;
output[DataWidth - 1:0] q0;



lenet_conv_relu_float_float_float_1ul_6ul_32ul_32ul_5ul_5ul_28ul_28ul_s_p_conv_out_1_ram lenet_conv_relu_float_float_float_1ul_6ul_32ul_32ul_5ul_5ul_28ul_28ul_s_p_conv_out_1_ram_U(
    .clk( clk ),
    .addr0( address0 ),
    .ce0( ce0 ),
    .we0( we0 ),
    .d0( d0 ),
    .q0( q0 ));

endmodule

