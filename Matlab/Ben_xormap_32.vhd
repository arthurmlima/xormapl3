library ieee;
use ieee.std_logic_1164.all;

entity Ben_xormap_32 is
  port (
    clk  : in  std_logic;
    rst  : in  std_logic;
    load : in  std_logic;
    en   : in  std_logic;
    a    : in  std_logic_vector(31 downto 0);
    s    : out std_logic_vector(31 downto 0)
  );
end Ben_xormap_32;

architecture rtl of Ben_xormap_32 is
  signal x_reg  : std_logic_vector(31 downto 0) := (others => '0');
  signal x_next : std_logic_vector(31 downto 0);

signal s_1_17 : std_logic;
signal s_1_18 : std_logic;
signal s_1_19 : std_logic;
signal s_1_20 : std_logic;
signal s_1_21 : std_logic;
signal s_1_22 : std_logic;
signal s_1_23 : std_logic;
signal s_1_24 : std_logic;
signal s_1_25 : std_logic;
signal s_1_26 : std_logic;
signal s_1_27 : std_logic;
signal s_1_28 : std_logic;
signal s_1_29 : std_logic;
signal s_1_30 : std_logic;
signal s_1_31 : std_logic;
signal s_1_32 : std_logic;
signal s_2_32 : std_logic;
signal s_3_32 : std_logic;
signal s_4_32 : std_logic;
signal s_5_32 : std_logic;
signal s_6_32 : std_logic;
signal s_7_32 : std_logic;
signal s_8_32 : std_logic;
signal s_9_32 : std_logic;
signal s_10_32 : std_logic;
signal s_11_32 : std_logic;
signal s_12_32 : std_logic;
signal s_13_32 : std_logic;
signal s_14_32 : std_logic;
signal s_15_32 : std_logic;
signal s_16_32 : std_logic;
signal s_17_32 : std_logic;
signal s_2_16 : std_logic;
signal s_2_17 : std_logic;
signal s_2_18 : std_logic;
signal s_2_19 : std_logic;
signal s_2_20 : std_logic;
signal s_2_21 : std_logic;
signal s_2_22 : std_logic;
signal s_2_23 : std_logic;
signal s_2_24 : std_logic;
signal s_2_25 : std_logic;
signal s_2_26 : std_logic;
signal s_2_27 : std_logic;
signal s_2_28 : std_logic;
signal s_2_29 : std_logic;
signal s_2_30 : std_logic;
signal s_2_31 : std_logic;
signal s_3_31 : std_logic;
signal s_4_31 : std_logic;
signal s_5_31 : std_logic;
signal s_6_31 : std_logic;
signal s_7_31 : std_logic;
signal s_8_31 : std_logic;
signal s_9_31 : std_logic;
signal s_10_31 : std_logic;
signal s_11_31 : std_logic;
signal s_12_31 : std_logic;
signal s_13_31 : std_logic;
signal s_14_31 : std_logic;
signal s_15_31 : std_logic;
signal s_16_31 : std_logic;
signal s_17_31 : std_logic;
signal s_18_31 : std_logic;
signal s_3_15 : std_logic;
signal s_3_16 : std_logic;
signal s_3_17 : std_logic;
signal s_3_18 : std_logic;
signal s_3_19 : std_logic;
signal s_3_20 : std_logic;
signal s_3_21 : std_logic;
signal s_3_22 : std_logic;
signal s_3_23 : std_logic;
signal s_3_24 : std_logic;
signal s_3_25 : std_logic;
signal s_3_26 : std_logic;
signal s_3_27 : std_logic;
signal s_3_28 : std_logic;
signal s_3_29 : std_logic;
signal s_3_30 : std_logic;
signal s_4_30 : std_logic;
signal s_5_30 : std_logic;
signal s_6_30 : std_logic;
signal s_7_30 : std_logic;
signal s_8_30 : std_logic;
signal s_9_30 : std_logic;
signal s_10_30 : std_logic;
signal s_11_30 : std_logic;
signal s_12_30 : std_logic;
signal s_13_30 : std_logic;
signal s_14_30 : std_logic;
signal s_15_30 : std_logic;
signal s_16_30 : std_logic;
signal s_17_30 : std_logic;
signal s_18_30 : std_logic;
signal s_19_30 : std_logic;
signal s_4_14 : std_logic;
signal s_4_15 : std_logic;
signal s_4_16 : std_logic;
signal s_4_17 : std_logic;
signal s_4_18 : std_logic;
signal s_4_19 : std_logic;
signal s_4_20 : std_logic;
signal s_4_21 : std_logic;
signal s_4_22 : std_logic;
signal s_4_23 : std_logic;
signal s_4_24 : std_logic;
signal s_4_25 : std_logic;
signal s_4_26 : std_logic;
signal s_4_27 : std_logic;
signal s_4_28 : std_logic;
signal s_4_29 : std_logic;
signal s_5_29 : std_logic;
signal s_6_29 : std_logic;
signal s_7_29 : std_logic;
signal s_8_29 : std_logic;
signal s_9_29 : std_logic;
signal s_10_29 : std_logic;
signal s_11_29 : std_logic;
signal s_12_29 : std_logic;
signal s_13_29 : std_logic;
signal s_14_29 : std_logic;
signal s_15_29 : std_logic;
signal s_16_29 : std_logic;
signal s_17_29 : std_logic;
signal s_18_29 : std_logic;
signal s_19_29 : std_logic;
signal s_20_29 : std_logic;
signal s_5_13 : std_logic;
signal s_5_14 : std_logic;
signal s_5_15 : std_logic;
signal s_5_16 : std_logic;
signal s_5_17 : std_logic;
signal s_5_18 : std_logic;
signal s_5_19 : std_logic;
signal s_5_20 : std_logic;
signal s_5_21 : std_logic;
signal s_5_22 : std_logic;
signal s_5_23 : std_logic;
signal s_5_24 : std_logic;
signal s_5_25 : std_logic;
signal s_5_26 : std_logic;
signal s_5_27 : std_logic;
signal s_5_28 : std_logic;
signal s_6_28 : std_logic;
signal s_7_28 : std_logic;
signal s_8_28 : std_logic;
signal s_9_28 : std_logic;
signal s_10_28 : std_logic;
signal s_11_28 : std_logic;
signal s_12_28 : std_logic;
signal s_13_28 : std_logic;
signal s_14_28 : std_logic;
signal s_15_28 : std_logic;
signal s_16_28 : std_logic;
signal s_17_28 : std_logic;
signal s_18_28 : std_logic;
signal s_19_28 : std_logic;
signal s_20_28 : std_logic;
signal s_21_28 : std_logic;
signal s_6_12 : std_logic;
signal s_6_13 : std_logic;
signal s_6_14 : std_logic;
signal s_6_15 : std_logic;
signal s_6_16 : std_logic;
signal s_6_17 : std_logic;
signal s_6_18 : std_logic;
signal s_6_19 : std_logic;
signal s_6_20 : std_logic;
signal s_6_21 : std_logic;
signal s_6_22 : std_logic;
signal s_6_23 : std_logic;
signal s_6_24 : std_logic;
signal s_6_25 : std_logic;
signal s_6_26 : std_logic;
signal s_6_27 : std_logic;
signal s_7_27 : std_logic;
signal s_8_27 : std_logic;
signal s_9_27 : std_logic;
signal s_10_27 : std_logic;
signal s_11_27 : std_logic;
signal s_12_27 : std_logic;
signal s_13_27 : std_logic;
signal s_14_27 : std_logic;
signal s_15_27 : std_logic;
signal s_16_27 : std_logic;
signal s_17_27 : std_logic;
signal s_18_27 : std_logic;
signal s_19_27 : std_logic;
signal s_20_27 : std_logic;
signal s_21_27 : std_logic;
signal s_22_27 : std_logic;
signal s_7_11 : std_logic;
signal s_7_12 : std_logic;
signal s_7_13 : std_logic;
signal s_7_14 : std_logic;
signal s_7_15 : std_logic;
signal s_7_16 : std_logic;
signal s_7_17 : std_logic;
signal s_7_18 : std_logic;
signal s_7_19 : std_logic;
signal s_7_20 : std_logic;
signal s_7_21 : std_logic;
signal s_7_22 : std_logic;
signal s_7_23 : std_logic;
signal s_7_24 : std_logic;
signal s_7_25 : std_logic;
signal s_7_26 : std_logic;
signal s_8_26 : std_logic;
signal s_9_26 : std_logic;
signal s_10_26 : std_logic;
signal s_11_26 : std_logic;
signal s_12_26 : std_logic;
signal s_13_26 : std_logic;
signal s_14_26 : std_logic;
signal s_15_26 : std_logic;
signal s_16_26 : std_logic;
signal s_17_26 : std_logic;
signal s_18_26 : std_logic;
signal s_19_26 : std_logic;
signal s_20_26 : std_logic;
signal s_21_26 : std_logic;
signal s_22_26 : std_logic;
signal s_23_26 : std_logic;
signal s_8_10 : std_logic;
signal s_8_11 : std_logic;
signal s_8_12 : std_logic;
signal s_8_13 : std_logic;
signal s_8_14 : std_logic;
signal s_8_15 : std_logic;
signal s_8_16 : std_logic;
signal s_8_17 : std_logic;
signal s_8_18 : std_logic;
signal s_8_19 : std_logic;
signal s_8_20 : std_logic;
signal s_8_21 : std_logic;
signal s_8_22 : std_logic;
signal s_8_23 : std_logic;
signal s_8_24 : std_logic;
signal s_8_25 : std_logic;
signal s_9_25 : std_logic;
signal s_10_25 : std_logic;
signal s_11_25 : std_logic;
signal s_12_25 : std_logic;
signal s_13_25 : std_logic;
signal s_14_25 : std_logic;
signal s_15_25 : std_logic;
signal s_16_25 : std_logic;
signal s_17_25 : std_logic;
signal s_18_25 : std_logic;
signal s_19_25 : std_logic;
signal s_20_25 : std_logic;
signal s_21_25 : std_logic;
signal s_22_25 : std_logic;
signal s_23_25 : std_logic;
signal s_24_25 : std_logic;
signal s_9_10 : std_logic;
signal s_9_11 : std_logic;
signal s_9_12 : std_logic;
signal s_9_13 : std_logic;
signal s_9_14 : std_logic;
signal s_9_15 : std_logic;
signal s_9_16 : std_logic;
signal s_9_17 : std_logic;
signal s_9_18 : std_logic;
signal s_9_19 : std_logic;
signal s_9_20 : std_logic;
signal s_9_21 : std_logic;
signal s_9_22 : std_logic;
signal s_9_23 : std_logic;
signal s_9_24 : std_logic;
signal s_10_24 : std_logic;
signal s_11_24 : std_logic;
signal s_12_24 : std_logic;
signal s_13_24 : std_logic;
signal s_14_24 : std_logic;
signal s_15_24 : std_logic;
signal s_16_24 : std_logic;
signal s_17_24 : std_logic;
signal s_18_24 : std_logic;
signal s_19_24 : std_logic;
signal s_20_24 : std_logic;
signal s_21_24 : std_logic;
signal s_22_24 : std_logic;
signal s_23_24 : std_logic;
signal s_10_11 : std_logic;
signal s_10_12 : std_logic;
signal s_10_13 : std_logic;
signal s_10_14 : std_logic;
signal s_10_15 : std_logic;
signal s_10_16 : std_logic;
signal s_10_17 : std_logic;
signal s_10_18 : std_logic;
signal s_10_19 : std_logic;
signal s_10_20 : std_logic;
signal s_10_21 : std_logic;
signal s_10_22 : std_logic;
signal s_10_23 : std_logic;
signal s_11_23 : std_logic;
signal s_12_23 : std_logic;
signal s_13_23 : std_logic;
signal s_14_23 : std_logic;
signal s_15_23 : std_logic;
signal s_16_23 : std_logic;
signal s_17_23 : std_logic;
signal s_18_23 : std_logic;
signal s_19_23 : std_logic;
signal s_20_23 : std_logic;
signal s_21_23 : std_logic;
signal s_22_23 : std_logic;
signal s_11_12 : std_logic;
signal s_11_13 : std_logic;
signal s_11_14 : std_logic;
signal s_11_15 : std_logic;
signal s_11_16 : std_logic;
signal s_11_17 : std_logic;
signal s_11_18 : std_logic;
signal s_11_19 : std_logic;
signal s_11_20 : std_logic;
signal s_11_21 : std_logic;
signal s_11_22 : std_logic;
signal s_12_22 : std_logic;
signal s_13_22 : std_logic;
signal s_14_22 : std_logic;
signal s_15_22 : std_logic;
signal s_16_22 : std_logic;
signal s_17_22 : std_logic;
signal s_18_22 : std_logic;
signal s_19_22 : std_logic;
signal s_20_22 : std_logic;
signal s_21_22 : std_logic;
signal s_12_13 : std_logic;
signal s_12_14 : std_logic;
signal s_12_15 : std_logic;
signal s_12_16 : std_logic;
signal s_12_17 : std_logic;
signal s_12_18 : std_logic;
signal s_12_19 : std_logic;
signal s_12_20 : std_logic;
signal s_12_21 : std_logic;
signal s_13_21 : std_logic;
signal s_14_21 : std_logic;
signal s_15_21 : std_logic;
signal s_16_21 : std_logic;
signal s_17_21 : std_logic;
signal s_18_21 : std_logic;
signal s_19_21 : std_logic;
signal s_20_21 : std_logic;
signal s_13_14 : std_logic;
signal s_13_15 : std_logic;
signal s_13_16 : std_logic;
signal s_13_17 : std_logic;
signal s_13_18 : std_logic;
signal s_13_19 : std_logic;
signal s_13_20 : std_logic;
signal s_14_20 : std_logic;
signal s_15_20 : std_logic;
signal s_16_20 : std_logic;
signal s_17_20 : std_logic;
signal s_18_20 : std_logic;
signal s_19_20 : std_logic;
signal s_14_15 : std_logic;
signal s_14_16 : std_logic;
signal s_14_17 : std_logic;
signal s_14_18 : std_logic;
signal s_14_19 : std_logic;
signal s_15_19 : std_logic;
signal s_16_19 : std_logic;
signal s_17_19 : std_logic;
signal s_18_19 : std_logic;
signal s_15_16 : std_logic;
signal s_15_17 : std_logic;
signal s_15_18 : std_logic;
signal s_16_18 : std_logic;
signal s_17_18 : std_logic;
signal s_16_17 : std_logic;
begin
    s_1_17 <= x_reg(0) xor x_reg(16);

    s_2_16 <= x_reg(1) xor x_reg(15);

    s_3_15 <= x_reg(2) xor x_reg(14);

    s_4_14 <= x_reg(3) xor x_reg(13);

    s_5_13 <= x_reg(4) xor x_reg(12);

    s_6_12 <= x_reg(5) xor x_reg(11);

    s_7_11 <= x_reg(6) xor x_reg(10);

    s_8_10 <= x_reg(7) xor x_reg(9);

    s_1_18 <= x_reg(0) xor x_reg(17);

    s_2_17 <= x_reg(1) xor x_reg(16);

    s_3_16 <= x_reg(2) xor x_reg(15);

    s_4_15 <= x_reg(3) xor x_reg(14);

    s_5_14 <= x_reg(4) xor x_reg(13);

    s_6_13 <= x_reg(5) xor x_reg(12);

    s_7_12 <= x_reg(6) xor x_reg(11);

    s_8_11 <= x_reg(7) xor x_reg(10);

    s_9_10 <= x_reg(8) xor x_reg(9);

    s_1_19 <= x_reg(0) xor x_reg(18);

    s_2_18 <= x_reg(1) xor x_reg(17);

    s_3_17 <= x_reg(2) xor x_reg(16);

    s_4_16 <= x_reg(3) xor x_reg(15);

    s_5_15 <= x_reg(4) xor x_reg(14);

    s_6_14 <= x_reg(5) xor x_reg(13);

    s_7_13 <= x_reg(6) xor x_reg(12);

    s_8_12 <= x_reg(7) xor x_reg(11);

    s_9_11 <= x_reg(8) xor x_reg(10);

    s_1_20 <= x_reg(0) xor x_reg(19);

    s_2_19 <= x_reg(1) xor x_reg(18);

    s_3_18 <= x_reg(2) xor x_reg(17);

    s_4_17 <= x_reg(3) xor x_reg(16);

    s_5_16 <= x_reg(4) xor x_reg(15);

    s_6_15 <= x_reg(5) xor x_reg(14);

    s_7_14 <= x_reg(6) xor x_reg(13);

    s_8_13 <= x_reg(7) xor x_reg(12);

    s_9_12 <= x_reg(8) xor x_reg(11);

    s_10_11 <= x_reg(9) xor x_reg(10);

    s_1_21 <= x_reg(0) xor x_reg(20);

    s_2_20 <= x_reg(1) xor x_reg(19);

    s_3_19 <= x_reg(2) xor x_reg(18);

    s_4_18 <= x_reg(3) xor x_reg(17);

    s_5_17 <= x_reg(4) xor x_reg(16);

    s_6_16 <= x_reg(5) xor x_reg(15);

    s_7_15 <= x_reg(6) xor x_reg(14);

    s_8_14 <= x_reg(7) xor x_reg(13);

    s_9_13 <= x_reg(8) xor x_reg(12);

    s_10_12 <= x_reg(9) xor x_reg(11);

    s_1_22 <= x_reg(0) xor x_reg(21);

    s_2_21 <= x_reg(1) xor x_reg(20);

    s_3_20 <= x_reg(2) xor x_reg(19);

    s_4_19 <= x_reg(3) xor x_reg(18);

    s_5_18 <= x_reg(4) xor x_reg(17);

    s_6_17 <= x_reg(5) xor x_reg(16);

    s_7_16 <= x_reg(6) xor x_reg(15);

    s_8_15 <= x_reg(7) xor x_reg(14);

    s_9_14 <= x_reg(8) xor x_reg(13);

    s_10_13 <= x_reg(9) xor x_reg(12);

    s_11_12 <= x_reg(10) xor x_reg(11);

    s_1_23 <= x_reg(0) xor x_reg(22);

    s_2_22 <= x_reg(1) xor x_reg(21);

    s_3_21 <= x_reg(2) xor x_reg(20);

    s_4_20 <= x_reg(3) xor x_reg(19);

    s_5_19 <= x_reg(4) xor x_reg(18);

    s_6_18 <= x_reg(5) xor x_reg(17);

    s_7_17 <= x_reg(6) xor x_reg(16);

    s_8_16 <= x_reg(7) xor x_reg(15);

    s_9_15 <= x_reg(8) xor x_reg(14);

    s_10_14 <= x_reg(9) xor x_reg(13);

    s_11_13 <= x_reg(10) xor x_reg(12);

    s_1_24 <= x_reg(0) xor x_reg(23);

    s_2_23 <= x_reg(1) xor x_reg(22);

    s_3_22 <= x_reg(2) xor x_reg(21);

    s_4_21 <= x_reg(3) xor x_reg(20);

    s_5_20 <= x_reg(4) xor x_reg(19);

    s_6_19 <= x_reg(5) xor x_reg(18);

    s_7_18 <= x_reg(6) xor x_reg(17);

    s_8_17 <= x_reg(7) xor x_reg(16);

    s_9_16 <= x_reg(8) xor x_reg(15);

    s_10_15 <= x_reg(9) xor x_reg(14);

    s_11_14 <= x_reg(10) xor x_reg(13);

    s_12_13 <= x_reg(11) xor x_reg(12);

    s_1_25 <= x_reg(0) xor x_reg(24);

    s_2_24 <= x_reg(1) xor x_reg(23);

    s_3_23 <= x_reg(2) xor x_reg(22);

    s_4_22 <= x_reg(3) xor x_reg(21);

    s_5_21 <= x_reg(4) xor x_reg(20);

    s_6_20 <= x_reg(5) xor x_reg(19);

    s_7_19 <= x_reg(6) xor x_reg(18);

    s_8_18 <= x_reg(7) xor x_reg(17);

    s_9_17 <= x_reg(8) xor x_reg(16);

    s_10_16 <= x_reg(9) xor x_reg(15);

    s_11_15 <= x_reg(10) xor x_reg(14);

    s_12_14 <= x_reg(11) xor x_reg(13);

    s_1_26 <= x_reg(0) xor x_reg(25);

    s_2_25 <= x_reg(1) xor x_reg(24);

    s_3_24 <= x_reg(2) xor x_reg(23);

    s_4_23 <= x_reg(3) xor x_reg(22);

    s_5_22 <= x_reg(4) xor x_reg(21);

    s_6_21 <= x_reg(5) xor x_reg(20);

    s_7_20 <= x_reg(6) xor x_reg(19);

    s_8_19 <= x_reg(7) xor x_reg(18);

    s_9_18 <= x_reg(8) xor x_reg(17);

    s_10_17 <= x_reg(9) xor x_reg(16);

    s_11_16 <= x_reg(10) xor x_reg(15);

    s_12_15 <= x_reg(11) xor x_reg(14);

    s_13_14 <= x_reg(12) xor x_reg(13);

    s_1_27 <= x_reg(0) xor x_reg(26);

    s_2_26 <= x_reg(1) xor x_reg(25);

    s_3_25 <= x_reg(2) xor x_reg(24);

    s_4_24 <= x_reg(3) xor x_reg(23);

    s_5_23 <= x_reg(4) xor x_reg(22);

    s_6_22 <= x_reg(5) xor x_reg(21);

    s_7_21 <= x_reg(6) xor x_reg(20);

    s_8_20 <= x_reg(7) xor x_reg(19);

    s_9_19 <= x_reg(8) xor x_reg(18);

    s_10_18 <= x_reg(9) xor x_reg(17);

    s_11_17 <= x_reg(10) xor x_reg(16);

    s_12_16 <= x_reg(11) xor x_reg(15);

    s_13_15 <= x_reg(12) xor x_reg(14);

    s_1_28 <= x_reg(0) xor x_reg(27);

    s_2_27 <= x_reg(1) xor x_reg(26);

    s_3_26 <= x_reg(2) xor x_reg(25);

    s_4_25 <= x_reg(3) xor x_reg(24);

    s_5_24 <= x_reg(4) xor x_reg(23);

    s_6_23 <= x_reg(5) xor x_reg(22);

    s_7_22 <= x_reg(6) xor x_reg(21);

    s_8_21 <= x_reg(7) xor x_reg(20);

    s_9_20 <= x_reg(8) xor x_reg(19);

    s_10_19 <= x_reg(9) xor x_reg(18);

    s_11_18 <= x_reg(10) xor x_reg(17);

    s_12_17 <= x_reg(11) xor x_reg(16);

    s_13_16 <= x_reg(12) xor x_reg(15);

    s_14_15 <= x_reg(13) xor x_reg(14);

    s_1_29 <= x_reg(0) xor x_reg(28);

    s_2_28 <= x_reg(1) xor x_reg(27);

    s_3_27 <= x_reg(2) xor x_reg(26);

    s_4_26 <= x_reg(3) xor x_reg(25);

    s_5_25 <= x_reg(4) xor x_reg(24);

    s_6_24 <= x_reg(5) xor x_reg(23);

    s_7_23 <= x_reg(6) xor x_reg(22);

    s_8_22 <= x_reg(7) xor x_reg(21);

    s_9_21 <= x_reg(8) xor x_reg(20);

    s_10_20 <= x_reg(9) xor x_reg(19);

    s_11_19 <= x_reg(10) xor x_reg(18);

    s_12_18 <= x_reg(11) xor x_reg(17);

    s_13_17 <= x_reg(12) xor x_reg(16);

    s_14_16 <= x_reg(13) xor x_reg(15);

    s_1_30 <= x_reg(0) xor x_reg(29);

    s_2_29 <= x_reg(1) xor x_reg(28);

    s_3_28 <= x_reg(2) xor x_reg(27);

    s_4_27 <= x_reg(3) xor x_reg(26);

    s_5_26 <= x_reg(4) xor x_reg(25);

    s_6_25 <= x_reg(5) xor x_reg(24);

    s_7_24 <= x_reg(6) xor x_reg(23);

    s_8_23 <= x_reg(7) xor x_reg(22);

    s_9_22 <= x_reg(8) xor x_reg(21);

    s_10_21 <= x_reg(9) xor x_reg(20);

    s_11_20 <= x_reg(10) xor x_reg(19);

    s_12_19 <= x_reg(11) xor x_reg(18);

    s_13_18 <= x_reg(12) xor x_reg(17);

    s_14_17 <= x_reg(13) xor x_reg(16);

    s_15_16 <= x_reg(14) xor x_reg(15);

    s_1_31 <= x_reg(0) xor x_reg(30);

    s_2_30 <= x_reg(1) xor x_reg(29);

    s_3_29 <= x_reg(2) xor x_reg(28);

    s_4_28 <= x_reg(3) xor x_reg(27);

    s_5_27 <= x_reg(4) xor x_reg(26);

    s_6_26 <= x_reg(5) xor x_reg(25);

    s_7_25 <= x_reg(6) xor x_reg(24);

    s_8_24 <= x_reg(7) xor x_reg(23);

    s_9_23 <= x_reg(8) xor x_reg(22);

    s_10_22 <= x_reg(9) xor x_reg(21);

    s_11_21 <= x_reg(10) xor x_reg(20);

    s_12_20 <= x_reg(11) xor x_reg(19);

    s_13_19 <= x_reg(12) xor x_reg(18);

    s_14_18 <= x_reg(13) xor x_reg(17);

    s_15_17 <= x_reg(14) xor x_reg(16);

    s_1_32 <= x_reg(0) xor x_reg(31);

    s_2_31 <= x_reg(1) xor x_reg(30);

    s_3_30 <= x_reg(2) xor x_reg(29);

    s_4_29 <= x_reg(3) xor x_reg(28);

    s_5_28 <= x_reg(4) xor x_reg(27);

    s_6_27 <= x_reg(5) xor x_reg(26);

    s_7_26 <= x_reg(6) xor x_reg(25);

    s_8_25 <= x_reg(7) xor x_reg(24);

    s_9_24 <= x_reg(8) xor x_reg(23);

    s_10_23 <= x_reg(9) xor x_reg(22);

    s_11_22 <= x_reg(10) xor x_reg(21);

    s_12_21 <= x_reg(11) xor x_reg(20);

    s_13_20 <= x_reg(12) xor x_reg(19);

    s_14_19 <= x_reg(13) xor x_reg(18);

    s_15_18 <= x_reg(14) xor x_reg(17);

    s_16_17 <= x_reg(15) xor x_reg(16);

    s_2_32 <= x_reg(1) xor x_reg(31);

    s_3_31 <= x_reg(2) xor x_reg(30);

    s_4_30 <= x_reg(3) xor x_reg(29);

    s_5_29 <= x_reg(4) xor x_reg(28);

    s_6_28 <= x_reg(5) xor x_reg(27);

    s_7_27 <= x_reg(6) xor x_reg(26);

    s_8_26 <= x_reg(7) xor x_reg(25);

    s_9_25 <= x_reg(8) xor x_reg(24);

    s_10_24 <= x_reg(9) xor x_reg(23);

    s_11_23 <= x_reg(10) xor x_reg(22);

    s_12_22 <= x_reg(11) xor x_reg(21);

    s_13_21 <= x_reg(12) xor x_reg(20);

    s_14_20 <= x_reg(13) xor x_reg(19);

    s_15_19 <= x_reg(14) xor x_reg(18);

    s_16_18 <= x_reg(15) xor x_reg(17);

    s_3_32 <= x_reg(2) xor x_reg(31);

    s_4_31 <= x_reg(3) xor x_reg(30);

    s_5_30 <= x_reg(4) xor x_reg(29);

    s_6_29 <= x_reg(5) xor x_reg(28);

    s_7_28 <= x_reg(6) xor x_reg(27);

    s_8_27 <= x_reg(7) xor x_reg(26);

    s_9_26 <= x_reg(8) xor x_reg(25);

    s_10_25 <= x_reg(9) xor x_reg(24);

    s_11_24 <= x_reg(10) xor x_reg(23);

    s_12_23 <= x_reg(11) xor x_reg(22);

    s_13_22 <= x_reg(12) xor x_reg(21);

    s_14_21 <= x_reg(13) xor x_reg(20);

    s_15_20 <= x_reg(14) xor x_reg(19);

    s_16_19 <= x_reg(15) xor x_reg(18);

    s_17_18 <= x_reg(16) xor x_reg(17);

    s_4_32 <= x_reg(3) xor x_reg(31);

    s_5_31 <= x_reg(4) xor x_reg(30);

    s_6_30 <= x_reg(5) xor x_reg(29);

    s_7_29 <= x_reg(6) xor x_reg(28);

    s_8_28 <= x_reg(7) xor x_reg(27);

    s_9_27 <= x_reg(8) xor x_reg(26);

    s_10_26 <= x_reg(9) xor x_reg(25);

    s_11_25 <= x_reg(10) xor x_reg(24);

    s_12_24 <= x_reg(11) xor x_reg(23);

    s_13_23 <= x_reg(12) xor x_reg(22);

    s_14_22 <= x_reg(13) xor x_reg(21);

    s_15_21 <= x_reg(14) xor x_reg(20);

    s_16_20 <= x_reg(15) xor x_reg(19);

    s_17_19 <= x_reg(16) xor x_reg(18);

    s_5_32 <= x_reg(4) xor x_reg(31);

    s_6_31 <= x_reg(5) xor x_reg(30);

    s_7_30 <= x_reg(6) xor x_reg(29);

    s_8_29 <= x_reg(7) xor x_reg(28);

    s_9_28 <= x_reg(8) xor x_reg(27);

    s_10_27 <= x_reg(9) xor x_reg(26);

    s_11_26 <= x_reg(10) xor x_reg(25);

    s_12_25 <= x_reg(11) xor x_reg(24);

    s_13_24 <= x_reg(12) xor x_reg(23);

    s_14_23 <= x_reg(13) xor x_reg(22);

    s_15_22 <= x_reg(14) xor x_reg(21);

    s_16_21 <= x_reg(15) xor x_reg(20);

    s_17_20 <= x_reg(16) xor x_reg(19);

    s_18_19 <= x_reg(17) xor x_reg(18);

    s_6_32 <= x_reg(5) xor x_reg(31);

    s_7_31 <= x_reg(6) xor x_reg(30);

    s_8_30 <= x_reg(7) xor x_reg(29);

    s_9_29 <= x_reg(8) xor x_reg(28);

    s_10_28 <= x_reg(9) xor x_reg(27);

    s_11_27 <= x_reg(10) xor x_reg(26);

    s_12_26 <= x_reg(11) xor x_reg(25);

    s_13_25 <= x_reg(12) xor x_reg(24);

    s_14_24 <= x_reg(13) xor x_reg(23);

    s_15_23 <= x_reg(14) xor x_reg(22);

    s_16_22 <= x_reg(15) xor x_reg(21);

    s_17_21 <= x_reg(16) xor x_reg(20);

    s_18_20 <= x_reg(17) xor x_reg(19);

    s_7_32 <= x_reg(6) xor x_reg(31);

    s_8_31 <= x_reg(7) xor x_reg(30);

    s_9_30 <= x_reg(8) xor x_reg(29);

    s_10_29 <= x_reg(9) xor x_reg(28);

    s_11_28 <= x_reg(10) xor x_reg(27);

    s_12_27 <= x_reg(11) xor x_reg(26);

    s_13_26 <= x_reg(12) xor x_reg(25);

    s_14_25 <= x_reg(13) xor x_reg(24);

    s_15_24 <= x_reg(14) xor x_reg(23);

    s_16_23 <= x_reg(15) xor x_reg(22);

    s_17_22 <= x_reg(16) xor x_reg(21);

    s_18_21 <= x_reg(17) xor x_reg(20);

    s_19_20 <= x_reg(18) xor x_reg(19);

    s_8_32 <= x_reg(7) xor x_reg(31);

    s_9_31 <= x_reg(8) xor x_reg(30);

    s_10_30 <= x_reg(9) xor x_reg(29);

    s_11_29 <= x_reg(10) xor x_reg(28);

    s_12_28 <= x_reg(11) xor x_reg(27);

    s_13_27 <= x_reg(12) xor x_reg(26);

    s_14_26 <= x_reg(13) xor x_reg(25);

    s_15_25 <= x_reg(14) xor x_reg(24);

    s_16_24 <= x_reg(15) xor x_reg(23);

    s_17_23 <= x_reg(16) xor x_reg(22);

    s_18_22 <= x_reg(17) xor x_reg(21);

    s_19_21 <= x_reg(18) xor x_reg(20);

    s_9_32 <= x_reg(8) xor x_reg(31);

    s_10_31 <= x_reg(9) xor x_reg(30);

    s_11_30 <= x_reg(10) xor x_reg(29);

    s_12_29 <= x_reg(11) xor x_reg(28);

    s_13_28 <= x_reg(12) xor x_reg(27);

    s_14_27 <= x_reg(13) xor x_reg(26);

    s_15_26 <= x_reg(14) xor x_reg(25);

    s_16_25 <= x_reg(15) xor x_reg(24);

    s_17_24 <= x_reg(16) xor x_reg(23);

    s_18_23 <= x_reg(17) xor x_reg(22);

    s_19_22 <= x_reg(18) xor x_reg(21);

    s_20_21 <= x_reg(19) xor x_reg(20);

    s_10_32 <= x_reg(9) xor x_reg(31);

    s_11_31 <= x_reg(10) xor x_reg(30);

    s_12_30 <= x_reg(11) xor x_reg(29);

    s_13_29 <= x_reg(12) xor x_reg(28);

    s_14_28 <= x_reg(13) xor x_reg(27);

    s_15_27 <= x_reg(14) xor x_reg(26);

    s_16_26 <= x_reg(15) xor x_reg(25);

    s_17_25 <= x_reg(16) xor x_reg(24);

    s_18_24 <= x_reg(17) xor x_reg(23);

    s_19_23 <= x_reg(18) xor x_reg(22);

    s_20_22 <= x_reg(19) xor x_reg(21);

    s_11_32 <= x_reg(10) xor x_reg(31);

    s_12_31 <= x_reg(11) xor x_reg(30);

    s_13_30 <= x_reg(12) xor x_reg(29);

    s_14_29 <= x_reg(13) xor x_reg(28);

    s_15_28 <= x_reg(14) xor x_reg(27);

    s_16_27 <= x_reg(15) xor x_reg(26);

    s_17_26 <= x_reg(16) xor x_reg(25);

    s_18_25 <= x_reg(17) xor x_reg(24);

    s_19_24 <= x_reg(18) xor x_reg(23);

    s_20_23 <= x_reg(19) xor x_reg(22);

    s_21_22 <= x_reg(20) xor x_reg(21);

    s_12_32 <= x_reg(11) xor x_reg(31);

    s_13_31 <= x_reg(12) xor x_reg(30);

    s_14_30 <= x_reg(13) xor x_reg(29);

    s_15_29 <= x_reg(14) xor x_reg(28);

    s_16_28 <= x_reg(15) xor x_reg(27);

    s_17_27 <= x_reg(16) xor x_reg(26);

    s_18_26 <= x_reg(17) xor x_reg(25);

    s_19_25 <= x_reg(18) xor x_reg(24);

    s_20_24 <= x_reg(19) xor x_reg(23);

    s_21_23 <= x_reg(20) xor x_reg(22);

    s_13_32 <= x_reg(12) xor x_reg(31);

    s_14_31 <= x_reg(13) xor x_reg(30);

    s_15_30 <= x_reg(14) xor x_reg(29);

    s_16_29 <= x_reg(15) xor x_reg(28);

    s_17_28 <= x_reg(16) xor x_reg(27);

    s_18_27 <= x_reg(17) xor x_reg(26);

    s_19_26 <= x_reg(18) xor x_reg(25);

    s_20_25 <= x_reg(19) xor x_reg(24);

    s_21_24 <= x_reg(20) xor x_reg(23);

    s_22_23 <= x_reg(21) xor x_reg(22);

    s_14_32 <= x_reg(13) xor x_reg(31);

    s_15_31 <= x_reg(14) xor x_reg(30);

    s_16_30 <= x_reg(15) xor x_reg(29);

    s_17_29 <= x_reg(16) xor x_reg(28);

    s_18_28 <= x_reg(17) xor x_reg(27);

    s_19_27 <= x_reg(18) xor x_reg(26);

    s_20_26 <= x_reg(19) xor x_reg(25);

    s_21_25 <= x_reg(20) xor x_reg(24);

    s_22_24 <= x_reg(21) xor x_reg(23);

    s_15_32 <= x_reg(14) xor x_reg(31);

    s_16_31 <= x_reg(15) xor x_reg(30);

    s_17_30 <= x_reg(16) xor x_reg(29);

    s_18_29 <= x_reg(17) xor x_reg(28);

    s_19_28 <= x_reg(18) xor x_reg(27);

    s_20_27 <= x_reg(19) xor x_reg(26);

    s_21_26 <= x_reg(20) xor x_reg(25);

    s_22_25 <= x_reg(21) xor x_reg(24);

    s_23_24 <= x_reg(22) xor x_reg(23);

    s_16_32 <= x_reg(15) xor x_reg(31);

    s_17_31 <= x_reg(16) xor x_reg(30);

    s_18_30 <= x_reg(17) xor x_reg(29);

    s_19_29 <= x_reg(18) xor x_reg(28);

    s_20_28 <= x_reg(19) xor x_reg(27);

    s_21_27 <= x_reg(20) xor x_reg(26);

    s_22_26 <= x_reg(21) xor x_reg(25);

    s_23_25 <= x_reg(22) xor x_reg(24);

    s_17_32 <= x_reg(16) xor x_reg(31);

    s_18_31 <= x_reg(17) xor x_reg(30);

    s_19_30 <= x_reg(18) xor x_reg(29);

    s_20_29 <= x_reg(19) xor x_reg(28);

    s_21_28 <= x_reg(20) xor x_reg(27);

    s_22_27 <= x_reg(21) xor x_reg(26);

    s_23_26 <= x_reg(22) xor x_reg(25);

    s_24_25 <= x_reg(23) xor x_reg(24);

 x_next(0)<= ((s_17_32) xor (s_18_31) xor (s_19_30) xor (s_20_29) xor (s_21_28) xor (s_22_27) xor (s_23_26) xor (s_24_25));
 x_next(1)<= ((s_16_32) xor (s_17_31) xor (s_18_30) xor (s_19_29) xor (s_20_28) xor (s_21_27) xor (s_22_26) xor (s_23_25));
 x_next(2)<= ((s_15_32) xor (s_16_31) xor (s_17_30) xor (s_18_29) xor (s_19_28) xor (s_20_27) xor (s_21_26) xor (s_22_25) xor (s_23_24));
 x_next(3)<= ((s_14_32) xor (s_15_31) xor (s_16_30) xor (s_17_29) xor (s_18_28) xor (s_19_27) xor (s_20_26) xor (s_21_25) xor (s_22_24));
 x_next(4)<= ((s_13_32) xor (s_14_31) xor (s_15_30) xor (s_16_29) xor (s_17_28) xor (s_18_27) xor (s_19_26) xor (s_20_25) xor (s_21_24) xor (s_22_23));
 x_next(5)<= ((s_12_32) xor (s_13_31) xor (s_14_30) xor (s_15_29) xor (s_16_28) xor (s_17_27) xor (s_18_26) xor (s_19_25) xor (s_20_24) xor (s_21_23));
 x_next(6)<= ((s_11_32) xor (s_12_31) xor (s_13_30) xor (s_14_29) xor (s_15_28) xor (s_16_27) xor (s_17_26) xor (s_18_25) xor (s_19_24) xor (s_20_23) xor (s_21_22));
 x_next(7)<= ((s_10_32) xor (s_11_31) xor (s_12_30) xor (s_13_29) xor (s_14_28) xor (s_15_27) xor (s_16_26) xor (s_17_25) xor (s_18_24) xor (s_19_23) xor (s_20_22));
 x_next(8)<= ((s_9_32) xor (s_10_31) xor (s_11_30) xor (s_12_29) xor (s_13_28) xor (s_14_27) xor (s_15_26) xor (s_16_25) xor (s_17_24) xor (s_18_23) xor (s_19_22) xor (s_20_21));
 x_next(9)<= ((s_8_32) xor (s_9_31) xor (s_10_30) xor (s_11_29) xor (s_12_28) xor (s_13_27) xor (s_14_26) xor (s_15_25) xor (s_16_24) xor (s_17_23) xor (s_18_22) xor (s_19_21));
 x_next(10)<= ((s_7_32) xor (s_8_31) xor (s_9_30) xor (s_10_29) xor (s_11_28) xor (s_12_27) xor (s_13_26) xor (s_14_25) xor (s_15_24) xor (s_16_23) xor (s_17_22) xor (s_18_21) xor (s_19_20));
 x_next(11)<= ((s_6_32) xor (s_7_31) xor (s_8_30) xor (s_9_29) xor (s_10_28) xor (s_11_27) xor (s_12_26) xor (s_13_25) xor (s_14_24) xor (s_15_23) xor (s_16_22) xor (s_17_21) xor (s_18_20));
 x_next(12)<= ((s_5_32) xor (s_6_31) xor (s_7_30) xor (s_8_29) xor (s_9_28) xor (s_10_27) xor (s_11_26) xor (s_12_25) xor (s_13_24) xor (s_14_23) xor (s_15_22) xor (s_16_21) xor (s_17_20) xor (s_18_19));
 x_next(13)<= ((s_4_32) xor (s_5_31) xor (s_6_30) xor (s_7_29) xor (s_8_28) xor (s_9_27) xor (s_10_26) xor (s_11_25) xor (s_12_24) xor (s_13_23) xor (s_14_22) xor (s_15_21) xor (s_16_20) xor (s_17_19));
 x_next(14)<= ((s_3_32) xor (s_4_31) xor (s_5_30) xor (s_6_29) xor (s_7_28) xor (s_8_27) xor (s_9_26) xor (s_10_25) xor (s_11_24) xor (s_12_23) xor (s_13_22) xor (s_14_21) xor (s_15_20) xor (s_16_19) xor (s_17_18));
 x_next(15)<= ((s_2_32) xor (s_3_31) xor (s_4_30) xor (s_5_29) xor (s_6_28) xor (s_7_27) xor (s_8_26) xor (s_9_25) xor (s_10_24) xor (s_11_23) xor (s_12_22) xor (s_13_21) xor (s_14_20) xor (s_15_19) xor (s_16_18));
 x_next(16)<= ((s_1_32) xor (s_2_31) xor (s_3_30) xor (s_4_29) xor (s_5_28) xor (s_6_27) xor (s_7_26) xor (s_8_25) xor (s_9_24) xor (s_10_23) xor (s_11_22) xor (s_12_21) xor (s_13_20) xor (s_14_19) xor (s_15_18) xor (s_16_17));
 x_next(17)<= ((s_1_31) xor (s_2_30) xor (s_3_29) xor (s_4_28) xor (s_5_27) xor (s_6_26) xor (s_7_25) xor (s_8_24) xor (s_9_23) xor (s_10_22) xor (s_11_21) xor (s_12_20) xor (s_13_19) xor (s_14_18) xor (s_15_17));
 x_next(18)<= ((s_1_30) xor (s_2_29) xor (s_3_28) xor (s_4_27) xor (s_5_26) xor (s_6_25) xor (s_7_24) xor (s_8_23) xor (s_9_22) xor (s_10_21) xor (s_11_20) xor (s_12_19) xor (s_13_18) xor (s_14_17) xor (s_15_16));
 x_next(19)<= ((s_1_29) xor (s_2_28) xor (s_3_27) xor (s_4_26) xor (s_5_25) xor (s_6_24) xor (s_7_23) xor (s_8_22) xor (s_9_21) xor (s_10_20) xor (s_11_19) xor (s_12_18) xor (s_13_17) xor (s_14_16));
 x_next(20)<= ((s_1_28) xor (s_2_27) xor (s_3_26) xor (s_4_25) xor (s_5_24) xor (s_6_23) xor (s_7_22) xor (s_8_21) xor (s_9_20) xor (s_10_19) xor (s_11_18) xor (s_12_17) xor (s_13_16) xor (s_14_15));
 x_next(21)<= ((s_1_27) xor (s_2_26) xor (s_3_25) xor (s_4_24) xor (s_5_23) xor (s_6_22) xor (s_7_21) xor (s_8_20) xor (s_9_19) xor (s_10_18) xor (s_11_17) xor (s_12_16) xor (s_13_15));
 x_next(22)<= ((s_1_26) xor (s_2_25) xor (s_3_24) xor (s_4_23) xor (s_5_22) xor (s_6_21) xor (s_7_20) xor (s_8_19) xor (s_9_18) xor (s_10_17) xor (s_11_16) xor (s_12_15) xor (s_13_14));
 x_next(23)<= ((s_1_25) xor (s_2_24) xor (s_3_23) xor (s_4_22) xor (s_5_21) xor (s_6_20) xor (s_7_19) xor (s_8_18) xor (s_9_17) xor (s_10_16) xor (s_11_15) xor (s_12_14));
 x_next(24)<= ((s_1_24) xor (s_2_23) xor (s_3_22) xor (s_4_21) xor (s_5_20) xor (s_6_19) xor (s_7_18) xor (s_8_17) xor (s_9_16) xor (s_10_15) xor (s_11_14) xor (s_12_13));
 x_next(25)<= ((s_1_23) xor (s_2_22) xor (s_3_21) xor (s_4_20) xor (s_5_19) xor (s_6_18) xor (s_7_17) xor (s_8_16) xor (s_9_15) xor (s_10_14) xor (s_11_13));
 x_next(26)<= ((s_1_22) xor (s_2_21) xor (s_3_20) xor (s_4_19) xor (s_5_18) xor (s_6_17) xor (s_7_16) xor (s_8_15) xor (s_9_14) xor (s_10_13) xor (s_11_12));
 x_next(27)<= ((s_1_21) xor (s_2_20) xor (s_3_19) xor (s_4_18) xor (s_5_17) xor (s_6_16) xor (s_7_15) xor (s_8_14) xor (s_9_13) xor (s_10_12));
 x_next(28)<= ((s_1_20) xor (s_2_19) xor (s_3_18) xor (s_4_17) xor (s_5_16) xor (s_6_15) xor (s_7_14) xor (s_8_13) xor (s_9_12) xor (s_10_11));
 x_next(29)<= ((s_1_19) xor (s_2_18) xor (s_3_17) xor (s_4_16) xor (s_5_15) xor (s_6_14) xor (s_7_13) xor (s_8_12) xor (s_9_11));
 x_next(30)<= ((s_1_18) xor (s_2_17) xor (s_3_16) xor (s_4_15) xor (s_5_14) xor (s_6_13) xor (s_7_12) xor (s_8_11) xor (s_9_10));
 x_next(31)<= ((s_1_17) xor (s_2_16) xor (s_3_15) xor (s_4_14) xor (s_5_13) xor (s_6_12) xor (s_7_11) xor (s_8_10));
  process(clk)
  begin
    if rising_edge(clk) then
      if rst = '1' then
        x_reg <= (others => '0');
      elsif load = '1' then
        x_reg <= a;
      elsif en = '1' then
        x_reg <= x_next;
      end if;
    end if;
  end process;

  s <= x_reg;
end rtl;
