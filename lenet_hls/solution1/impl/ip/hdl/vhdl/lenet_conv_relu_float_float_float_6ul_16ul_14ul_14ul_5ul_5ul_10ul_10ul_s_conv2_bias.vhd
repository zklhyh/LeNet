-- ==============================================================
-- Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2020.2 (64-bit)
-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- ==============================================================
library ieee; 
use ieee.std_logic_1164.all; 
use ieee.std_logic_unsigned.all;

entity lenet_conv_relu_float_float_float_6ul_16ul_14ul_14ul_5ul_5ul_10ul_10ul_s_conv2_bias_rom is 
    generic(
             DWIDTH     : integer := 32; 
             AWIDTH     : integer := 4; 
             MEM_SIZE    : integer := 16
    ); 
    port (
          addr0      : in std_logic_vector(AWIDTH-1 downto 0); 
          ce0       : in std_logic; 
          q0         : out std_logic_vector(DWIDTH-1 downto 0);
          clk       : in std_logic
    ); 
end entity; 


architecture rtl of lenet_conv_relu_float_float_float_6ul_16ul_14ul_14ul_5ul_5ul_10ul_10ul_s_conv2_bias_rom is 

signal addr0_tmp : std_logic_vector(AWIDTH-1 downto 0); 
type mem_array is array (0 to MEM_SIZE-1) of std_logic_vector (DWIDTH-1 downto 0); 
signal mem : mem_array := (
    0 => "10111101101011111110110110010010", 
    1 => "10111110000010001110101101111101", 
    2 => "00111101010101011100110000000110", 
    3 => "00111100000011011111010100010100", 
    4 => "00111101100001000001110011010110", 
    5 => "10111100010001011100000111010000", 
    6 => "10111101110011001001100101101000", 
    7 => "00111101101001011010101001010111", 
    8 => "00111010101101110100101011011100", 
    9 => "10111110000011100111011000000010", 
    10 => "10111101000111100010110001101100", 
    11 => "10111100100010100100001010010111", 
    12 => "10111101010001011110101011101010", 
    13 => "00111101100100110000011001101100", 
    14 => "10111101011011000101101000011101", 
    15 => "00111011111101001101110001001001" );


begin 


memory_access_guard_0: process (addr0) 
begin
      addr0_tmp <= addr0;
--synthesis translate_off
      if (CONV_INTEGER(addr0) > mem_size-1) then
           addr0_tmp <= (others => '0');
      else 
           addr0_tmp <= addr0;
      end if;
--synthesis translate_on
end process;

p_rom_access: process (clk)  
begin 
    if (clk'event and clk = '1') then
        if (ce0 = '1') then 
            q0 <= mem(CONV_INTEGER(addr0_tmp)); 
        end if;
    end if;
end process;

end rtl;

Library IEEE;
use IEEE.std_logic_1164.all;

entity lenet_conv_relu_float_float_float_6ul_16ul_14ul_14ul_5ul_5ul_10ul_10ul_s_conv2_bias is
    generic (
        DataWidth : INTEGER := 32;
        AddressRange : INTEGER := 16;
        AddressWidth : INTEGER := 4);
    port (
        reset : IN STD_LOGIC;
        clk : IN STD_LOGIC;
        address0 : IN STD_LOGIC_VECTOR(AddressWidth - 1 DOWNTO 0);
        ce0 : IN STD_LOGIC;
        q0 : OUT STD_LOGIC_VECTOR(DataWidth - 1 DOWNTO 0));
end entity;

architecture arch of lenet_conv_relu_float_float_float_6ul_16ul_14ul_14ul_5ul_5ul_10ul_10ul_s_conv2_bias is
    component lenet_conv_relu_float_float_float_6ul_16ul_14ul_14ul_5ul_5ul_10ul_10ul_s_conv2_bias_rom is
        port (
            clk : IN STD_LOGIC;
            addr0 : IN STD_LOGIC_VECTOR;
            ce0 : IN STD_LOGIC;
            q0 : OUT STD_LOGIC_VECTOR);
    end component;



begin
    lenet_conv_relu_float_float_float_6ul_16ul_14ul_14ul_5ul_5ul_10ul_10ul_s_conv2_bias_rom_U :  component lenet_conv_relu_float_float_float_6ul_16ul_14ul_14ul_5ul_5ul_10ul_10ul_s_conv2_bias_rom
    port map (
        clk => clk,
        addr0 => address0,
        ce0 => ce0,
        q0 => q0);

end architecture;


