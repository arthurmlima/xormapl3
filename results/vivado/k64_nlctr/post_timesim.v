// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Thu Aug 13 12:34:05 2026
// Host        : arthur-Precision-5820-Tower-X-Series running 64-bit Ubuntu 22.04.5 LTS
// Command     : write_verilog -force -mode timesim -rename_top xormap_post -sdf_anno true -sdf_file
//               /home/arthur/xormapverilog/results/vivado/k64_nlctr/post_timesim.sdf
//               /home/arthur/xormapverilog/results/vivado/k64_nlctr/post_timesim.v
// Design      : Ben_xormap_64_nlctr
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7z007sclg225-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* ECO_CHECKSUM = "2fdca5c" *) 
(* NotValidForBitStream *)
module xormap_post
   (clk,
    rst,
    load,
    en,
    a,
    s);
  input clk;
  input rst;
  input load;
  input en;
  input [63:0]a;
  output [63:0]s;

  wire [63:0]a;
  wire clk;
  wire [0:0]counter_next;
  wire \counter_reg[63]_i_1_n_0 ;
  wire \counter_reg_reg_n_0_[0] ;
  wire en;
  wire load;
  wire p_0_in;
  wire p_0_in12_in;
  wire p_0_in2_in;
  wire p_0_in6_in;
  wire p_0_in9_in;
  wire p_1_in;
  wire p_1_in102_in;
  wire p_1_in116_in;
  wire p_1_in129_in;
  wire p_1_in143_in;
  wire p_1_in157_in;
  wire p_1_in172_in;
  wire p_1_in189_in;
  wire p_1_in203_in;
  wire p_1_in218_in;
  wire p_1_in232_in;
  wire p_1_in246_in;
  wire p_1_in261_in;
  wire p_1_in275_in;
  wire p_1_in290_in;
  wire p_1_in304_in;
  wire p_1_in319_in;
  wire p_1_in336_in;
  wire p_1_in350_in;
  wire p_1_in35_in;
  wire p_1_in365_in;
  wire p_1_in379_in;
  wire p_1_in393_in;
  wire p_1_in408_in;
  wire p_1_in423_in;
  wire p_1_in438_in;
  wire p_1_in452_in;
  wire p_1_in467_in;
  wire p_1_in483_in;
  wire p_1_in496_in;
  wire p_1_in49_in;
  wire p_1_in510_in;
  wire p_1_in523_in;
  wire p_1_in536_in;
  wire p_1_in550_in;
  wire p_1_in564_in;
  wire p_1_in578_in;
  wire p_1_in591_in;
  wire p_1_in605_in;
  wire p_1_in621_in;
  wire p_1_in62_in;
  wire p_1_in634_in;
  wire p_1_in648_in;
  wire p_1_in661_in;
  wire p_1_in674_in;
  wire p_1_in690_in;
  wire p_1_in704_in;
  wire p_1_in718_in;
  wire p_1_in731_in;
  wire p_1_in745_in;
  wire p_1_in75_in;
  wire p_1_in761_in;
  wire p_1_in774_in;
  wire p_1_in788_in;
  wire p_1_in828_in;
  wire p_1_in89_in;
  wire [63:0]p_1_in__0;
  wire p_2_in;
  wire p_3_in;
  wire rst;
  wire [63:0]s;
  wire x_nl1_10167_out;
  wire x_nl1_11184_out;
  wire x_nl1_12;
  wire x_nl1_13213_out;
  wire x_nl1_14;
  wire x_nl1_15;
  wire x_nl1_16256_out;
  wire x_nl1_17270_out;
  wire x_nl1_18285_out;
  wire x_nl1_19;
  wire x_nl1_20314_out;
  wire x_nl1_21331_out;
  wire x_nl1_22;
  wire x_nl1_23360_out;
  wire x_nl1_24;
  wire x_nl1_25;
  wire x_nl1_26403_out;
  wire x_nl1_27418_out;
  wire x_nl1_28433_out;
  wire x_nl1_29;
  wire x_nl1_30462_out;
  wire x_nl1_31478_out;
  wire x_nl1_32;
  wire x_nl1_33505_out;
  wire x_nl1_34;
  wire x_nl1_35;
  wire x_nl1_36545_out;
  wire x_nl1_37559_out;
  wire x_nl1_38573_out;
  wire x_nl1_39;
  wire x_nl1_40600_out;
  wire x_nl1_41616_out;
  wire x_nl1_42;
  wire x_nl1_43643_out;
  wire x_nl1_44;
  wire x_nl1_45;
  wire x_nl1_46683_out;
  wire x_nl1_47699_out;
  wire x_nl1_48713_out;
  wire x_nl1_49;
  wire x_nl1_5;
  wire x_nl1_50740_out;
  wire x_nl1_51756_out;
  wire x_nl1_52;
  wire x_nl1_53783_out;
  wire x_nl1_54;
  wire x_nl1_55;
  wire x_nl1_56821_out;
  wire x_nl1_57837_out;
  wire x_nl1_58850_out;
  wire x_nl1_59;
  wire x_nl1_6;
  wire x_nl1_60851_out;
  wire x_nl1_61852_out;
  wire x_nl1_62;
  wire x_nl1_63853_out;
  wire x_nl1_7;
  wire x_nl1_8;
  wire x_nl1_9;
  wire x_nl2_0;
  wire x_nl2_1;
  wire x_nl2_2;
  wire x_nl2_3;
  wire x_nl2_4;
  wire x_ranked_1;
  wire x_ranked_10;
  wire x_ranked_11;
  wire x_ranked_12;
  wire x_ranked_13;
  wire x_ranked_14;
  wire x_ranked_15;
  wire x_ranked_16;
  wire x_ranked_17;
  wire x_ranked_18;
  wire x_ranked_19;
  wire x_ranked_2;
  wire x_ranked_20;
  wire x_ranked_21;
  wire x_ranked_22;
  wire x_ranked_23;
  wire x_ranked_24;
  wire x_ranked_25;
  wire x_ranked_26;
  wire x_ranked_27;
  wire x_ranked_28;
  wire x_ranked_29;
  wire x_ranked_3;
  wire x_ranked_30;
  wire x_ranked_31;
  wire x_ranked_32;
  wire x_ranked_33;
  wire x_ranked_34;
  wire x_ranked_35;
  wire x_ranked_36;
  wire x_ranked_37;
  wire x_ranked_38;
  wire x_ranked_39;
  wire x_ranked_4;
  wire x_ranked_40;
  wire x_ranked_41;
  wire x_ranked_42;
  wire x_ranked_43;
  wire x_ranked_44;
  wire x_ranked_45;
  wire x_ranked_46;
  wire x_ranked_47;
  wire x_ranked_48;
  wire x_ranked_49;
  wire x_ranked_5;
  wire x_ranked_50;
  wire x_ranked_51;
  wire x_ranked_52;
  wire x_ranked_53;
  wire x_ranked_54;
  wire x_ranked_55;
  wire x_ranked_56;
  wire x_ranked_57;
  wire x_ranked_58;
  wire x_ranked_6;
  wire x_ranked_7;
  wire x_ranked_8;
  wire x_ranked_9;
  wire \x_reg[0]_i_10_n_0 ;
  wire \x_reg[0]_i_11_n_0 ;
  wire \x_reg[0]_i_12_n_0 ;
  wire \x_reg[0]_i_3_n_0 ;
  wire \x_reg[0]_i_4_n_0 ;
  wire \x_reg[0]_i_5_n_0 ;
  wire \x_reg[0]_i_6_n_0 ;
  wire \x_reg[0]_i_7_n_0 ;
  wire \x_reg[0]_i_8_n_0 ;
  wire \x_reg[0]_i_9_n_0 ;
  wire \x_reg[10]_i_2_n_0 ;
  wire \x_reg[10]_i_3_n_0 ;
  wire \x_reg[10]_i_4_n_0 ;
  wire \x_reg[11]_i_2_n_0 ;
  wire \x_reg[11]_i_3_n_0 ;
  wire \x_reg[12]_i_2_n_0 ;
  wire \x_reg[12]_i_3_n_0 ;
  wire \x_reg[13]_i_2_n_0 ;
  wire \x_reg[13]_i_3_n_0 ;
  wire \x_reg[14]_i_2_n_0 ;
  wire \x_reg[14]_i_3_n_0 ;
  wire \x_reg[15]_i_10_n_0 ;
  wire \x_reg[15]_i_11_n_0 ;
  wire \x_reg[15]_i_12_n_0 ;
  wire \x_reg[15]_i_13_n_0 ;
  wire \x_reg[15]_i_2_n_0 ;
  wire \x_reg[15]_i_3_n_0 ;
  wire \x_reg[15]_i_6_n_0 ;
  wire \x_reg[15]_i_7_n_0 ;
  wire \x_reg[15]_i_8_n_0 ;
  wire \x_reg[15]_i_9_n_0 ;
  wire \x_reg[16]_i_10_n_0 ;
  wire \x_reg[16]_i_11_n_0 ;
  wire \x_reg[16]_i_2_n_0 ;
  wire \x_reg[16]_i_3_n_0 ;
  wire \x_reg[16]_i_6_n_0 ;
  wire \x_reg[16]_i_7_n_0 ;
  wire \x_reg[16]_i_8_n_0 ;
  wire \x_reg[16]_i_9_n_0 ;
  wire \x_reg[17]_i_2_n_0 ;
  wire \x_reg[17]_i_3_n_0 ;
  wire \x_reg[17]_i_6_n_0 ;
  wire \x_reg[17]_i_7_n_0 ;
  wire \x_reg[18]_i_2_n_0 ;
  wire \x_reg[18]_i_3_n_0 ;
  wire \x_reg[18]_i_6_n_0 ;
  wire \x_reg[18]_i_7_n_0 ;
  wire \x_reg[19]_i_2_n_0 ;
  wire \x_reg[19]_i_3_n_0 ;
  wire \x_reg[19]_i_4_n_0 ;
  wire \x_reg[1]_i_4_n_0 ;
  wire \x_reg[1]_i_5_n_0 ;
  wire \x_reg[1]_i_6_n_0 ;
  wire \x_reg[1]_i_7_n_0 ;
  wire \x_reg[1]_i_8_n_0 ;
  wire \x_reg[1]_i_9_n_0 ;
  wire \x_reg[20]_i_2_n_0 ;
  wire \x_reg[20]_i_3_n_0 ;
  wire \x_reg[20]_i_6_n_0 ;
  wire \x_reg[20]_i_7_n_0 ;
  wire \x_reg[20]_i_8_n_0 ;
  wire \x_reg[21]_i_2_n_0 ;
  wire \x_reg[21]_i_3_n_0 ;
  wire \x_reg[21]_i_6_n_0 ;
  wire \x_reg[22]_i_2_n_0 ;
  wire \x_reg[22]_i_3_n_0 ;
  wire \x_reg[22]_i_6_n_0 ;
  wire \x_reg[22]_i_7_n_0 ;
  wire \x_reg[23]_i_10_n_0 ;
  wire \x_reg[23]_i_11_n_0 ;
  wire \x_reg[23]_i_12_n_0 ;
  wire \x_reg[23]_i_13_n_0 ;
  wire \x_reg[23]_i_14_n_0 ;
  wire \x_reg[23]_i_2_n_0 ;
  wire \x_reg[23]_i_3_n_0 ;
  wire \x_reg[23]_i_4_n_0 ;
  wire \x_reg[23]_i_5_n_0 ;
  wire \x_reg[23]_i_8_n_0 ;
  wire \x_reg[23]_i_9_n_0 ;
  wire \x_reg[24]_i_2_n_0 ;
  wire \x_reg[24]_i_3_n_0 ;
  wire \x_reg[24]_i_4_n_0 ;
  wire \x_reg[25]_i_2_n_0 ;
  wire \x_reg[25]_i_3_n_0 ;
  wire \x_reg[25]_i_4_n_0 ;
  wire \x_reg[25]_i_7_n_0 ;
  wire \x_reg[25]_i_8_n_0 ;
  wire \x_reg[25]_i_9_n_0 ;
  wire \x_reg[26]_i_2_n_0 ;
  wire \x_reg[26]_i_3_n_0 ;
  wire \x_reg[26]_i_4_n_0 ;
  wire \x_reg[27]_i_2_n_0 ;
  wire \x_reg[27]_i_3_n_0 ;
  wire \x_reg[27]_i_6_n_0 ;
  wire \x_reg[27]_i_7_n_0 ;
  wire \x_reg[27]_i_8_n_0 ;
  wire \x_reg[28]_i_2_n_0 ;
  wire \x_reg[28]_i_3_n_0 ;
  wire \x_reg[28]_i_6_n_0 ;
  wire \x_reg[28]_i_7_n_0 ;
  wire \x_reg[28]_i_8_n_0 ;
  wire \x_reg[29]_i_2_n_0 ;
  wire \x_reg[29]_i_3_n_0 ;
  wire \x_reg[29]_i_6_n_0 ;
  wire \x_reg[29]_i_7_n_0 ;
  wire \x_reg[2]_i_4_n_0 ;
  wire \x_reg[2]_i_5_n_0 ;
  wire \x_reg[2]_i_6_n_0 ;
  wire \x_reg[30]_i_2_n_0 ;
  wire \x_reg[30]_i_3_n_0 ;
  wire \x_reg[30]_i_4_n_0 ;
  wire \x_reg[30]_i_7_n_0 ;
  wire \x_reg[30]_i_8_n_0 ;
  wire \x_reg[30]_i_9_n_0 ;
  wire \x_reg[31]_i_2_n_0 ;
  wire \x_reg[31]_i_3_n_0 ;
  wire \x_reg[31]_i_4_n_0 ;
  wire \x_reg[31]_i_7_n_0 ;
  wire \x_reg[31]_i_8_n_0 ;
  wire \x_reg[32]_i_2_n_0 ;
  wire \x_reg[32]_i_3_n_0 ;
  wire \x_reg[32]_i_6_n_0 ;
  wire \x_reg[32]_i_7_n_0 ;
  wire \x_reg[32]_i_8_n_0 ;
  wire \x_reg[32]_i_9_n_0 ;
  wire \x_reg[33]_i_10_n_0 ;
  wire \x_reg[33]_i_2_n_0 ;
  wire \x_reg[33]_i_3_n_0 ;
  wire \x_reg[33]_i_4_n_0 ;
  wire \x_reg[33]_i_7_n_0 ;
  wire \x_reg[33]_i_8_n_0 ;
  wire \x_reg[33]_i_9_n_0 ;
  wire \x_reg[34]_i_10_n_0 ;
  wire \x_reg[34]_i_11_n_0 ;
  wire \x_reg[34]_i_12_n_0 ;
  wire \x_reg[34]_i_13_n_0 ;
  wire \x_reg[34]_i_2_n_0 ;
  wire \x_reg[34]_i_3_n_0 ;
  wire \x_reg[34]_i_4_n_0 ;
  wire \x_reg[34]_i_7_n_0 ;
  wire \x_reg[34]_i_8_n_0 ;
  wire \x_reg[34]_i_9_n_0 ;
  wire \x_reg[35]_i_10_n_0 ;
  wire \x_reg[35]_i_2_n_0 ;
  wire \x_reg[35]_i_3_n_0 ;
  wire \x_reg[35]_i_4_n_0 ;
  wire \x_reg[35]_i_7_n_0 ;
  wire \x_reg[35]_i_8_n_0 ;
  wire \x_reg[35]_i_9_n_0 ;
  wire \x_reg[36]_i_2_n_0 ;
  wire \x_reg[36]_i_3_n_0 ;
  wire \x_reg[36]_i_4_n_0 ;
  wire \x_reg[36]_i_7_n_0 ;
  wire \x_reg[37]_i_10_n_0 ;
  wire \x_reg[37]_i_11_n_0 ;
  wire \x_reg[37]_i_12_n_0 ;
  wire \x_reg[37]_i_13_n_0 ;
  wire \x_reg[37]_i_14_n_0 ;
  wire \x_reg[37]_i_15_n_0 ;
  wire \x_reg[37]_i_16_n_0 ;
  wire \x_reg[37]_i_17_n_0 ;
  wire \x_reg[37]_i_18_n_0 ;
  wire \x_reg[37]_i_2_n_0 ;
  wire \x_reg[37]_i_3_n_0 ;
  wire \x_reg[37]_i_4_n_0 ;
  wire \x_reg[37]_i_7_n_0 ;
  wire \x_reg[37]_i_8_n_0 ;
  wire \x_reg[37]_i_9_n_0 ;
  wire \x_reg[38]_i_2_n_0 ;
  wire \x_reg[38]_i_3_n_0 ;
  wire \x_reg[38]_i_4_n_0 ;
  wire \x_reg[38]_i_7_n_0 ;
  wire \x_reg[38]_i_8_n_0 ;
  wire \x_reg[39]_i_10_n_0 ;
  wire \x_reg[39]_i_11_n_0 ;
  wire \x_reg[39]_i_2_n_0 ;
  wire \x_reg[39]_i_3_n_0 ;
  wire \x_reg[39]_i_4_n_0 ;
  wire \x_reg[39]_i_7_n_0 ;
  wire \x_reg[39]_i_8_n_0 ;
  wire \x_reg[39]_i_9_n_0 ;
  wire \x_reg[3]_i_4_n_0 ;
  wire \x_reg[3]_i_5_n_0 ;
  wire \x_reg[3]_i_6_n_0 ;
  wire \x_reg[3]_i_7_n_0 ;
  wire \x_reg[3]_i_8_n_0 ;
  wire \x_reg[40]_i_2_n_0 ;
  wire \x_reg[40]_i_3_n_0 ;
  wire \x_reg[40]_i_4_n_0 ;
  wire \x_reg[40]_i_7_n_0 ;
  wire \x_reg[40]_i_8_n_0 ;
  wire \x_reg[41]_i_2_n_0 ;
  wire \x_reg[41]_i_3_n_0 ;
  wire \x_reg[41]_i_4_n_0 ;
  wire \x_reg[41]_i_7_n_0 ;
  wire \x_reg[41]_i_8_n_0 ;
  wire \x_reg[41]_i_9_n_0 ;
  wire \x_reg[42]_i_2_n_0 ;
  wire \x_reg[42]_i_3_n_0 ;
  wire \x_reg[42]_i_4_n_0 ;
  wire \x_reg[42]_i_7_n_0 ;
  wire \x_reg[42]_i_8_n_0 ;
  wire \x_reg[43]_i_2_n_0 ;
  wire \x_reg[43]_i_3_n_0 ;
  wire \x_reg[43]_i_4_n_0 ;
  wire \x_reg[43]_i_7_n_0 ;
  wire \x_reg[43]_i_8_n_0 ;
  wire \x_reg[43]_i_9_n_0 ;
  wire \x_reg[44]_i_2_n_0 ;
  wire \x_reg[44]_i_3_n_0 ;
  wire \x_reg[44]_i_4_n_0 ;
  wire \x_reg[44]_i_7_n_0 ;
  wire \x_reg[44]_i_8_n_0 ;
  wire \x_reg[44]_i_9_n_0 ;
  wire \x_reg[45]_i_2_n_0 ;
  wire \x_reg[45]_i_3_n_0 ;
  wire \x_reg[45]_i_4_n_0 ;
  wire \x_reg[45]_i_7_n_0 ;
  wire \x_reg[45]_i_8_n_0 ;
  wire \x_reg[46]_i_10_n_0 ;
  wire \x_reg[46]_i_11_n_0 ;
  wire \x_reg[46]_i_2_n_0 ;
  wire \x_reg[46]_i_3_n_0 ;
  wire \x_reg[46]_i_4_n_0 ;
  wire \x_reg[46]_i_7_n_0 ;
  wire \x_reg[46]_i_8_n_0 ;
  wire \x_reg[46]_i_9_n_0 ;
  wire \x_reg[47]_i_10_n_0 ;
  wire \x_reg[47]_i_2_n_0 ;
  wire \x_reg[47]_i_3_n_0 ;
  wire \x_reg[47]_i_4_n_0 ;
  wire \x_reg[47]_i_7_n_0 ;
  wire \x_reg[47]_i_8_n_0 ;
  wire \x_reg[47]_i_9_n_0 ;
  wire \x_reg[48]_i_10_n_0 ;
  wire \x_reg[48]_i_11_n_0 ;
  wire \x_reg[48]_i_2_n_0 ;
  wire \x_reg[48]_i_3_n_0 ;
  wire \x_reg[48]_i_4_n_0 ;
  wire \x_reg[48]_i_7_n_0 ;
  wire \x_reg[48]_i_8_n_0 ;
  wire \x_reg[48]_i_9_n_0 ;
  wire \x_reg[49]_i_2_n_0 ;
  wire \x_reg[49]_i_3_n_0 ;
  wire \x_reg[49]_i_4_n_0 ;
  wire \x_reg[49]_i_7_n_0 ;
  wire \x_reg[49]_i_8_n_0 ;
  wire \x_reg[49]_i_9_n_0 ;
  wire \x_reg[4]_i_10_n_0 ;
  wire \x_reg[4]_i_11_n_0 ;
  wire \x_reg[4]_i_12_n_0 ;
  wire \x_reg[4]_i_13_n_0 ;
  wire \x_reg[4]_i_14_n_0 ;
  wire \x_reg[4]_i_15_n_0 ;
  wire \x_reg[4]_i_16_n_0 ;
  wire \x_reg[4]_i_17_n_0 ;
  wire \x_reg[4]_i_18_n_0 ;
  wire \x_reg[4]_i_19_n_0 ;
  wire \x_reg[4]_i_20_n_0 ;
  wire \x_reg[4]_i_21_n_0 ;
  wire \x_reg[4]_i_22_n_0 ;
  wire \x_reg[4]_i_23_n_0 ;
  wire \x_reg[4]_i_24_n_0 ;
  wire \x_reg[4]_i_25_n_0 ;
  wire \x_reg[4]_i_26_n_0 ;
  wire \x_reg[4]_i_27_n_0 ;
  wire \x_reg[4]_i_28_n_0 ;
  wire \x_reg[4]_i_29_n_0 ;
  wire \x_reg[4]_i_30_n_0 ;
  wire \x_reg[4]_i_31_n_0 ;
  wire \x_reg[4]_i_32_n_0 ;
  wire \x_reg[4]_i_33_n_0 ;
  wire \x_reg[4]_i_34_n_0 ;
  wire \x_reg[4]_i_35_n_0 ;
  wire \x_reg[4]_i_36_n_0 ;
  wire \x_reg[4]_i_37_n_0 ;
  wire \x_reg[4]_i_38_n_0 ;
  wire \x_reg[4]_i_39_n_0 ;
  wire \x_reg[4]_i_40_n_0 ;
  wire \x_reg[4]_i_41_n_0 ;
  wire \x_reg[4]_i_42_n_0 ;
  wire \x_reg[4]_i_9_n_0 ;
  wire \x_reg[50]_i_10_n_0 ;
  wire \x_reg[50]_i_2_n_0 ;
  wire \x_reg[50]_i_3_n_0 ;
  wire \x_reg[50]_i_4_n_0 ;
  wire \x_reg[50]_i_7_n_0 ;
  wire \x_reg[50]_i_8_n_0 ;
  wire \x_reg[50]_i_9_n_0 ;
  wire \x_reg[51]_i_10_n_0 ;
  wire \x_reg[51]_i_11_n_0 ;
  wire \x_reg[51]_i_2_n_0 ;
  wire \x_reg[51]_i_3_n_0 ;
  wire \x_reg[51]_i_4_n_0 ;
  wire \x_reg[51]_i_7_n_0 ;
  wire \x_reg[51]_i_8_n_0 ;
  wire \x_reg[51]_i_9_n_0 ;
  wire \x_reg[52]_i_10_n_0 ;
  wire \x_reg[52]_i_2_n_0 ;
  wire \x_reg[52]_i_3_n_0 ;
  wire \x_reg[52]_i_4_n_0 ;
  wire \x_reg[52]_i_7_n_0 ;
  wire \x_reg[52]_i_8_n_0 ;
  wire \x_reg[52]_i_9_n_0 ;
  wire \x_reg[53]_i_2_n_0 ;
  wire \x_reg[53]_i_3_n_0 ;
  wire \x_reg[53]_i_4_n_0 ;
  wire \x_reg[53]_i_7_n_0 ;
  wire \x_reg[54]_i_2_n_0 ;
  wire \x_reg[54]_i_3_n_0 ;
  wire \x_reg[54]_i_4_n_0 ;
  wire \x_reg[54]_i_7_n_0 ;
  wire \x_reg[55]_i_10_n_0 ;
  wire \x_reg[55]_i_11_n_0 ;
  wire \x_reg[55]_i_12_n_0 ;
  wire \x_reg[55]_i_13_n_0 ;
  wire \x_reg[55]_i_2_n_0 ;
  wire \x_reg[55]_i_3_n_0 ;
  wire \x_reg[55]_i_4_n_0 ;
  wire \x_reg[55]_i_7_n_0 ;
  wire \x_reg[55]_i_8_n_0 ;
  wire \x_reg[55]_i_9_n_0 ;
  wire \x_reg[56]_i_10_n_0 ;
  wire \x_reg[56]_i_11_n_0 ;
  wire \x_reg[56]_i_2_n_0 ;
  wire \x_reg[56]_i_3_n_0 ;
  wire \x_reg[56]_i_4_n_0 ;
  wire \x_reg[56]_i_7_n_0 ;
  wire \x_reg[56]_i_8_n_0 ;
  wire \x_reg[56]_i_9_n_0 ;
  wire \x_reg[57]_i_10_n_0 ;
  wire \x_reg[57]_i_11_n_0 ;
  wire \x_reg[57]_i_12_n_0 ;
  wire \x_reg[57]_i_2_n_0 ;
  wire \x_reg[57]_i_3_n_0 ;
  wire \x_reg[57]_i_4_n_0 ;
  wire \x_reg[57]_i_7_n_0 ;
  wire \x_reg[57]_i_8_n_0 ;
  wire \x_reg[57]_i_9_n_0 ;
  wire \x_reg[58]_i_2_n_0 ;
  wire \x_reg[58]_i_3_n_0 ;
  wire \x_reg[58]_i_4_n_0 ;
  wire \x_reg[58]_i_7_n_0 ;
  wire \x_reg[58]_i_8_n_0 ;
  wire \x_reg[59]_i_2_n_0 ;
  wire \x_reg[59]_i_3_n_0 ;
  wire \x_reg[59]_i_6_n_0 ;
  wire \x_reg[59]_i_7_n_0 ;
  wire \x_reg[5]_i_2_n_0 ;
  wire \x_reg[5]_i_3_n_0 ;
  wire \x_reg[5]_i_4_n_0 ;
  wire \x_reg[60]_i_2_n_0 ;
  wire \x_reg[60]_i_3_n_0 ;
  wire \x_reg[60]_i_6_n_0 ;
  wire \x_reg[60]_i_7_n_0 ;
  wire \x_reg[60]_i_8_n_0 ;
  wire \x_reg[61]_i_2_n_0 ;
  wire \x_reg[61]_i_3_n_0 ;
  wire \x_reg[61]_i_4_n_0 ;
  wire \x_reg[61]_i_7_n_0 ;
  wire \x_reg[62]_i_2_n_0 ;
  wire \x_reg[62]_i_3_n_0 ;
  wire \x_reg[62]_i_6_n_0 ;
  wire \x_reg[62]_i_7_n_0 ;
  wire \x_reg[62]_i_8_n_0 ;
  wire \x_reg[62]_i_9_n_0 ;
  wire \x_reg[63]_i_11_n_0 ;
  wire \x_reg[63]_i_12_n_0 ;
  wire \x_reg[63]_i_13_n_0 ;
  wire \x_reg[63]_i_14_n_0 ;
  wire \x_reg[63]_i_15_n_0 ;
  wire \x_reg[63]_i_16_n_0 ;
  wire \x_reg[63]_i_17_n_0 ;
  wire \x_reg[63]_i_18_n_0 ;
  wire \x_reg[63]_i_19_n_0 ;
  wire \x_reg[63]_i_1_n_0 ;
  wire \x_reg[63]_i_20_n_0 ;
  wire \x_reg[63]_i_21_n_0 ;
  wire \x_reg[63]_i_22_n_0 ;
  wire \x_reg[63]_i_23_n_0 ;
  wire \x_reg[63]_i_24_n_0 ;
  wire \x_reg[63]_i_25_n_0 ;
  wire \x_reg[63]_i_26_n_0 ;
  wire \x_reg[63]_i_28_n_0 ;
  wire \x_reg[63]_i_29_n_0 ;
  wire \x_reg[63]_i_30_n_0 ;
  wire \x_reg[63]_i_31_n_0 ;
  wire \x_reg[63]_i_32_n_0 ;
  wire \x_reg[63]_i_33_n_0 ;
  wire \x_reg[63]_i_34_n_0 ;
  wire \x_reg[63]_i_35_n_0 ;
  wire \x_reg[63]_i_36_n_0 ;
  wire \x_reg[63]_i_37_n_0 ;
  wire \x_reg[63]_i_38_n_0 ;
  wire \x_reg[63]_i_39_n_0 ;
  wire \x_reg[63]_i_3_n_0 ;
  wire \x_reg[63]_i_40_n_0 ;
  wire \x_reg[63]_i_41_n_0 ;
  wire \x_reg[63]_i_42_n_0 ;
  wire \x_reg[63]_i_43_n_0 ;
  wire \x_reg[63]_i_44_n_0 ;
  wire \x_reg[63]_i_45_n_0 ;
  wire \x_reg[63]_i_4_n_0 ;
  wire \x_reg[6]_i_2_n_0 ;
  wire \x_reg[6]_i_3_n_0 ;
  wire \x_reg[6]_i_4_n_0 ;
  wire \x_reg[7]_i_2_n_0 ;
  wire \x_reg[7]_i_3_n_0 ;
  wire \x_reg[8]_i_2_n_0 ;
  wire \x_reg[8]_i_3_n_0 ;
  wire \x_reg[8]_i_4_n_0 ;
  wire \x_reg[8]_i_5_n_0 ;
  wire \x_reg[9]_i_2_n_0 ;
  wire \x_reg[9]_i_3_n_0 ;

initial begin
 $sdf_annotate("/home/arthur/xormapverilog/results/vivado/k64_nlctr/post_timesim.sdf",,,,"tool_control");
end
  LUT4 #(
    .INIT(16'h6996)) 
    \counter_reg[0]_i_1 
       (.I0(p_3_in),
        .I1(p_1_in),
        .I2(p_0_in),
        .I3(p_2_in),
        .O(counter_next));
  LUT2 #(
    .INIT(4'hE)) 
    \counter_reg[63]_i_1 
       (.I0(load),
        .I1(rst),
        .O(\counter_reg[63]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \counter_reg_reg[0] 
       (.C(clk),
        .CE(en),
        .D(counter_next),
        .Q(\counter_reg_reg_n_0_[0] ),
        .S(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[10] 
       (.C(clk),
        .CE(en),
        .D(p_1_in89_in),
        .Q(p_1_in102_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[11] 
       (.C(clk),
        .CE(en),
        .D(p_1_in102_in),
        .Q(p_1_in116_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[12] 
       (.C(clk),
        .CE(en),
        .D(p_1_in116_in),
        .Q(p_1_in129_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[13] 
       (.C(clk),
        .CE(en),
        .D(p_1_in129_in),
        .Q(p_1_in143_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[14] 
       (.C(clk),
        .CE(en),
        .D(p_1_in143_in),
        .Q(p_1_in157_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[15] 
       (.C(clk),
        .CE(en),
        .D(p_1_in157_in),
        .Q(p_1_in172_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[16] 
       (.C(clk),
        .CE(en),
        .D(p_1_in172_in),
        .Q(p_1_in189_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[17] 
       (.C(clk),
        .CE(en),
        .D(p_1_in189_in),
        .Q(p_1_in203_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[18] 
       (.C(clk),
        .CE(en),
        .D(p_1_in203_in),
        .Q(p_1_in218_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[19] 
       (.C(clk),
        .CE(en),
        .D(p_1_in218_in),
        .Q(p_1_in232_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[1] 
       (.C(clk),
        .CE(en),
        .D(\counter_reg_reg_n_0_[0] ),
        .Q(p_0_in2_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[20] 
       (.C(clk),
        .CE(en),
        .D(p_1_in232_in),
        .Q(p_1_in246_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[21] 
       (.C(clk),
        .CE(en),
        .D(p_1_in246_in),
        .Q(p_1_in261_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[22] 
       (.C(clk),
        .CE(en),
        .D(p_1_in261_in),
        .Q(p_1_in275_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[23] 
       (.C(clk),
        .CE(en),
        .D(p_1_in275_in),
        .Q(p_1_in290_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[24] 
       (.C(clk),
        .CE(en),
        .D(p_1_in290_in),
        .Q(p_1_in304_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[25] 
       (.C(clk),
        .CE(en),
        .D(p_1_in304_in),
        .Q(p_1_in319_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[26] 
       (.C(clk),
        .CE(en),
        .D(p_1_in319_in),
        .Q(p_1_in336_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[27] 
       (.C(clk),
        .CE(en),
        .D(p_1_in336_in),
        .Q(p_1_in350_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[28] 
       (.C(clk),
        .CE(en),
        .D(p_1_in350_in),
        .Q(p_1_in365_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[29] 
       (.C(clk),
        .CE(en),
        .D(p_1_in365_in),
        .Q(p_1_in379_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[2] 
       (.C(clk),
        .CE(en),
        .D(p_0_in2_in),
        .Q(p_0_in6_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[30] 
       (.C(clk),
        .CE(en),
        .D(p_1_in379_in),
        .Q(p_1_in393_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[31] 
       (.C(clk),
        .CE(en),
        .D(p_1_in393_in),
        .Q(p_1_in408_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[32] 
       (.C(clk),
        .CE(en),
        .D(p_1_in408_in),
        .Q(p_1_in423_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[33] 
       (.C(clk),
        .CE(en),
        .D(p_1_in423_in),
        .Q(p_1_in438_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[34] 
       (.C(clk),
        .CE(en),
        .D(p_1_in438_in),
        .Q(p_1_in452_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[35] 
       (.C(clk),
        .CE(en),
        .D(p_1_in452_in),
        .Q(p_1_in467_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[36] 
       (.C(clk),
        .CE(en),
        .D(p_1_in467_in),
        .Q(p_1_in483_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[37] 
       (.C(clk),
        .CE(en),
        .D(p_1_in483_in),
        .Q(p_1_in496_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[38] 
       (.C(clk),
        .CE(en),
        .D(p_1_in496_in),
        .Q(p_1_in510_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[39] 
       (.C(clk),
        .CE(en),
        .D(p_1_in510_in),
        .Q(p_1_in523_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[3] 
       (.C(clk),
        .CE(en),
        .D(p_0_in6_in),
        .Q(p_0_in9_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[40] 
       (.C(clk),
        .CE(en),
        .D(p_1_in523_in),
        .Q(p_1_in536_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[41] 
       (.C(clk),
        .CE(en),
        .D(p_1_in536_in),
        .Q(p_1_in550_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[42] 
       (.C(clk),
        .CE(en),
        .D(p_1_in550_in),
        .Q(p_1_in564_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[43] 
       (.C(clk),
        .CE(en),
        .D(p_1_in564_in),
        .Q(p_1_in578_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[44] 
       (.C(clk),
        .CE(en),
        .D(p_1_in578_in),
        .Q(p_1_in591_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[45] 
       (.C(clk),
        .CE(en),
        .D(p_1_in591_in),
        .Q(p_1_in605_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[46] 
       (.C(clk),
        .CE(en),
        .D(p_1_in605_in),
        .Q(p_1_in621_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[47] 
       (.C(clk),
        .CE(en),
        .D(p_1_in621_in),
        .Q(p_1_in634_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[48] 
       (.C(clk),
        .CE(en),
        .D(p_1_in634_in),
        .Q(p_1_in648_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[49] 
       (.C(clk),
        .CE(en),
        .D(p_1_in648_in),
        .Q(p_1_in661_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[4] 
       (.C(clk),
        .CE(en),
        .D(p_0_in9_in),
        .Q(p_0_in12_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[50] 
       (.C(clk),
        .CE(en),
        .D(p_1_in661_in),
        .Q(p_1_in674_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[51] 
       (.C(clk),
        .CE(en),
        .D(p_1_in674_in),
        .Q(p_1_in690_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[52] 
       (.C(clk),
        .CE(en),
        .D(p_1_in690_in),
        .Q(p_1_in704_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[53] 
       (.C(clk),
        .CE(en),
        .D(p_1_in704_in),
        .Q(p_1_in718_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[54] 
       (.C(clk),
        .CE(en),
        .D(p_1_in718_in),
        .Q(p_1_in731_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[55] 
       (.C(clk),
        .CE(en),
        .D(p_1_in731_in),
        .Q(p_1_in745_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[56] 
       (.C(clk),
        .CE(en),
        .D(p_1_in745_in),
        .Q(p_1_in761_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[57] 
       (.C(clk),
        .CE(en),
        .D(p_1_in761_in),
        .Q(p_1_in774_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[58] 
       (.C(clk),
        .CE(en),
        .D(p_1_in774_in),
        .Q(p_1_in788_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[59] 
       (.C(clk),
        .CE(en),
        .D(p_1_in788_in),
        .Q(p_3_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[5] 
       (.C(clk),
        .CE(en),
        .D(p_0_in12_in),
        .Q(p_1_in35_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[60] 
       (.C(clk),
        .CE(en),
        .D(p_3_in),
        .Q(p_2_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[61] 
       (.C(clk),
        .CE(en),
        .D(p_2_in),
        .Q(p_1_in828_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[62] 
       (.C(clk),
        .CE(en),
        .D(p_1_in828_in),
        .Q(p_0_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[63] 
       (.C(clk),
        .CE(en),
        .D(p_0_in),
        .Q(p_1_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[6] 
       (.C(clk),
        .CE(en),
        .D(p_1_in35_in),
        .Q(p_1_in49_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[7] 
       (.C(clk),
        .CE(en),
        .D(p_1_in49_in),
        .Q(p_1_in62_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[8] 
       (.C(clk),
        .CE(en),
        .D(p_1_in62_in),
        .Q(p_1_in75_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[9] 
       (.C(clk),
        .CE(en),
        .D(p_1_in75_in),
        .Q(p_1_in89_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[0]_i_1 
       (.I0(a[0]),
        .I1(x_nl2_0),
        .I2(\counter_reg_reg_n_0_[0] ),
        .I3(load),
        .O(p_1_in__0[0]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[0]_i_10 
       (.I0(s[31]),
        .I1(s[41]),
        .I2(s[32]),
        .I3(s[33]),
        .O(\x_reg[0]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[0]_i_11 
       (.I0(s[51]),
        .I1(s[45]),
        .I2(s[53]),
        .I3(s[52]),
        .O(\x_reg[0]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[0]_i_12 
       (.I0(s[58]),
        .I1(s[57]),
        .I2(s[61]),
        .I3(s[59]),
        .O(\x_reg[0]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[0]_i_2 
       (.I0(\x_reg[0]_i_3_n_0 ),
        .I1(\x_reg[0]_i_4_n_0 ),
        .I2(\x_reg[0]_i_5_n_0 ),
        .I3(\x_reg[0]_i_6_n_0 ),
        .I4(\x_reg[0]_i_7_n_0 ),
        .I5(\x_reg[0]_i_8_n_0 ),
        .O(x_nl2_0));
  LUT5 #(
    .INIT(32'h5A1125A2)) 
    \x_reg[0]_i_3 
       (.I0(x_ranked_4),
        .I1(x_ranked_1),
        .I2(x_ranked_5),
        .I3(x_ranked_2),
        .I4(x_ranked_3),
        .O(\x_reg[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[0]_i_4 
       (.I0(s[62]),
        .I1(s[63]),
        .I2(s[60]),
        .I3(s[46]),
        .I4(\x_reg[0]_i_9_n_0 ),
        .I5(\x_reg[0]_i_10_n_0 ),
        .O(\x_reg[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[0]_i_5 
       (.I0(s[42]),
        .I1(s[40]),
        .I2(s[50]),
        .I3(s[43]),
        .I4(s[49]),
        .I5(s[48]),
        .O(\x_reg[0]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[0]_i_6 
       (.I0(s[37]),
        .I1(s[36]),
        .I2(s[39]),
        .I3(s[38]),
        .O(\x_reg[0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hBDDD1DDD4222E222)) 
    \x_reg[0]_i_7 
       (.I0(x_ranked_5),
        .I1(x_ranked_4),
        .I2(x_ranked_1),
        .I3(x_ranked_3),
        .I4(x_ranked_2),
        .I5(\x_reg[0]_i_11_n_0 ),
        .O(\x_reg[0]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[0]_i_8 
       (.I0(s[44]),
        .I1(s[56]),
        .I2(s[55]),
        .I3(s[54]),
        .I4(\x_reg[0]_i_12_n_0 ),
        .O(\x_reg[0]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[0]_i_9 
       (.I0(s[34]),
        .I1(s[35]),
        .O(\x_reg[0]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[10]_i_1 
       (.I0(a[10]),
        .I1(\x_reg[10]_i_2_n_0 ),
        .I2(\x_reg[10]_i_3_n_0 ),
        .I3(\x_reg[10]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[10]));
  LUT5 #(
    .INIT(32'h62EABFC8)) 
    \x_reg[10]_i_2 
       (.I0(x_nl1_6),
        .I1(x_nl1_9),
        .I2(x_nl1_7),
        .I3(x_nl1_8),
        .I4(x_nl1_5),
        .O(\x_reg[10]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h222AAA2A)) 
    \x_reg[10]_i_3 
       (.I0(x_nl1_7),
        .I1(x_nl1_9),
        .I2(x_nl1_8),
        .I3(x_nl1_5),
        .I4(x_nl1_6),
        .O(\x_reg[10]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[10]_i_4 
       (.I0(p_1_in102_in),
        .I1(x_nl1_5),
        .I2(x_nl1_10167_out),
        .I3(x_nl1_6),
        .O(\x_reg[10]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hC30FA5A5D2B46996)) 
    \x_reg[10]_i_5 
       (.I0(x_ranked_8),
        .I1(x_ranked_7),
        .I2(x_ranked_5),
        .I3(x_ranked_9),
        .I4(x_ranked_6),
        .I5(x_ranked_10),
        .O(x_nl1_5));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[11]_i_1 
       (.I0(a[11]),
        .I1(\x_reg[11]_i_2_n_0 ),
        .I2(\x_reg[11]_i_3_n_0 ),
        .I3(load),
        .O(p_1_in__0[11]));
  LUT6 #(
    .INIT(64'h7A6F85902A3FD5C0)) 
    \x_reg[11]_i_2 
       (.I0(x_nl1_6),
        .I1(x_nl1_8),
        .I2(x_nl1_10167_out),
        .I3(x_nl1_9),
        .I4(p_1_in116_in),
        .I5(x_nl1_7),
        .O(\x_reg[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h69A999A9A6565656)) 
    \x_reg[11]_i_3 
       (.I0(x_nl1_11184_out),
        .I1(x_nl1_6),
        .I2(x_nl1_7),
        .I3(x_nl1_10167_out),
        .I4(x_nl1_9),
        .I5(x_nl1_8),
        .O(\x_reg[11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hB39E4C6180E57F1A)) 
    \x_reg[11]_i_4 
       (.I0(x_ranked_8),
        .I1(x_ranked_7),
        .I2(x_ranked_10),
        .I3(x_ranked_11),
        .I4(x_ranked_6),
        .I5(x_ranked_9),
        .O(x_nl1_6));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[12]_i_1 
       (.I0(a[12]),
        .I1(\x_reg[12]_i_2_n_0 ),
        .I2(\x_reg[12]_i_3_n_0 ),
        .I3(load),
        .O(p_1_in__0[12]));
  LUT6 #(
    .INIT(64'h6AA555A559966696)) 
    \x_reg[12]_i_2 
       (.I0(p_1_in129_in),
        .I1(x_nl1_7),
        .I2(x_nl1_9),
        .I3(x_nl1_11184_out),
        .I4(x_nl1_8),
        .I5(x_nl1_10167_out),
        .O(\x_reg[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h699AA9AAA9AA59AA)) 
    \x_reg[12]_i_3 
       (.I0(x_nl1_12),
        .I1(x_nl1_7),
        .I2(x_nl1_11184_out),
        .I3(x_nl1_8),
        .I4(x_nl1_10167_out),
        .I5(x_nl1_9),
        .O(\x_reg[12]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hA959A669595999A6)) 
    \x_reg[12]_i_4 
       (.I0(x_ranked_7),
        .I1(x_ranked_10),
        .I2(x_ranked_8),
        .I3(x_ranked_9),
        .I4(x_ranked_12),
        .I5(x_ranked_11),
        .O(x_nl1_7));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[13]_i_1 
       (.I0(a[13]),
        .I1(\x_reg[13]_i_2_n_0 ),
        .I2(\x_reg[13]_i_3_n_0 ),
        .I3(load),
        .O(p_1_in__0[13]));
  LUT6 #(
    .INIT(64'h5695599A99AA99AA)) 
    \x_reg[13]_i_2 
       (.I0(x_nl1_13213_out),
        .I1(x_nl1_8),
        .I2(x_nl1_9),
        .I3(x_nl1_11184_out),
        .I4(x_nl1_10167_out),
        .I5(x_nl1_12),
        .O(\x_reg[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h37F8000FC807FFF0)) 
    \x_reg[13]_i_3 
       (.I0(x_nl1_11184_out),
        .I1(x_nl1_12),
        .I2(x_nl1_8),
        .I3(x_nl1_9),
        .I4(x_nl1_10167_out),
        .I5(p_1_in143_in),
        .O(\x_reg[13]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBAD213E1452DEC1E)) 
    \x_reg[13]_i_4 
       (.I0(x_ranked_12),
        .I1(x_ranked_13),
        .I2(x_ranked_11),
        .I3(x_ranked_9),
        .I4(x_ranked_10),
        .I5(x_ranked_8),
        .O(x_nl1_8));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[14]_i_1 
       (.I0(a[14]),
        .I1(\x_reg[14]_i_2_n_0 ),
        .I2(\x_reg[14]_i_3_n_0 ),
        .I3(load),
        .O(p_1_in__0[14]));
  LUT6 #(
    .INIT(64'h5A665A5596665AAA)) 
    \x_reg[14]_i_2 
       (.I0(x_nl1_14),
        .I1(x_nl1_11184_out),
        .I2(x_nl1_12),
        .I3(x_nl1_9),
        .I4(x_nl1_13213_out),
        .I5(x_nl1_10167_out),
        .O(\x_reg[14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h565969A666995966)) 
    \x_reg[14]_i_3 
       (.I0(p_1_in157_in),
        .I1(x_nl1_12),
        .I2(x_nl1_13213_out),
        .I3(x_nl1_11184_out),
        .I4(x_nl1_9),
        .I5(x_nl1_10167_out),
        .O(\x_reg[14]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h995AA6A99A565956)) 
    \x_reg[14]_i_4 
       (.I0(x_ranked_9),
        .I1(x_ranked_11),
        .I2(x_ranked_14),
        .I3(x_ranked_13),
        .I4(x_ranked_10),
        .I5(x_ranked_12),
        .O(x_nl1_9));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[15]_i_1 
       (.I0(a[15]),
        .I1(\x_reg[15]_i_2_n_0 ),
        .I2(\x_reg[15]_i_3_n_0 ),
        .I3(load),
        .O(p_1_in__0[15]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[15]_i_10 
       (.I0(s[25]),
        .I1(s[63]),
        .O(\x_reg[15]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[15]_i_11 
       (.I0(s[27]),
        .I1(s[26]),
        .I2(s[55]),
        .I3(s[53]),
        .O(\x_reg[15]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[15]_i_12 
       (.I0(\x_reg[15]_i_13_n_0 ),
        .I1(s[29]),
        .I2(s[62]),
        .I3(s[46]),
        .I4(s[28]),
        .O(\x_reg[15]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[15]_i_13 
       (.I0(s[59]),
        .I1(s[58]),
        .I2(s[60]),
        .I3(s[61]),
        .O(\x_reg[15]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h09F69F600CF33FC0)) 
    \x_reg[15]_i_2 
       (.I0(x_nl1_12),
        .I1(x_nl1_10167_out),
        .I2(x_nl1_13213_out),
        .I3(x_nl1_15),
        .I4(x_nl1_11184_out),
        .I5(x_nl1_14),
        .O(\x_reg[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h556965696A965A96)) 
    \x_reg[15]_i_3 
       (.I0(p_1_in172_in),
        .I1(x_nl1_12),
        .I2(x_nl1_10167_out),
        .I3(x_nl1_14),
        .I4(x_nl1_11184_out),
        .I5(x_nl1_13213_out),
        .O(\x_reg[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8F80B6D9707F4926)) 
    \x_reg[15]_i_4 
       (.I0(x_ranked_12),
        .I1(x_ranked_14),
        .I2(x_ranked_11),
        .I3(x_ranked_13),
        .I4(x_ranked_15),
        .I5(x_ranked_10),
        .O(x_nl1_10167_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[15]_i_5 
       (.I0(s[50]),
        .I1(s[45]),
        .I2(\x_reg[15]_i_6_n_0 ),
        .I3(s[43]),
        .I4(\x_reg[15]_i_7_n_0 ),
        .I5(\x_reg[15]_i_8_n_0 ),
        .O(x_ranked_10));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[15]_i_6 
       (.I0(s[51]),
        .I1(s[52]),
        .O(\x_reg[15]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[15]_i_7 
       (.I0(\x_reg[18]_i_7_n_0 ),
        .I1(\x_reg[15]_i_9_n_0 ),
        .I2(\x_reg[0]_i_10_n_0 ),
        .I3(\x_reg[15]_i_10_n_0 ),
        .I4(\x_reg[34]_i_10_n_0 ),
        .I5(\x_reg[16]_i_7_n_0 ),
        .O(\x_reg[15]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[15]_i_8 
       (.I0(s[44]),
        .I1(s[54]),
        .I2(s[57]),
        .I3(s[56]),
        .I4(\x_reg[15]_i_11_n_0 ),
        .I5(\x_reg[15]_i_12_n_0 ),
        .O(\x_reg[15]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[15]_i_9 
       (.I0(s[30]),
        .I1(s[47]),
        .O(\x_reg[15]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[16]_i_1 
       (.I0(a[16]),
        .I1(\x_reg[16]_i_2_n_0 ),
        .I2(\x_reg[16]_i_3_n_0 ),
        .I3(load),
        .O(p_1_in__0[16]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[16]_i_10 
       (.I0(s[57]),
        .I1(s[58]),
        .O(\x_reg[16]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[16]_i_11 
       (.I0(s[35]),
        .I1(s[34]),
        .I2(s[37]),
        .I3(s[36]),
        .O(\x_reg[16]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h3FC0956A0CF33FC0)) 
    \x_reg[16]_i_2 
       (.I0(x_nl1_13213_out),
        .I1(x_nl1_11184_out),
        .I2(x_nl1_14),
        .I3(x_nl1_16256_out),
        .I4(x_nl1_12),
        .I5(x_nl1_15),
        .O(\x_reg[16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6669596956969696)) 
    \x_reg[16]_i_3 
       (.I0(p_1_in189_in),
        .I1(x_nl1_11184_out),
        .I2(x_nl1_13213_out),
        .I3(x_nl1_15),
        .I4(x_nl1_12),
        .I5(x_nl1_14),
        .O(\x_reg[16]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCEA6315907A9F856)) 
    \x_reg[16]_i_4 
       (.I0(x_ranked_14),
        .I1(x_ranked_15),
        .I2(x_ranked_16),
        .I3(x_ranked_12),
        .I4(x_ranked_11),
        .I5(x_ranked_13),
        .O(x_nl1_11184_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[16]_i_5 
       (.I0(\x_reg[16]_i_6_n_0 ),
        .I1(s[63]),
        .I2(\x_reg[16]_i_7_n_0 ),
        .I3(\x_reg[16]_i_8_n_0 ),
        .I4(\x_reg[16]_i_9_n_0 ),
        .O(x_ranked_11));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[16]_i_6 
       (.I0(s[23]),
        .I1(s[53]),
        .I2(s[47]),
        .I3(\x_reg[16]_i_10_n_0 ),
        .I4(s[44]),
        .I5(s[56]),
        .O(\x_reg[16]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[16]_i_7 
       (.I0(\x_reg[16]_i_11_n_0 ),
        .I1(s[48]),
        .I2(s[40]),
        .I3(s[38]),
        .I4(s[39]),
        .O(\x_reg[16]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[16]_i_8 
       (.I0(\x_reg[63]_i_28_n_0 ),
        .I1(s[42]),
        .I2(s[43]),
        .I3(\x_reg[37]_i_16_n_0 ),
        .I4(s[20]),
        .O(\x_reg[16]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[16]_i_9 
       (.I0(\x_reg[18]_i_7_n_0 ),
        .I1(\x_reg[4]_i_20_n_0 ),
        .I2(s[33]),
        .I3(s[32]),
        .I4(s[41]),
        .I5(s[31]),
        .O(\x_reg[16]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[17]_i_1 
       (.I0(a[17]),
        .I1(\x_reg[17]_i_2_n_0 ),
        .I2(\x_reg[17]_i_3_n_0 ),
        .I3(load),
        .O(p_1_in__0[17]));
  LUT6 #(
    .INIT(64'h55A5966966965A5A)) 
    \x_reg[17]_i_2 
       (.I0(x_nl1_17270_out),
        .I1(x_nl1_12),
        .I2(x_nl1_14),
        .I3(x_nl1_16256_out),
        .I4(x_nl1_15),
        .I5(x_nl1_13213_out),
        .O(\x_reg[17]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h5599A9996A669666)) 
    \x_reg[17]_i_3 
       (.I0(p_1_in203_in),
        .I1(x_nl1_12),
        .I2(x_nl1_14),
        .I3(x_nl1_16256_out),
        .I4(x_nl1_13213_out),
        .I5(x_nl1_15),
        .O(\x_reg[17]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h9AA695995A6955A6)) 
    \x_reg[17]_i_4 
       (.I0(x_ranked_12),
        .I1(x_ranked_16),
        .I2(x_ranked_13),
        .I3(x_ranked_17),
        .I4(x_ranked_15),
        .I5(x_ranked_14),
        .O(x_nl1_12));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[17]_i_5 
       (.I0(s[31]),
        .I1(s[40]),
        .I2(s[63]),
        .I3(s[32]),
        .I4(\x_reg[51]_i_7_n_0 ),
        .I5(\x_reg[17]_i_6_n_0 ),
        .O(x_ranked_12));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[17]_i_6 
       (.I0(\x_reg[63]_i_19_n_0 ),
        .I1(\x_reg[17]_i_7_n_0 ),
        .I2(s[19]),
        .I3(\x_reg[18]_i_7_n_0 ),
        .I4(\x_reg[37]_i_16_n_0 ),
        .I5(\x_reg[4]_i_20_n_0 ),
        .O(\x_reg[17]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[17]_i_7 
       (.I0(\x_reg[39]_i_10_n_0 ),
        .I1(s[47]),
        .I2(s[53]),
        .I3(s[23]),
        .I4(s[43]),
        .I5(s[42]),
        .O(\x_reg[17]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[18]_i_1 
       (.I0(a[18]),
        .I1(\x_reg[18]_i_2_n_0 ),
        .I2(\x_reg[18]_i_3_n_0 ),
        .I3(load),
        .O(p_1_in__0[18]));
  LUT6 #(
    .INIT(64'h4B870FC3B4B4F03C)) 
    \x_reg[18]_i_2 
       (.I0(x_nl1_16256_out),
        .I1(x_nl1_14),
        .I2(p_1_in218_in),
        .I3(x_nl1_13213_out),
        .I4(x_nl1_17270_out),
        .I5(x_nl1_15),
        .O(\x_reg[18]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6969333C9996333C)) 
    \x_reg[18]_i_3 
       (.I0(x_nl1_14),
        .I1(x_nl1_18285_out),
        .I2(x_nl1_13213_out),
        .I3(x_nl1_16256_out),
        .I4(x_nl1_17270_out),
        .I5(x_nl1_15),
        .O(\x_reg[18]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h99559AA6A5A56996)) 
    \x_reg[18]_i_4 
       (.I0(x_ranked_13),
        .I1(x_ranked_15),
        .I2(x_ranked_16),
        .I3(x_ranked_17),
        .I4(x_ranked_18),
        .I5(x_ranked_14),
        .O(x_nl1_13213_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[18]_i_5 
       (.I0(\x_reg[18]_i_6_n_0 ),
        .I1(\x_reg[51]_i_7_n_0 ),
        .I2(\x_reg[33]_i_8_n_0 ),
        .I3(s[18]),
        .I4(\x_reg[18]_i_7_n_0 ),
        .I5(\x_reg[20]_i_8_n_0 ),
        .O(x_ranked_13));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[18]_i_6 
       (.I0(s[31]),
        .I1(s[19]),
        .I2(s[32]),
        .I3(\x_reg[22]_i_6_n_0 ),
        .I4(s[63]),
        .I5(\x_reg[48]_i_7_n_0 ),
        .O(\x_reg[18]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[18]_i_7 
       (.I0(s[49]),
        .I1(s[24]),
        .O(\x_reg[18]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[19]_i_1 
       (.I0(a[19]),
        .I1(\x_reg[19]_i_2_n_0 ),
        .I2(\x_reg[19]_i_3_n_0 ),
        .I3(\x_reg[19]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[19]));
  LUT4 #(
    .INIT(16'h434C)) 
    \x_reg[19]_i_2 
       (.I0(x_nl1_18285_out),
        .I1(x_nl1_16256_out),
        .I2(x_nl1_17270_out),
        .I3(x_nl1_14),
        .O(\x_reg[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6555A5559AAA5AAA)) 
    \x_reg[19]_i_3 
       (.I0(x_nl1_19),
        .I1(x_nl1_15),
        .I2(x_nl1_18285_out),
        .I3(x_nl1_16256_out),
        .I4(x_nl1_14),
        .I5(p_1_in232_in),
        .O(\x_reg[19]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h67B04F10)) 
    \x_reg[19]_i_4 
       (.I0(x_nl1_18285_out),
        .I1(x_nl1_14),
        .I2(x_nl1_15),
        .I3(x_nl1_17270_out),
        .I4(x_nl1_16256_out),
        .O(\x_reg[19]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hA555A69A99996996)) 
    \x_reg[19]_i_5 
       (.I0(x_ranked_14),
        .I1(x_ranked_17),
        .I2(x_ranked_16),
        .I3(x_ranked_18),
        .I4(x_ranked_19),
        .I5(x_ranked_15),
        .O(x_nl1_14));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[19]_i_6 
       (.I0(\x_reg[34]_i_10_n_0 ),
        .I1(s[63]),
        .I2(\x_reg[51]_i_7_n_0 ),
        .I3(\x_reg[34]_i_7_n_0 ),
        .I4(\x_reg[20]_i_7_n_0 ),
        .I5(\x_reg[34]_i_9_n_0 ),
        .O(x_ranked_14));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[1]_i_1 
       (.I0(a[1]),
        .I1(x_nl2_1),
        .I2(p_0_in2_in),
        .I3(load),
        .O(p_1_in__0[1]));
  LUT6 #(
    .INIT(64'hF94C1C5906B3E3A6)) 
    \x_reg[1]_i_2 
       (.I0(x_ranked_6),
        .I1(x_ranked_4),
        .I2(x_ranked_2),
        .I3(x_ranked_5),
        .I4(x_ranked_3),
        .I5(x_ranked_1),
        .O(x_nl2_1));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[1]_i_3 
       (.I0(\x_reg[1]_i_4_n_0 ),
        .I1(\x_reg[1]_i_5_n_0 ),
        .I2(s[38]),
        .I3(s[34]),
        .I4(\x_reg[1]_i_6_n_0 ),
        .I5(\x_reg[1]_i_7_n_0 ),
        .O(x_ranked_1));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[1]_i_4 
       (.I0(\x_reg[1]_i_8_n_0 ),
        .I1(\x_reg[4]_i_35_n_0 ),
        .I2(s[36]),
        .I3(s[41]),
        .I4(\x_reg[1]_i_9_n_0 ),
        .I5(\x_reg[4]_i_31_n_0 ),
        .O(\x_reg[1]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[1]_i_5 
       (.I0(\x_reg[0]_i_5_n_0 ),
        .I1(s[52]),
        .I2(s[54]),
        .I3(s[44]),
        .I4(s[51]),
        .O(\x_reg[1]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[1]_i_6 
       (.I0(s[37]),
        .I1(s[35]),
        .O(\x_reg[1]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[1]_i_7 
       (.I0(\x_reg[4]_i_11_n_0 ),
        .I1(s[63]),
        .I2(s[39]),
        .I3(s[33]),
        .O(\x_reg[1]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[1]_i_8 
       (.I0(s[59]),
        .I1(s[62]),
        .I2(s[32]),
        .I3(s[61]),
        .I4(s[60]),
        .O(\x_reg[1]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[1]_i_9 
       (.I0(s[31]),
        .I1(s[30]),
        .O(\x_reg[1]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[20]_i_1 
       (.I0(a[20]),
        .I1(\x_reg[20]_i_2_n_0 ),
        .I2(\x_reg[20]_i_3_n_0 ),
        .I3(load),
        .O(p_1_in__0[20]));
  LUT6 #(
    .INIT(64'h3669333CC969CC3C)) 
    \x_reg[20]_i_2 
       (.I0(x_nl1_15),
        .I1(x_nl1_20314_out),
        .I2(x_nl1_17270_out),
        .I3(x_nl1_19),
        .I4(x_nl1_18285_out),
        .I5(x_nl1_16256_out),
        .O(\x_reg[20]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h666933333C3C3C3C)) 
    \x_reg[20]_i_3 
       (.I0(x_nl1_18285_out),
        .I1(p_1_in246_in),
        .I2(x_nl1_15),
        .I3(x_nl1_17270_out),
        .I4(x_nl1_19),
        .I5(x_nl1_16256_out),
        .O(\x_reg[20]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hA555A69A99996996)) 
    \x_reg[20]_i_4 
       (.I0(x_ranked_15),
        .I1(x_ranked_18),
        .I2(x_ranked_17),
        .I3(x_ranked_19),
        .I4(x_ranked_20),
        .I5(x_ranked_16),
        .O(x_nl1_15));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[20]_i_5 
       (.I0(\x_reg[20]_i_6_n_0 ),
        .I1(\x_reg[51]_i_7_n_0 ),
        .I2(\x_reg[33]_i_8_n_0 ),
        .I3(\x_reg[20]_i_7_n_0 ),
        .I4(\x_reg[20]_i_8_n_0 ),
        .O(x_ranked_15));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[20]_i_6 
       (.I0(s[63]),
        .I1(s[21]),
        .I2(\x_reg[4]_i_11_n_0 ),
        .I3(s[16]),
        .I4(s[23]),
        .I5(s[22]),
        .O(\x_reg[20]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[20]_i_7 
       (.I0(s[19]),
        .I1(s[31]),
        .I2(s[17]),
        .I3(s[18]),
        .I4(s[32]),
        .I5(\x_reg[18]_i_7_n_0 ),
        .O(\x_reg[20]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[20]_i_8 
       (.I0(\x_reg[34]_i_12_n_0 ),
        .I1(s[51]),
        .I2(s[50]),
        .I3(s[26]),
        .I4(s[52]),
        .I5(s[40]),
        .O(\x_reg[20]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[21]_i_1 
       (.I0(a[21]),
        .I1(\x_reg[21]_i_2_n_0 ),
        .I2(\x_reg[21]_i_3_n_0 ),
        .I3(load),
        .O(p_1_in__0[21]));
  LUT6 #(
    .INIT(64'h5AA5966996966996)) 
    \x_reg[21]_i_2 
       (.I0(x_nl1_21331_out),
        .I1(x_nl1_17270_out),
        .I2(x_nl1_16256_out),
        .I3(x_nl1_18285_out),
        .I4(x_nl1_20314_out),
        .I5(x_nl1_19),
        .O(\x_reg[21]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h62BFF33F9D400CC0)) 
    \x_reg[21]_i_3 
       (.I0(x_nl1_18285_out),
        .I1(x_nl1_16256_out),
        .I2(x_nl1_19),
        .I3(x_nl1_17270_out),
        .I4(x_nl1_20314_out),
        .I5(p_1_in261_in),
        .O(\x_reg[21]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hA959A669595999A6)) 
    \x_reg[21]_i_4 
       (.I0(x_ranked_16),
        .I1(x_ranked_19),
        .I2(x_ranked_17),
        .I3(x_ranked_18),
        .I4(x_ranked_21),
        .I5(x_ranked_20),
        .O(x_nl1_16256_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[21]_i_5 
       (.I0(\x_reg[4]_i_24_n_0 ),
        .I1(\x_reg[27]_i_8_n_0 ),
        .I2(s[37]),
        .I3(\x_reg[63]_i_12_n_0 ),
        .I4(\x_reg[21]_i_6_n_0 ),
        .I5(\x_reg[35]_i_7_n_0 ),
        .O(x_ranked_16));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[21]_i_6 
       (.I0(s[35]),
        .I1(s[36]),
        .O(\x_reg[21]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[22]_i_1 
       (.I0(a[22]),
        .I1(\x_reg[22]_i_2_n_0 ),
        .I2(\x_reg[22]_i_3_n_0 ),
        .I3(load),
        .O(p_1_in__0[22]));
  LUT6 #(
    .INIT(64'h6AA696A6A6A696A6)) 
    \x_reg[22]_i_2 
       (.I0(p_1_in275_in),
        .I1(x_nl1_17270_out),
        .I2(x_nl1_18285_out),
        .I3(x_nl1_21331_out),
        .I4(x_nl1_19),
        .I5(x_nl1_20314_out),
        .O(\x_reg[22]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h4BB46969B44B3C3C)) 
    \x_reg[22]_i_3 
       (.I0(x_nl1_21331_out),
        .I1(x_nl1_18285_out),
        .I2(x_nl1_22),
        .I3(x_nl1_17270_out),
        .I4(x_nl1_20314_out),
        .I5(x_nl1_19),
        .O(\x_reg[22]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hABD231E1542DCE1E)) 
    \x_reg[22]_i_4 
       (.I0(x_ranked_19),
        .I1(x_ranked_22),
        .I2(x_ranked_20),
        .I3(x_ranked_18),
        .I4(x_ranked_21),
        .I5(x_ranked_17),
        .O(x_nl1_17270_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[22]_i_5 
       (.I0(\x_reg[30]_i_7_n_0 ),
        .I1(s[45]),
        .I2(\x_reg[48]_i_7_n_0 ),
        .I3(\x_reg[22]_i_6_n_0 ),
        .I4(\x_reg[22]_i_7_n_0 ),
        .I5(\x_reg[31]_i_7_n_0 ),
        .O(x_ranked_17));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[22]_i_6 
       (.I0(s[21]),
        .I1(s[58]),
        .I2(s[46]),
        .I3(s[56]),
        .I4(s[57]),
        .O(\x_reg[22]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[22]_i_7 
       (.I0(\x_reg[35]_i_9_n_0 ),
        .I1(s[32]),
        .I2(s[14]),
        .I3(s[31]),
        .I4(s[15]),
        .O(\x_reg[22]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[23]_i_1 
       (.I0(a[23]),
        .I1(\x_reg[23]_i_2_n_0 ),
        .I2(\x_reg[23]_i_3_n_0 ),
        .I3(\x_reg[23]_i_4_n_0 ),
        .I4(\x_reg[23]_i_5_n_0 ),
        .I5(load),
        .O(p_1_in__0[23]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[23]_i_10 
       (.I0(s[39]),
        .I1(s[35]),
        .I2(s[33]),
        .I3(s[34]),
        .O(\x_reg[23]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[23]_i_11 
       (.I0(s[48]),
        .I1(s[49]),
        .O(\x_reg[23]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[23]_i_12 
       (.I0(s[18]),
        .I1(s[40]),
        .I2(s[19]),
        .I3(s[41]),
        .I4(\x_reg[23]_i_13_n_0 ),
        .I5(\x_reg[23]_i_14_n_0 ),
        .O(\x_reg[23]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[23]_i_13 
       (.I0(s[16]),
        .I1(s[17]),
        .O(\x_reg[23]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[23]_i_14 
       (.I0(s[36]),
        .I1(s[37]),
        .O(\x_reg[23]_i_14_n_0 ));
  LUT5 #(
    .INIT(32'h0C44CC44)) 
    \x_reg[23]_i_2 
       (.I0(x_nl1_19),
        .I1(x_nl1_18285_out),
        .I2(x_nl1_20314_out),
        .I3(x_nl1_22),
        .I4(x_nl1_21331_out),
        .O(\x_reg[23]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \x_reg[23]_i_3 
       (.I0(x_nl1_18285_out),
        .I1(x_nl1_21331_out),
        .I2(x_nl1_23360_out),
        .O(\x_reg[23]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \x_reg[23]_i_4 
       (.I0(p_1_in290_in),
        .I1(x_nl1_18285_out),
        .I2(x_nl1_20314_out),
        .I3(x_nl1_22),
        .I4(x_nl1_19),
        .O(\x_reg[23]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h4926)) 
    \x_reg[23]_i_5 
       (.I0(x_nl1_21331_out),
        .I1(x_nl1_19),
        .I2(x_nl1_22),
        .I3(x_nl1_20314_out),
        .O(\x_reg[23]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hA9595959A69969A6)) 
    \x_reg[23]_i_6 
       (.I0(x_ranked_18),
        .I1(x_ranked_21),
        .I2(x_ranked_19),
        .I3(x_ranked_22),
        .I4(x_ranked_20),
        .I5(x_ranked_23),
        .O(x_nl1_18285_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[23]_i_7 
       (.I0(\x_reg[23]_i_8_n_0 ),
        .I1(\x_reg[23]_i_9_n_0 ),
        .I2(\x_reg[23]_i_10_n_0 ),
        .I3(\x_reg[48]_i_7_n_0 ),
        .I4(\x_reg[23]_i_11_n_0 ),
        .I5(\x_reg[37]_i_9_n_0 ),
        .O(x_ranked_18));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[23]_i_8 
       (.I0(s[62]),
        .I1(s[44]),
        .I2(s[63]),
        .I3(s[24]),
        .I4(s[32]),
        .I5(\x_reg[23]_i_12_n_0 ),
        .O(\x_reg[23]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[23]_i_9 
       (.I0(\x_reg[32]_i_7_n_0 ),
        .I1(\x_reg[51]_i_10_n_0 ),
        .I2(s[14]),
        .I3(s[13]),
        .I4(\x_reg[37]_i_16_n_0 ),
        .I5(\x_reg[63]_i_12_n_0 ),
        .O(\x_reg[23]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[24]_i_1 
       (.I0(a[24]),
        .I1(\x_reg[24]_i_2_n_0 ),
        .I2(\x_reg[24]_i_3_n_0 ),
        .I3(\x_reg[24]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[24]));
  LUT5 #(
    .INIT(32'h407FC000)) 
    \x_reg[24]_i_2 
       (.I0(x_nl1_22),
        .I1(x_nl1_21331_out),
        .I2(x_nl1_23360_out),
        .I3(x_nl1_20314_out),
        .I4(x_nl1_19),
        .O(\x_reg[24]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6666666696666666)) 
    \x_reg[24]_i_3 
       (.I0(p_1_in304_in),
        .I1(x_nl1_24),
        .I2(x_nl1_20314_out),
        .I3(x_nl1_23360_out),
        .I4(x_nl1_19),
        .I5(x_nl1_21331_out),
        .O(\x_reg[24]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h484B84B4)) 
    \x_reg[24]_i_4 
       (.I0(x_nl1_19),
        .I1(x_nl1_22),
        .I2(x_nl1_20314_out),
        .I3(x_nl1_23360_out),
        .I4(x_nl1_21331_out),
        .O(\x_reg[24]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hA9595959A69969A6)) 
    \x_reg[24]_i_5 
       (.I0(x_ranked_19),
        .I1(x_ranked_22),
        .I2(x_ranked_20),
        .I3(x_ranked_23),
        .I4(x_ranked_21),
        .I5(x_ranked_24),
        .O(x_nl1_19));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[24]_i_6 
       (.I0(s[45]),
        .I1(\x_reg[48]_i_7_n_0 ),
        .I2(\x_reg[28]_i_8_n_0 ),
        .I3(\x_reg[63]_i_36_n_0 ),
        .I4(\x_reg[28]_i_6_n_0 ),
        .I5(\x_reg[28]_i_7_n_0 ),
        .O(x_ranked_19));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[25]_i_1 
       (.I0(a[25]),
        .I1(\x_reg[25]_i_2_n_0 ),
        .I2(\x_reg[25]_i_3_n_0 ),
        .I3(\x_reg[25]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[25]));
  LUT5 #(
    .INIT(32'h407FC000)) 
    \x_reg[25]_i_2 
       (.I0(x_nl1_23360_out),
        .I1(x_nl1_22),
        .I2(x_nl1_24),
        .I3(x_nl1_21331_out),
        .I4(x_nl1_20314_out),
        .O(\x_reg[25]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6666666696666666)) 
    \x_reg[25]_i_3 
       (.I0(p_1_in319_in),
        .I1(x_nl1_25),
        .I2(x_nl1_21331_out),
        .I3(x_nl1_24),
        .I4(x_nl1_20314_out),
        .I5(x_nl1_22),
        .O(\x_reg[25]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h5A11A522)) 
    \x_reg[25]_i_4 
       (.I0(x_nl1_21331_out),
        .I1(x_nl1_24),
        .I2(x_nl1_20314_out),
        .I3(x_nl1_23360_out),
        .I4(x_nl1_22),
        .O(\x_reg[25]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCC9663C336C36696)) 
    \x_reg[25]_i_5 
       (.I0(x_ranked_25),
        .I1(x_ranked_20),
        .I2(x_ranked_23),
        .I3(x_ranked_21),
        .I4(x_ranked_24),
        .I5(x_ranked_22),
        .O(x_nl1_20314_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[25]_i_6 
       (.I0(\x_reg[25]_i_7_n_0 ),
        .I1(\x_reg[25]_i_8_n_0 ),
        .I2(\x_reg[34]_i_9_n_0 ),
        .I3(\x_reg[32]_i_7_n_0 ),
        .I4(\x_reg[25]_i_9_n_0 ),
        .I5(\x_reg[34]_i_8_n_0 ),
        .O(x_ranked_20));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[25]_i_7 
       (.I0(s[39]),
        .I1(s[63]),
        .I2(\x_reg[4]_i_11_n_0 ),
        .I3(s[47]),
        .I4(s[30]),
        .I5(\x_reg[34]_i_10_n_0 ),
        .O(\x_reg[25]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[25]_i_8 
       (.I0(s[36]),
        .I1(s[15]),
        .I2(s[31]),
        .I3(s[34]),
        .I4(s[35]),
        .I5(\x_reg[63]_i_30_n_0 ),
        .O(\x_reg[25]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[25]_i_9 
       (.I0(s[33]),
        .I1(s[32]),
        .O(\x_reg[25]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[26]_i_1 
       (.I0(a[26]),
        .I1(\x_reg[26]_i_2_n_0 ),
        .I2(\x_reg[26]_i_3_n_0 ),
        .I3(\x_reg[26]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[26]));
  LUT5 #(
    .INIT(32'h407FC000)) 
    \x_reg[26]_i_2 
       (.I0(x_nl1_24),
        .I1(x_nl1_23360_out),
        .I2(x_nl1_25),
        .I3(x_nl1_22),
        .I4(x_nl1_21331_out),
        .O(\x_reg[26]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6666666696666666)) 
    \x_reg[26]_i_3 
       (.I0(p_1_in336_in),
        .I1(x_nl1_26403_out),
        .I2(x_nl1_22),
        .I3(x_nl1_25),
        .I4(x_nl1_21331_out),
        .I5(x_nl1_23360_out),
        .O(\x_reg[26]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h5A11A522)) 
    \x_reg[26]_i_4 
       (.I0(x_nl1_22),
        .I1(x_nl1_25),
        .I2(x_nl1_21331_out),
        .I3(x_nl1_24),
        .I4(x_nl1_23360_out),
        .O(\x_reg[26]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hC3C6339C99699996)) 
    \x_reg[26]_i_5 
       (.I0(x_ranked_24),
        .I1(x_ranked_21),
        .I2(x_ranked_23),
        .I3(x_ranked_26),
        .I4(x_ranked_25),
        .I5(x_ranked_22),
        .O(x_nl1_21331_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[26]_i_6 
       (.I0(\x_reg[30]_i_8_n_0 ),
        .I1(\x_reg[60]_i_6_n_0 ),
        .I2(\x_reg[30]_i_9_n_0 ),
        .I3(\x_reg[63]_i_35_n_0 ),
        .I4(\x_reg[30]_i_7_n_0 ),
        .I5(\x_reg[31]_i_7_n_0 ),
        .O(x_ranked_21));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[27]_i_1 
       (.I0(a[27]),
        .I1(\x_reg[27]_i_2_n_0 ),
        .I2(\x_reg[27]_i_3_n_0 ),
        .I3(load),
        .O(p_1_in__0[27]));
  LUT6 #(
    .INIT(64'h69A555A59AAA6AAA)) 
    \x_reg[27]_i_2 
       (.I0(p_1_in350_in),
        .I1(x_nl1_24),
        .I2(x_nl1_23360_out),
        .I3(x_nl1_26403_out),
        .I4(x_nl1_25),
        .I5(x_nl1_22),
        .O(\x_reg[27]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h59A6A659F906F906)) 
    \x_reg[27]_i_3 
       (.I0(x_nl1_24),
        .I1(x_nl1_23360_out),
        .I2(x_nl1_26403_out),
        .I3(x_nl1_27418_out),
        .I4(x_nl1_22),
        .I5(x_nl1_25),
        .O(\x_reg[27]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hA9595959A69969A6)) 
    \x_reg[27]_i_4 
       (.I0(x_ranked_22),
        .I1(x_ranked_25),
        .I2(x_ranked_23),
        .I3(x_ranked_26),
        .I4(x_ranked_24),
        .I5(x_ranked_27),
        .O(x_nl1_22));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[27]_i_5 
       (.I0(\x_reg[28]_i_6_n_0 ),
        .I1(\x_reg[33]_i_9_n_0 ),
        .I2(\x_reg[48]_i_7_n_0 ),
        .I3(\x_reg[27]_i_6_n_0 ),
        .I4(\x_reg[27]_i_7_n_0 ),
        .I5(\x_reg[27]_i_8_n_0 ),
        .O(x_ranked_22));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[27]_i_6 
       (.I0(s[14]),
        .I1(s[13]),
        .I2(s[35]),
        .I3(s[15]),
        .I4(s[31]),
        .I5(\x_reg[63]_i_18_n_0 ),
        .O(\x_reg[27]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[27]_i_7 
       (.I0(\x_reg[4]_i_20_n_0 ),
        .I1(s[20]),
        .I2(\x_reg[20]_i_8_n_0 ),
        .O(\x_reg[27]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[27]_i_8 
       (.I0(s[33]),
        .I1(\x_reg[35]_i_10_n_0 ),
        .I2(s[34]),
        .I3(s[32]),
        .O(\x_reg[27]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[28]_i_1 
       (.I0(a[28]),
        .I1(\x_reg[28]_i_2_n_0 ),
        .I2(\x_reg[28]_i_3_n_0 ),
        .I3(load),
        .O(p_1_in__0[28]));
  LUT6 #(
    .INIT(64'h69A555A59AAA6AAA)) 
    \x_reg[28]_i_2 
       (.I0(p_1_in365_in),
        .I1(x_nl1_25),
        .I2(x_nl1_24),
        .I3(x_nl1_27418_out),
        .I4(x_nl1_26403_out),
        .I5(x_nl1_23360_out),
        .O(\x_reg[28]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h59A6F9F9A6590606)) 
    \x_reg[28]_i_3 
       (.I0(x_nl1_25),
        .I1(x_nl1_24),
        .I2(x_nl1_27418_out),
        .I3(x_nl1_23360_out),
        .I4(x_nl1_26403_out),
        .I5(x_nl1_28433_out),
        .O(\x_reg[28]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hA5A69969559A9996)) 
    \x_reg[28]_i_4 
       (.I0(x_ranked_23),
        .I1(x_ranked_26),
        .I2(x_ranked_25),
        .I3(x_ranked_28),
        .I4(x_ranked_24),
        .I5(x_ranked_27),
        .O(x_nl1_23360_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[28]_i_5 
       (.I0(\x_reg[28]_i_6_n_0 ),
        .I1(\x_reg[48]_i_7_n_0 ),
        .I2(s[45]),
        .I3(\x_reg[58]_i_7_n_0 ),
        .I4(\x_reg[28]_i_7_n_0 ),
        .I5(\x_reg[28]_i_8_n_0 ),
        .O(x_ranked_23));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[28]_i_6 
       (.I0(\x_reg[4]_i_11_n_0 ),
        .I1(s[21]),
        .I2(s[42]),
        .I3(s[43]),
        .I4(s[30]),
        .I5(s[47]),
        .O(\x_reg[28]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[28]_i_7 
       (.I0(\x_reg[4]_i_9_n_0 ),
        .I1(s[20]),
        .I2(\x_reg[20]_i_8_n_0 ),
        .O(\x_reg[28]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[28]_i_8 
       (.I0(s[33]),
        .I1(\x_reg[35]_i_10_n_0 ),
        .I2(\x_reg[35]_i_9_n_0 ),
        .I3(s[32]),
        .O(\x_reg[28]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[29]_i_1 
       (.I0(a[29]),
        .I1(\x_reg[29]_i_2_n_0 ),
        .I2(\x_reg[29]_i_3_n_0 ),
        .I3(load),
        .O(p_1_in__0[29]));
  LUT6 #(
    .INIT(64'h69A555A59AAA6AAA)) 
    \x_reg[29]_i_2 
       (.I0(p_1_in379_in),
        .I1(x_nl1_26403_out),
        .I2(x_nl1_25),
        .I3(x_nl1_28433_out),
        .I4(x_nl1_27418_out),
        .I5(x_nl1_24),
        .O(\x_reg[29]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6F906F909A65659A)) 
    \x_reg[29]_i_3 
       (.I0(x_nl1_26403_out),
        .I1(x_nl1_24),
        .I2(x_nl1_27418_out),
        .I3(x_nl1_29),
        .I4(x_nl1_25),
        .I5(x_nl1_28433_out),
        .O(\x_reg[29]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hA5A69969559A9996)) 
    \x_reg[29]_i_4 
       (.I0(x_ranked_24),
        .I1(x_ranked_27),
        .I2(x_ranked_26),
        .I3(x_ranked_29),
        .I4(x_ranked_25),
        .I5(x_ranked_28),
        .O(x_nl1_24));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[29]_i_5 
       (.I0(\x_reg[34]_i_7_n_0 ),
        .I1(\x_reg[29]_i_6_n_0 ),
        .I2(\x_reg[57]_i_7_n_0 ),
        .I3(\x_reg[34]_i_8_n_0 ),
        .I4(\x_reg[34]_i_9_n_0 ),
        .I5(\x_reg[29]_i_7_n_0 ),
        .O(x_ranked_24));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[29]_i_6 
       (.I0(s[63]),
        .I1(s[39]),
        .I2(s[37]),
        .I3(s[36]),
        .I4(s[21]),
        .I5(\x_reg[48]_i_7_n_0 ),
        .O(\x_reg[29]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[29]_i_7 
       (.I0(s[32]),
        .I1(s[33]),
        .I2(s[31]),
        .I3(s[15]),
        .I4(s[34]),
        .O(\x_reg[29]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[2]_i_1 
       (.I0(a[2]),
        .I1(x_nl2_2),
        .I2(p_0_in6_in),
        .I3(load),
        .O(p_1_in__0[2]));
  LUT6 #(
    .INIT(64'h8F80707FD6B92946)) 
    \x_reg[2]_i_2 
       (.I0(x_ranked_6),
        .I1(x_ranked_4),
        .I2(x_ranked_3),
        .I3(x_ranked_5),
        .I4(x_ranked_2),
        .I5(x_ranked_7),
        .O(x_nl2_2));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[2]_i_3 
       (.I0(s[50]),
        .I1(s[44]),
        .I2(\x_reg[2]_i_4_n_0 ),
        .I3(\x_reg[2]_i_5_n_0 ),
        .I4(\x_reg[2]_i_6_n_0 ),
        .I5(\x_reg[3]_i_5_n_0 ),
        .O(x_ranked_2));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[2]_i_4 
       (.I0(\x_reg[3]_i_6_n_0 ),
        .I1(\x_reg[3]_i_7_n_0 ),
        .I2(\x_reg[4]_i_32_n_0 ),
        .I3(s[36]),
        .I4(s[40]),
        .I5(\x_reg[1]_i_6_n_0 ),
        .O(\x_reg[2]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[2]_i_5 
       (.I0(s[32]),
        .I1(s[30]),
        .I2(s[31]),
        .O(\x_reg[2]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[2]_i_6 
       (.I0(s[43]),
        .I1(s[49]),
        .I2(s[48]),
        .O(\x_reg[2]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[30]_i_1 
       (.I0(a[30]),
        .I1(\x_reg[30]_i_2_n_0 ),
        .I2(\x_reg[30]_i_3_n_0 ),
        .I3(\x_reg[30]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[30]));
  LUT5 #(
    .INIT(32'h57D0DF70)) 
    \x_reg[30]_i_2 
       (.I0(x_nl1_29),
        .I1(x_nl1_28433_out),
        .I2(x_nl1_26403_out),
        .I3(x_nl1_25),
        .I4(x_nl1_27418_out),
        .O(\x_reg[30]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h7887877887788778)) 
    \x_reg[30]_i_3 
       (.I0(x_nl1_29),
        .I1(x_nl1_26403_out),
        .I2(x_nl1_30462_out),
        .I3(p_1_in393_in),
        .I4(x_nl1_28433_out),
        .I5(x_nl1_25),
        .O(\x_reg[30]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h1C)) 
    \x_reg[30]_i_4 
       (.I0(x_nl1_29),
        .I1(x_nl1_28433_out),
        .I2(x_nl1_27418_out),
        .O(\x_reg[30]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hA9595959A69969A6)) 
    \x_reg[30]_i_5 
       (.I0(x_ranked_25),
        .I1(x_ranked_28),
        .I2(x_ranked_26),
        .I3(x_ranked_29),
        .I4(x_ranked_27),
        .I5(x_ranked_30),
        .O(x_nl1_25));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[30]_i_6 
       (.I0(\x_reg[30]_i_7_n_0 ),
        .I1(\x_reg[30]_i_8_n_0 ),
        .I2(\x_reg[63]_i_41_n_0 ),
        .I3(\x_reg[31]_i_7_n_0 ),
        .I4(\x_reg[60]_i_6_n_0 ),
        .I5(\x_reg[30]_i_9_n_0 ),
        .O(x_ranked_25));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[30]_i_7 
       (.I0(s[42]),
        .I1(s[43]),
        .I2(s[30]),
        .I3(s[47]),
        .I4(\x_reg[4]_i_9_n_0 ),
        .I5(s[20]),
        .O(\x_reg[30]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[30]_i_8 
       (.I0(s[45]),
        .I1(s[22]),
        .I2(s[23]),
        .I3(\x_reg[4]_i_11_n_0 ),
        .I4(s[21]),
        .O(\x_reg[30]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[30]_i_9 
       (.I0(s[32]),
        .I1(s[35]),
        .I2(s[37]),
        .I3(s[34]),
        .I4(s[39]),
        .I5(s[36]),
        .O(\x_reg[30]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[31]_i_1 
       (.I0(a[31]),
        .I1(\x_reg[31]_i_2_n_0 ),
        .I2(\x_reg[31]_i_3_n_0 ),
        .I3(\x_reg[31]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[31]));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[31]_i_2 
       (.I0(x_nl1_26403_out),
        .I1(x_nl1_27418_out),
        .I2(x_nl1_28433_out),
        .I3(x_nl1_30462_out),
        .I4(x_nl1_29),
        .O(\x_reg[31]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h55956A6AAA6A6A6A)) 
    \x_reg[31]_i_3 
       (.I0(p_1_in408_in),
        .I1(x_nl1_27418_out),
        .I2(x_nl1_30462_out),
        .I3(x_nl1_28433_out),
        .I4(x_nl1_26403_out),
        .I5(x_nl1_29),
        .O(\x_reg[31]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[31]_i_4 
       (.I0(x_nl1_28433_out),
        .I1(x_nl1_30462_out),
        .I2(x_nl1_31478_out),
        .I3(x_nl1_29),
        .O(\x_reg[31]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hA9595959A69969A6)) 
    \x_reg[31]_i_5 
       (.I0(x_ranked_26),
        .I1(x_ranked_29),
        .I2(x_ranked_27),
        .I3(x_ranked_30),
        .I4(x_ranked_28),
        .I5(x_ranked_31),
        .O(x_nl1_26403_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[31]_i_6 
       (.I0(\x_reg[33]_i_7_n_0 ),
        .I1(\x_reg[33]_i_8_n_0 ),
        .I2(\x_reg[33]_i_9_n_0 ),
        .I3(\x_reg[62]_i_9_n_0 ),
        .I4(\x_reg[31]_i_7_n_0 ),
        .I5(\x_reg[31]_i_8_n_0 ),
        .O(x_ranked_26));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[31]_i_7 
       (.I0(\x_reg[20]_i_8_n_0 ),
        .I1(s[33]),
        .I2(\x_reg[35]_i_10_n_0 ),
        .O(\x_reg[31]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[31]_i_8 
       (.I0(s[31]),
        .I1(s[15]),
        .I2(s[32]),
        .I3(s[13]),
        .I4(s[14]),
        .O(\x_reg[31]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[32]_i_1 
       (.I0(a[32]),
        .I1(\x_reg[32]_i_2_n_0 ),
        .I2(\x_reg[32]_i_3_n_0 ),
        .I3(load),
        .O(p_1_in__0[32]));
  LUT6 #(
    .INIT(64'h69A555A59AAA6AAA)) 
    \x_reg[32]_i_2 
       (.I0(p_1_in423_in),
        .I1(x_nl1_29),
        .I2(x_nl1_28433_out),
        .I3(x_nl1_31478_out),
        .I4(x_nl1_30462_out),
        .I5(x_nl1_27418_out),
        .O(\x_reg[32]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6F906F909A65659A)) 
    \x_reg[32]_i_3 
       (.I0(x_nl1_29),
        .I1(x_nl1_27418_out),
        .I2(x_nl1_30462_out),
        .I3(x_nl1_32),
        .I4(x_nl1_28433_out),
        .I5(x_nl1_31478_out),
        .O(\x_reg[32]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h93CC93339C69C696)) 
    \x_reg[32]_i_4 
       (.I0(x_ranked_29),
        .I1(x_ranked_27),
        .I2(x_ranked_31),
        .I3(x_ranked_28),
        .I4(x_ranked_30),
        .I5(x_ranked_32),
        .O(x_nl1_27418_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[32]_i_5 
       (.I0(\x_reg[32]_i_6_n_0 ),
        .I1(\x_reg[34]_i_9_n_0 ),
        .I2(\x_reg[32]_i_7_n_0 ),
        .I3(s[63]),
        .I4(\x_reg[32]_i_8_n_0 ),
        .I5(\x_reg[32]_i_9_n_0 ),
        .O(x_ranked_27));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[32]_i_6 
       (.I0(s[21]),
        .I1(s[22]),
        .I2(s[23]),
        .I3(s[30]),
        .I4(s[47]),
        .I5(\x_reg[4]_i_11_n_0 ),
        .O(\x_reg[32]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[32]_i_7 
       (.I0(s[43]),
        .I1(s[42]),
        .I2(s[20]),
        .O(\x_reg[32]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[32]_i_8 
       (.I0(\x_reg[55]_i_11_n_0 ),
        .I1(s[5]),
        .I2(s[4]),
        .I3(s[32]),
        .I4(s[7]),
        .I5(s[6]),
        .O(\x_reg[32]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[32]_i_9 
       (.I0(s[33]),
        .I1(\x_reg[35]_i_9_n_0 ),
        .I2(s[40]),
        .I3(\x_reg[35]_i_10_n_0 ),
        .I4(\x_reg[63]_i_36_n_0 ),
        .O(\x_reg[32]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[33]_i_1 
       (.I0(a[33]),
        .I1(\x_reg[33]_i_2_n_0 ),
        .I2(\x_reg[33]_i_3_n_0 ),
        .I3(\x_reg[33]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[33]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[33]_i_10 
       (.I0(\x_reg[63]_i_30_n_0 ),
        .I1(\x_reg[20]_i_8_n_0 ),
        .I2(s[31]),
        .I3(s[15]),
        .I4(\x_reg[35]_i_10_n_0 ),
        .I5(\x_reg[34]_i_13_n_0 ),
        .O(\x_reg[33]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[33]_i_2 
       (.I0(x_nl1_28433_out),
        .I1(x_nl1_29),
        .I2(x_nl1_30462_out),
        .I3(x_nl1_32),
        .I4(x_nl1_31478_out),
        .O(\x_reg[33]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h666696663CCC3CCC)) 
    \x_reg[33]_i_3 
       (.I0(x_nl1_31478_out),
        .I1(p_1_in438_in),
        .I2(x_nl1_32),
        .I3(x_nl1_29),
        .I4(x_nl1_30462_out),
        .I5(x_nl1_28433_out),
        .O(\x_reg[33]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[33]_i_4 
       (.I0(x_nl1_30462_out),
        .I1(x_nl1_32),
        .I2(x_nl1_33505_out),
        .I3(x_nl1_31478_out),
        .O(\x_reg[33]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h93CC93339C69C696)) 
    \x_reg[33]_i_5 
       (.I0(x_ranked_30),
        .I1(x_ranked_28),
        .I2(x_ranked_32),
        .I3(x_ranked_29),
        .I4(x_ranked_31),
        .I5(x_ranked_33),
        .O(x_nl1_28433_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[33]_i_6 
       (.I0(\x_reg[33]_i_7_n_0 ),
        .I1(\x_reg[33]_i_8_n_0 ),
        .I2(s[34]),
        .I3(\x_reg[33]_i_9_n_0 ),
        .I4(\x_reg[33]_i_10_n_0 ),
        .O(x_ranked_28));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[33]_i_7 
       (.I0(s[22]),
        .I1(s[23]),
        .I2(s[36]),
        .I3(s[35]),
        .I4(\x_reg[4]_i_11_n_0 ),
        .I5(s[21]),
        .O(\x_reg[33]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[33]_i_8 
       (.I0(s[42]),
        .I1(s[43]),
        .I2(s[30]),
        .I3(s[47]),
        .I4(\x_reg[4]_i_20_n_0 ),
        .I5(s[20]),
        .O(\x_reg[33]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[33]_i_9 
       (.I0(s[63]),
        .I1(s[39]),
        .I2(s[37]),
        .O(\x_reg[33]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[34]_i_1 
       (.I0(a[34]),
        .I1(\x_reg[34]_i_2_n_0 ),
        .I2(\x_reg[34]_i_3_n_0 ),
        .I3(\x_reg[34]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[34]));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[34]_i_10 
       (.I0(s[23]),
        .I1(s[22]),
        .I2(s[21]),
        .O(\x_reg[34]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[34]_i_11 
       (.I0(\x_reg[63]_i_30_n_0 ),
        .I1(\x_reg[35]_i_9_n_0 ),
        .I2(s[33]),
        .I3(\x_reg[63]_i_12_n_0 ),
        .I4(s[2]),
        .I5(\x_reg[34]_i_13_n_0 ),
        .O(\x_reg[34]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[34]_i_12 
       (.I0(s[44]),
        .I1(s[53]),
        .I2(s[41]),
        .I3(s[25]),
        .O(\x_reg[34]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[34]_i_13 
       (.I0(\x_reg[63]_i_38_n_0 ),
        .I1(s[4]),
        .I2(s[32]),
        .I3(s[3]),
        .I4(s[6]),
        .I5(s[5]),
        .O(\x_reg[34]_i_13_n_0 ));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[34]_i_2 
       (.I0(x_nl1_29),
        .I1(x_nl1_30462_out),
        .I2(x_nl1_31478_out),
        .I3(x_nl1_33505_out),
        .I4(x_nl1_32),
        .O(\x_reg[34]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h55956A6AAA6A6A6A)) 
    \x_reg[34]_i_3 
       (.I0(p_1_in452_in),
        .I1(x_nl1_30462_out),
        .I2(x_nl1_33505_out),
        .I3(x_nl1_31478_out),
        .I4(x_nl1_29),
        .I5(x_nl1_32),
        .O(\x_reg[34]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[34]_i_4 
       (.I0(x_nl1_31478_out),
        .I1(x_nl1_33505_out),
        .I2(x_nl1_34),
        .I3(x_nl1_32),
        .O(\x_reg[34]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h8BF68D09740972F6)) 
    \x_reg[34]_i_5 
       (.I0(x_ranked_31),
        .I1(x_ranked_33),
        .I2(x_ranked_34),
        .I3(x_ranked_30),
        .I4(x_ranked_32),
        .I5(x_ranked_29),
        .O(x_nl1_29));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[34]_i_6 
       (.I0(\x_reg[34]_i_7_n_0 ),
        .I1(\x_reg[34]_i_8_n_0 ),
        .I2(\x_reg[34]_i_9_n_0 ),
        .I3(s[63]),
        .I4(\x_reg[34]_i_10_n_0 ),
        .I5(\x_reg[34]_i_11_n_0 ),
        .O(x_ranked_29));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[34]_i_7 
       (.I0(s[30]),
        .I1(s[47]),
        .I2(\x_reg[4]_i_11_n_0 ),
        .I3(s[20]),
        .I4(s[42]),
        .I5(s[43]),
        .O(\x_reg[34]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[34]_i_8 
       (.I0(s[40]),
        .I1(\x_reg[35]_i_10_n_0 ),
        .O(\x_reg[34]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[34]_i_9 
       (.I0(s[52]),
        .I1(s[26]),
        .I2(s[50]),
        .I3(s[51]),
        .I4(\x_reg[34]_i_12_n_0 ),
        .I5(\x_reg[4]_i_20_n_0 ),
        .O(\x_reg[34]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[35]_i_1 
       (.I0(a[35]),
        .I1(\x_reg[35]_i_2_n_0 ),
        .I2(\x_reg[35]_i_3_n_0 ),
        .I3(\x_reg[35]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[35]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[35]_i_10 
       (.I0(\x_reg[37]_i_14_n_0 ),
        .I1(\x_reg[23]_i_11_n_0 ),
        .I2(s[17]),
        .I3(s[38]),
        .I4(s[18]),
        .I5(s[16]),
        .O(\x_reg[35]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[35]_i_2 
       (.I0(x_nl1_30462_out),
        .I1(x_nl1_31478_out),
        .I2(x_nl1_32),
        .I3(x_nl1_34),
        .I4(x_nl1_33505_out),
        .O(\x_reg[35]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h666696663CCC3CCC)) 
    \x_reg[35]_i_3 
       (.I0(x_nl1_33505_out),
        .I1(p_1_in467_in),
        .I2(x_nl1_34),
        .I3(x_nl1_31478_out),
        .I4(x_nl1_32),
        .I5(x_nl1_30462_out),
        .O(\x_reg[35]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[35]_i_4 
       (.I0(x_nl1_32),
        .I1(x_nl1_34),
        .I2(x_nl1_35),
        .I3(x_nl1_33505_out),
        .O(\x_reg[35]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCD0BA6A932F45956)) 
    \x_reg[35]_i_5 
       (.I0(x_ranked_33),
        .I1(x_ranked_32),
        .I2(x_ranked_35),
        .I3(x_ranked_34),
        .I4(x_ranked_31),
        .I5(x_ranked_30),
        .O(x_nl1_30462_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[35]_i_6 
       (.I0(\x_reg[35]_i_7_n_0 ),
        .I1(s[63]),
        .I2(\x_reg[48]_i_7_n_0 ),
        .I3(s[3]),
        .I4(\x_reg[55]_i_7_n_0 ),
        .I5(\x_reg[35]_i_8_n_0 ),
        .O(x_ranked_30));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[35]_i_7 
       (.I0(\x_reg[28]_i_6_n_0 ),
        .I1(\x_reg[20]_i_8_n_0 ),
        .I2(s[20]),
        .I3(\x_reg[4]_i_20_n_0 ),
        .O(\x_reg[35]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[35]_i_8 
       (.I0(\x_reg[35]_i_9_n_0 ),
        .I1(s[2]),
        .I2(\x_reg[35]_i_10_n_0 ),
        .I3(s[33]),
        .I4(\x_reg[63]_i_36_n_0 ),
        .O(\x_reg[35]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[35]_i_9 
       (.I0(s[36]),
        .I1(s[39]),
        .I2(s[34]),
        .I3(s[37]),
        .I4(s[35]),
        .O(\x_reg[35]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[36]_i_1 
       (.I0(a[36]),
        .I1(\x_reg[36]_i_2_n_0 ),
        .I2(\x_reg[36]_i_3_n_0 ),
        .I3(\x_reg[36]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[36]));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[36]_i_2 
       (.I0(x_nl1_31478_out),
        .I1(x_nl1_32),
        .I2(x_nl1_33505_out),
        .I3(x_nl1_35),
        .I4(x_nl1_34),
        .O(\x_reg[36]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h55956A6AAA6A6A6A)) 
    \x_reg[36]_i_3 
       (.I0(p_1_in483_in),
        .I1(x_nl1_32),
        .I2(x_nl1_35),
        .I3(x_nl1_33505_out),
        .I4(x_nl1_31478_out),
        .I5(x_nl1_34),
        .O(\x_reg[36]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[36]_i_4 
       (.I0(x_nl1_33505_out),
        .I1(x_nl1_35),
        .I2(x_nl1_36545_out),
        .I3(x_nl1_34),
        .O(\x_reg[36]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hA0CCBD695F334296)) 
    \x_reg[36]_i_5 
       (.I0(x_ranked_33),
        .I1(x_ranked_34),
        .I2(x_ranked_35),
        .I3(x_ranked_32),
        .I4(x_ranked_36),
        .I5(x_ranked_31),
        .O(x_nl1_31478_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[36]_i_6 
       (.I0(\x_reg[36]_i_7_n_0 ),
        .I1(\x_reg[47]_i_8_n_0 ),
        .I2(\x_reg[38]_i_8_n_0 ),
        .I3(\x_reg[44]_i_8_n_0 ),
        .I4(\x_reg[63]_i_21_n_0 ),
        .I5(\x_reg[60]_i_7_n_0 ),
        .O(x_ranked_31));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[36]_i_7 
       (.I0(s[63]),
        .I1(s[62]),
        .I2(\x_reg[63]_i_35_n_0 ),
        .I3(s[46]),
        .I4(s[28]),
        .I5(\x_reg[60]_i_6_n_0 ),
        .O(\x_reg[36]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[37]_i_1 
       (.I0(a[37]),
        .I1(\x_reg[37]_i_2_n_0 ),
        .I2(\x_reg[37]_i_3_n_0 ),
        .I3(\x_reg[37]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[37]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[37]_i_10 
       (.I0(s[34]),
        .I1(s[4]),
        .I2(s[2]),
        .I3(s[33]),
        .O(\x_reg[37]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[37]_i_11 
       (.I0(\x_reg[51]_i_10_n_0 ),
        .I1(\x_reg[48]_i_7_n_0 ),
        .I2(\x_reg[23]_i_11_n_0 ),
        .I3(\x_reg[37]_i_16_n_0 ),
        .I4(s[15]),
        .I5(\x_reg[32]_i_7_n_0 ),
        .O(\x_reg[37]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[37]_i_12 
       (.I0(s[8]),
        .I1(s[9]),
        .I2(s[37]),
        .I3(s[36]),
        .I4(\x_reg[63]_i_35_n_0 ),
        .I5(\x_reg[37]_i_17_n_0 ),
        .O(\x_reg[37]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[37]_i_13 
       (.I0(s[18]),
        .I1(s[41]),
        .I2(s[14]),
        .I3(s[40]),
        .O(\x_reg[37]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[37]_i_14 
       (.I0(s[24]),
        .I1(s[19]),
        .O(\x_reg[37]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[37]_i_15 
       (.I0(\x_reg[16]_i_10_n_0 ),
        .I1(s[54]),
        .I2(s[56]),
        .I3(s[60]),
        .I4(s[25]),
        .I5(\x_reg[4]_i_40_n_0 ),
        .O(\x_reg[37]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[37]_i_16 
       (.I0(s[51]),
        .I1(s[50]),
        .I2(s[46]),
        .I3(s[52]),
        .O(\x_reg[37]_i_16_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[37]_i_17 
       (.I0(s[6]),
        .I1(s[17]),
        .I2(s[7]),
        .I3(s[16]),
        .I4(\x_reg[37]_i_18_n_0 ),
        .O(\x_reg[37]_i_17_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[37]_i_18 
       (.I0(s[38]),
        .I1(s[35]),
        .I2(s[5]),
        .I3(s[39]),
        .O(\x_reg[37]_i_18_n_0 ));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[37]_i_2 
       (.I0(x_nl1_32),
        .I1(x_nl1_33505_out),
        .I2(x_nl1_34),
        .I3(x_nl1_36545_out),
        .I4(x_nl1_35),
        .O(\x_reg[37]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h55956A6AAA6A6A6A)) 
    \x_reg[37]_i_3 
       (.I0(p_1_in496_in),
        .I1(x_nl1_33505_out),
        .I2(x_nl1_36545_out),
        .I3(x_nl1_34),
        .I4(x_nl1_32),
        .I5(x_nl1_35),
        .O(\x_reg[37]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[37]_i_4 
       (.I0(x_nl1_34),
        .I1(x_nl1_36545_out),
        .I2(x_nl1_37559_out),
        .I3(x_nl1_35),
        .O(\x_reg[37]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCD0BA6A932F45956)) 
    \x_reg[37]_i_5 
       (.I0(x_ranked_35),
        .I1(x_ranked_34),
        .I2(x_ranked_37),
        .I3(x_ranked_36),
        .I4(x_ranked_33),
        .I5(x_ranked_32),
        .O(x_nl1_32));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[37]_i_6 
       (.I0(\x_reg[37]_i_7_n_0 ),
        .I1(\x_reg[37]_i_8_n_0 ),
        .I2(\x_reg[37]_i_9_n_0 ),
        .I3(\x_reg[37]_i_10_n_0 ),
        .I4(\x_reg[37]_i_11_n_0 ),
        .I5(\x_reg[37]_i_12_n_0 ),
        .O(x_ranked_32));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[37]_i_7 
       (.I0(s[32]),
        .I1(s[0]),
        .I2(\x_reg[37]_i_13_n_0 ),
        .I3(s[62]),
        .I4(s[44]),
        .I5(\x_reg[37]_i_14_n_0 ),
        .O(\x_reg[37]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[37]_i_8 
       (.I0(s[1]),
        .I1(s[3]),
        .O(\x_reg[37]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[37]_i_9 
       (.I0(\x_reg[63]_i_29_n_0 ),
        .I1(\x_reg[37]_i_15_n_0 ),
        .I2(s[45]),
        .I3(\x_reg[4]_i_35_n_0 ),
        .I4(s[26]),
        .I5(s[27]),
        .O(\x_reg[37]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[38]_i_1 
       (.I0(a[38]),
        .I1(\x_reg[38]_i_2_n_0 ),
        .I2(\x_reg[38]_i_3_n_0 ),
        .I3(\x_reg[38]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[38]));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[38]_i_2 
       (.I0(x_nl1_33505_out),
        .I1(x_nl1_34),
        .I2(x_nl1_35),
        .I3(x_nl1_37559_out),
        .I4(x_nl1_36545_out),
        .O(\x_reg[38]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h666696663CCC3CCC)) 
    \x_reg[38]_i_3 
       (.I0(x_nl1_36545_out),
        .I1(p_1_in510_in),
        .I2(x_nl1_37559_out),
        .I3(x_nl1_34),
        .I4(x_nl1_35),
        .I5(x_nl1_33505_out),
        .O(\x_reg[38]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[38]_i_4 
       (.I0(x_nl1_35),
        .I1(x_nl1_37559_out),
        .I2(x_nl1_38573_out),
        .I3(x_nl1_36545_out),
        .O(\x_reg[38]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCD0BA6A932F45956)) 
    \x_reg[38]_i_5 
       (.I0(x_ranked_36),
        .I1(x_ranked_35),
        .I2(x_ranked_38),
        .I3(x_ranked_37),
        .I4(x_ranked_34),
        .I5(x_ranked_33),
        .O(x_nl1_33505_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[38]_i_6 
       (.I0(\x_reg[38]_i_7_n_0 ),
        .I1(\x_reg[47]_i_8_n_0 ),
        .I2(\x_reg[38]_i_8_n_0 ),
        .I3(\x_reg[44]_i_8_n_0 ),
        .I4(\x_reg[63]_i_21_n_0 ),
        .I5(\x_reg[60]_i_7_n_0 ),
        .O(x_ranked_33));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[38]_i_7 
       (.I0(s[15]),
        .I1(s[31]),
        .I2(s[14]),
        .I3(s[28]),
        .I4(s[46]),
        .I5(\x_reg[63]_i_35_n_0 ),
        .O(\x_reg[38]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[38]_i_8 
       (.I0(s[57]),
        .I1(s[56]),
        .I2(s[61]),
        .I3(s[60]),
        .I4(s[58]),
        .I5(s[59]),
        .O(\x_reg[38]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[39]_i_1 
       (.I0(a[39]),
        .I1(\x_reg[39]_i_2_n_0 ),
        .I2(\x_reg[39]_i_3_n_0 ),
        .I3(\x_reg[39]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[39]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[39]_i_10 
       (.I0(s[56]),
        .I1(s[44]),
        .I2(s[58]),
        .I3(s[57]),
        .O(\x_reg[39]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[39]_i_11 
       (.I0(s[55]),
        .I1(s[54]),
        .O(\x_reg[39]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[39]_i_2 
       (.I0(x_nl1_34),
        .I1(x_nl1_35),
        .I2(x_nl1_36545_out),
        .I3(x_nl1_38573_out),
        .I4(x_nl1_37559_out),
        .O(\x_reg[39]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h666696663CCC3CCC)) 
    \x_reg[39]_i_3 
       (.I0(x_nl1_37559_out),
        .I1(p_1_in523_in),
        .I2(x_nl1_38573_out),
        .I3(x_nl1_35),
        .I4(x_nl1_36545_out),
        .I5(x_nl1_34),
        .O(\x_reg[39]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[39]_i_4 
       (.I0(x_nl1_36545_out),
        .I1(x_nl1_38573_out),
        .I2(x_nl1_39),
        .I3(x_nl1_37559_out),
        .O(\x_reg[39]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCD0BA6A932F45956)) 
    \x_reg[39]_i_5 
       (.I0(x_ranked_37),
        .I1(x_ranked_36),
        .I2(x_ranked_39),
        .I3(x_ranked_38),
        .I4(x_ranked_35),
        .I5(x_ranked_34),
        .O(x_nl1_34));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[39]_i_6 
       (.I0(\x_reg[39]_i_7_n_0 ),
        .I1(\x_reg[62]_i_8_n_0 ),
        .I2(\x_reg[43]_i_8_n_0 ),
        .I3(\x_reg[39]_i_8_n_0 ),
        .I4(\x_reg[62]_i_9_n_0 ),
        .O(x_ranked_34));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[39]_i_7 
       (.I0(\x_reg[39]_i_9_n_0 ),
        .I1(s[60]),
        .I2(s[59]),
        .I3(s[28]),
        .I4(s[46]),
        .I5(\x_reg[39]_i_10_n_0 ),
        .O(\x_reg[39]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[39]_i_8 
       (.I0(\x_reg[52]_i_10_n_0 ),
        .I1(s[29]),
        .I2(s[25]),
        .I3(\x_reg[63]_i_17_n_0 ),
        .I4(s[21]),
        .I5(\x_reg[63]_i_12_n_0 ),
        .O(\x_reg[39]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[39]_i_9 
       (.I0(s[52]),
        .I1(s[26]),
        .I2(s[51]),
        .I3(\x_reg[39]_i_11_n_0 ),
        .I4(s[27]),
        .I5(s[53]),
        .O(\x_reg[39]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[3]_i_1 
       (.I0(a[3]),
        .I1(x_nl2_3),
        .I2(p_0_in9_in),
        .I3(load),
        .O(p_1_in__0[3]));
  LUT6 #(
    .INIT(64'h9A955A55A69969A6)) 
    \x_reg[3]_i_2 
       (.I0(x_ranked_3),
        .I1(x_ranked_7),
        .I2(x_ranked_4),
        .I3(x_ranked_6),
        .I4(x_ranked_5),
        .I5(x_ranked_8),
        .O(x_nl2_3));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[3]_i_3 
       (.I0(\x_reg[3]_i_4_n_0 ),
        .I1(s[44]),
        .I2(s[50]),
        .I3(s[28]),
        .I4(s[46]),
        .I5(\x_reg[3]_i_5_n_0 ),
        .O(x_ranked_3));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[3]_i_4 
       (.I0(\x_reg[3]_i_6_n_0 ),
        .I1(\x_reg[3]_i_7_n_0 ),
        .I2(\x_reg[4]_i_32_n_0 ),
        .I3(\x_reg[3]_i_8_n_0 ),
        .I4(\x_reg[2]_i_5_n_0 ),
        .I5(\x_reg[2]_i_6_n_0 ),
        .O(\x_reg[3]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[3]_i_5 
       (.I0(s[54]),
        .I1(s[29]),
        .I2(s[51]),
        .I3(s[52]),
        .I4(\x_reg[38]_i_8_n_0 ),
        .O(\x_reg[3]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[3]_i_6 
       (.I0(s[62]),
        .I1(s[55]),
        .I2(s[41]),
        .I3(s[63]),
        .O(\x_reg[3]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[3]_i_7 
       (.I0(s[47]),
        .I1(s[42]),
        .I2(s[53]),
        .I3(s[45]),
        .O(\x_reg[3]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[3]_i_8 
       (.I0(s[36]),
        .I1(s[40]),
        .I2(s[35]),
        .I3(s[37]),
        .O(\x_reg[3]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[40]_i_1 
       (.I0(a[40]),
        .I1(\x_reg[40]_i_2_n_0 ),
        .I2(\x_reg[40]_i_3_n_0 ),
        .I3(\x_reg[40]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[40]));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[40]_i_2 
       (.I0(x_nl1_35),
        .I1(x_nl1_36545_out),
        .I2(x_nl1_37559_out),
        .I3(x_nl1_39),
        .I4(x_nl1_38573_out),
        .O(\x_reg[40]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h666696663CCC3CCC)) 
    \x_reg[40]_i_3 
       (.I0(x_nl1_38573_out),
        .I1(p_1_in536_in),
        .I2(x_nl1_39),
        .I3(x_nl1_36545_out),
        .I4(x_nl1_37559_out),
        .I5(x_nl1_35),
        .O(\x_reg[40]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[40]_i_4 
       (.I0(x_nl1_37559_out),
        .I1(x_nl1_39),
        .I2(x_nl1_40600_out),
        .I3(x_nl1_38573_out),
        .O(\x_reg[40]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCD0BA6A932F45956)) 
    \x_reg[40]_i_5 
       (.I0(x_ranked_38),
        .I1(x_ranked_37),
        .I2(x_ranked_40),
        .I3(x_ranked_39),
        .I4(x_ranked_36),
        .I5(x_ranked_35),
        .O(x_nl1_35));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[40]_i_6 
       (.I0(\x_reg[40]_i_7_n_0 ),
        .I1(\x_reg[48]_i_9_n_0 ),
        .I2(\x_reg[40]_i_8_n_0 ),
        .I3(\x_reg[41]_i_8_n_0 ),
        .I4(\x_reg[63]_i_25_n_0 ),
        .I5(\x_reg[48]_i_8_n_0 ),
        .O(x_ranked_35));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[40]_i_7 
       (.I0(s[46]),
        .I1(s[15]),
        .I2(s[31]),
        .I3(s[28]),
        .I4(\x_reg[63]_i_30_n_0 ),
        .O(\x_reg[40]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[40]_i_8 
       (.I0(s[56]),
        .I1(s[29]),
        .I2(s[58]),
        .I3(s[59]),
        .I4(s[57]),
        .O(\x_reg[40]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[41]_i_1 
       (.I0(a[41]),
        .I1(\x_reg[41]_i_2_n_0 ),
        .I2(\x_reg[41]_i_3_n_0 ),
        .I3(\x_reg[41]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[41]));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[41]_i_2 
       (.I0(x_nl1_36545_out),
        .I1(x_nl1_37559_out),
        .I2(x_nl1_38573_out),
        .I3(x_nl1_40600_out),
        .I4(x_nl1_39),
        .O(\x_reg[41]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h55956A6AAA6A6A6A)) 
    \x_reg[41]_i_3 
       (.I0(p_1_in550_in),
        .I1(x_nl1_37559_out),
        .I2(x_nl1_40600_out),
        .I3(x_nl1_38573_out),
        .I4(x_nl1_36545_out),
        .I5(x_nl1_39),
        .O(\x_reg[41]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[41]_i_4 
       (.I0(x_nl1_38573_out),
        .I1(x_nl1_40600_out),
        .I2(x_nl1_41616_out),
        .I3(x_nl1_39),
        .O(\x_reg[41]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCD0BA6A932F45956)) 
    \x_reg[41]_i_5 
       (.I0(x_ranked_39),
        .I1(x_ranked_38),
        .I2(x_ranked_41),
        .I3(x_ranked_40),
        .I4(x_ranked_37),
        .I5(x_ranked_36),
        .O(x_nl1_36545_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[41]_i_6 
       (.I0(\x_reg[41]_i_7_n_0 ),
        .I1(s[28]),
        .I2(\x_reg[57]_i_9_n_0 ),
        .I3(\x_reg[41]_i_8_n_0 ),
        .I4(\x_reg[41]_i_9_n_0 ),
        .I5(\x_reg[63]_i_14_n_0 ),
        .O(x_ranked_36));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[41]_i_7 
       (.I0(s[58]),
        .I1(s[46]),
        .I2(s[56]),
        .I3(s[57]),
        .I4(s[15]),
        .I5(s[31]),
        .O(\x_reg[41]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[41]_i_8 
       (.I0(\x_reg[46]_i_11_n_0 ),
        .I1(s[52]),
        .I2(s[27]),
        .I3(s[55]),
        .I4(s[54]),
        .O(\x_reg[41]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[41]_i_9 
       (.I0(\x_reg[4]_i_41_n_0 ),
        .I1(s[51]),
        .I2(s[30]),
        .I3(s[47]),
        .I4(s[21]),
        .O(\x_reg[41]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[42]_i_1 
       (.I0(a[42]),
        .I1(\x_reg[42]_i_2_n_0 ),
        .I2(\x_reg[42]_i_3_n_0 ),
        .I3(\x_reg[42]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[42]));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[42]_i_2 
       (.I0(x_nl1_37559_out),
        .I1(x_nl1_38573_out),
        .I2(x_nl1_39),
        .I3(x_nl1_41616_out),
        .I4(x_nl1_40600_out),
        .O(\x_reg[42]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h55956A6AAA6A6A6A)) 
    \x_reg[42]_i_3 
       (.I0(p_1_in564_in),
        .I1(x_nl1_38573_out),
        .I2(x_nl1_41616_out),
        .I3(x_nl1_39),
        .I4(x_nl1_37559_out),
        .I5(x_nl1_40600_out),
        .O(\x_reg[42]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[42]_i_4 
       (.I0(x_nl1_39),
        .I1(x_nl1_41616_out),
        .I2(x_nl1_42),
        .I3(x_nl1_40600_out),
        .O(\x_reg[42]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCD0BA6A932F45956)) 
    \x_reg[42]_i_5 
       (.I0(x_ranked_40),
        .I1(x_ranked_39),
        .I2(x_ranked_42),
        .I3(x_ranked_41),
        .I4(x_ranked_38),
        .I5(x_ranked_37),
        .O(x_nl1_37559_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[42]_i_6 
       (.I0(\x_reg[63]_i_36_n_0 ),
        .I1(\x_reg[42]_i_7_n_0 ),
        .I2(\x_reg[49]_i_8_n_0 ),
        .I3(\x_reg[42]_i_8_n_0 ),
        .I4(\x_reg[45]_i_7_n_0 ),
        .I5(\x_reg[61]_i_7_n_0 ),
        .O(x_ranked_37));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[42]_i_7 
       (.I0(s[28]),
        .I1(s[46]),
        .O(\x_reg[42]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[42]_i_8 
       (.I0(s[29]),
        .I1(s[27]),
        .I2(s[55]),
        .I3(s[57]),
        .I4(s[56]),
        .O(\x_reg[42]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[43]_i_1 
       (.I0(a[43]),
        .I1(\x_reg[43]_i_2_n_0 ),
        .I2(\x_reg[43]_i_3_n_0 ),
        .I3(\x_reg[43]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[43]));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[43]_i_2 
       (.I0(x_nl1_38573_out),
        .I1(x_nl1_39),
        .I2(x_nl1_40600_out),
        .I3(x_nl1_42),
        .I4(x_nl1_41616_out),
        .O(\x_reg[43]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h666696663CCC3CCC)) 
    \x_reg[43]_i_3 
       (.I0(x_nl1_41616_out),
        .I1(p_1_in578_in),
        .I2(x_nl1_42),
        .I3(x_nl1_39),
        .I4(x_nl1_40600_out),
        .I5(x_nl1_38573_out),
        .O(\x_reg[43]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[43]_i_4 
       (.I0(x_nl1_40600_out),
        .I1(x_nl1_42),
        .I2(x_nl1_43643_out),
        .I3(x_nl1_41616_out),
        .O(\x_reg[43]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCD0BA6A932F45956)) 
    \x_reg[43]_i_5 
       (.I0(x_ranked_41),
        .I1(x_ranked_40),
        .I2(x_ranked_43),
        .I3(x_ranked_42),
        .I4(x_ranked_39),
        .I5(x_ranked_38),
        .O(x_nl1_38573_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[43]_i_6 
       (.I0(\x_reg[43]_i_7_n_0 ),
        .I1(\x_reg[43]_i_8_n_0 ),
        .I2(\x_reg[43]_i_9_n_0 ),
        .I3(\x_reg[46]_i_8_n_0 ),
        .I4(\x_reg[62]_i_9_n_0 ),
        .I5(\x_reg[62]_i_8_n_0 ),
        .O(x_ranked_38));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[43]_i_7 
       (.I0(s[31]),
        .I1(s[15]),
        .I2(s[46]),
        .I3(s[13]),
        .I4(s[14]),
        .O(\x_reg[43]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[43]_i_8 
       (.I0(\x_reg[56]_i_8_n_0 ),
        .I1(\x_reg[4]_i_41_n_0 ),
        .I2(s[41]),
        .I3(s[20]),
        .I4(s[42]),
        .O(\x_reg[43]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[43]_i_9 
       (.I0(s[27]),
        .I1(s[55]),
        .I2(s[54]),
        .I3(s[56]),
        .I4(s[29]),
        .O(\x_reg[43]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[44]_i_1 
       (.I0(a[44]),
        .I1(\x_reg[44]_i_2_n_0 ),
        .I2(\x_reg[44]_i_3_n_0 ),
        .I3(\x_reg[44]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[44]));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[44]_i_2 
       (.I0(x_nl1_39),
        .I1(x_nl1_40600_out),
        .I2(x_nl1_41616_out),
        .I3(x_nl1_43643_out),
        .I4(x_nl1_42),
        .O(\x_reg[44]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h55956A6AAA6A6A6A)) 
    \x_reg[44]_i_3 
       (.I0(p_1_in591_in),
        .I1(x_nl1_40600_out),
        .I2(x_nl1_43643_out),
        .I3(x_nl1_41616_out),
        .I4(x_nl1_39),
        .I5(x_nl1_42),
        .O(\x_reg[44]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[44]_i_4 
       (.I0(x_nl1_41616_out),
        .I1(x_nl1_43643_out),
        .I2(x_nl1_44),
        .I3(x_nl1_42),
        .O(\x_reg[44]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hA0CCBD695F334296)) 
    \x_reg[44]_i_5 
       (.I0(x_ranked_41),
        .I1(x_ranked_42),
        .I2(x_ranked_43),
        .I3(x_ranked_40),
        .I4(x_ranked_44),
        .I5(x_ranked_39),
        .O(x_nl1_39));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[44]_i_6 
       (.I0(\x_reg[44]_i_7_n_0 ),
        .I1(\x_reg[50]_i_9_n_0 ),
        .I2(\x_reg[44]_i_8_n_0 ),
        .I3(\x_reg[44]_i_9_n_0 ),
        .I4(\x_reg[63]_i_41_n_0 ),
        .I5(\x_reg[63]_i_40_n_0 ),
        .O(x_ranked_39));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[44]_i_7 
       (.I0(s[46]),
        .I1(s[28]),
        .I2(s[14]),
        .I3(s[31]),
        .I4(s[15]),
        .O(\x_reg[44]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[44]_i_8 
       (.I0(s[54]),
        .I1(\x_reg[46]_i_11_n_0 ),
        .I2(s[29]),
        .I3(s[27]),
        .I4(s[55]),
        .O(\x_reg[44]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[44]_i_9 
       (.I0(s[30]),
        .I1(s[47]),
        .I2(s[21]),
        .I3(s[50]),
        .I4(s[52]),
        .I5(s[51]),
        .O(\x_reg[44]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[45]_i_1 
       (.I0(a[45]),
        .I1(\x_reg[45]_i_2_n_0 ),
        .I2(\x_reg[45]_i_3_n_0 ),
        .I3(\x_reg[45]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[45]));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[45]_i_2 
       (.I0(x_nl1_40600_out),
        .I1(x_nl1_41616_out),
        .I2(x_nl1_42),
        .I3(x_nl1_44),
        .I4(x_nl1_43643_out),
        .O(\x_reg[45]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h666696663CCC3CCC)) 
    \x_reg[45]_i_3 
       (.I0(x_nl1_43643_out),
        .I1(p_1_in605_in),
        .I2(x_nl1_44),
        .I3(x_nl1_41616_out),
        .I4(x_nl1_42),
        .I5(x_nl1_40600_out),
        .O(\x_reg[45]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[45]_i_4 
       (.I0(x_nl1_42),
        .I1(x_nl1_44),
        .I2(x_nl1_45),
        .I3(x_nl1_43643_out),
        .O(\x_reg[45]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCD0BA6A932F45956)) 
    \x_reg[45]_i_5 
       (.I0(x_ranked_43),
        .I1(x_ranked_42),
        .I2(x_ranked_45),
        .I3(x_ranked_44),
        .I4(x_ranked_41),
        .I5(x_ranked_40),
        .O(x_nl1_40600_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[45]_i_6 
       (.I0(s[46]),
        .I1(\x_reg[63]_i_29_n_0 ),
        .I2(\x_reg[58]_i_8_n_0 ),
        .I3(\x_reg[45]_i_7_n_0 ),
        .I4(\x_reg[45]_i_8_n_0 ),
        .I5(\x_reg[63]_i_24_n_0 ),
        .O(x_ranked_40));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[45]_i_7 
       (.I0(s[52]),
        .I1(s[51]),
        .I2(s[54]),
        .I3(\x_reg[46]_i_11_n_0 ),
        .O(\x_reg[45]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[45]_i_8 
       (.I0(\x_reg[4]_i_42_n_0 ),
        .I1(s[30]),
        .I2(s[47]),
        .I3(s[21]),
        .I4(s[50]),
        .O(\x_reg[45]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[46]_i_1 
       (.I0(a[46]),
        .I1(\x_reg[46]_i_2_n_0 ),
        .I2(\x_reg[46]_i_3_n_0 ),
        .I3(\x_reg[46]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[46]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[46]_i_10 
       (.I0(s[14]),
        .I1(s[13]),
        .I2(s[29]),
        .I3(s[28]),
        .I4(\x_reg[63]_i_12_n_0 ),
        .I5(\x_reg[63]_i_18_n_0 ),
        .O(\x_reg[46]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[46]_i_11 
       (.I0(\x_reg[48]_i_7_n_0 ),
        .I1(s[45]),
        .I2(s[44]),
        .I3(s[25]),
        .I4(s[26]),
        .I5(s[53]),
        .O(\x_reg[46]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[46]_i_2 
       (.I0(x_nl1_41616_out),
        .I1(x_nl1_42),
        .I2(x_nl1_43643_out),
        .I3(x_nl1_45),
        .I4(x_nl1_44),
        .O(\x_reg[46]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h666696663CCC3CCC)) 
    \x_reg[46]_i_3 
       (.I0(x_nl1_44),
        .I1(p_1_in621_in),
        .I2(x_nl1_45),
        .I3(x_nl1_42),
        .I4(x_nl1_43643_out),
        .I5(x_nl1_41616_out),
        .O(\x_reg[46]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[46]_i_4 
       (.I0(x_nl1_43643_out),
        .I1(x_nl1_45),
        .I2(x_nl1_46683_out),
        .I3(x_nl1_44),
        .O(\x_reg[46]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hA0CCBD695F334296)) 
    \x_reg[46]_i_5 
       (.I0(x_ranked_43),
        .I1(x_ranked_44),
        .I2(x_ranked_45),
        .I3(x_ranked_42),
        .I4(x_ranked_46),
        .I5(x_ranked_41),
        .O(x_nl1_41616_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[46]_i_6 
       (.I0(\x_reg[46]_i_7_n_0 ),
        .I1(\x_reg[59]_i_7_n_0 ),
        .I2(\x_reg[46]_i_8_n_0 ),
        .I3(\x_reg[46]_i_9_n_0 ),
        .I4(\x_reg[46]_i_10_n_0 ),
        .I5(\x_reg[63]_i_16_n_0 ),
        .O(x_ranked_41));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[46]_i_7 
       (.I0(s[27]),
        .I1(s[46]),
        .O(\x_reg[46]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[46]_i_8 
       (.I0(s[51]),
        .I1(s[30]),
        .I2(s[47]),
        .I3(s[21]),
        .I4(\x_reg[46]_i_11_n_0 ),
        .I5(s[52]),
        .O(\x_reg[46]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[46]_i_9 
       (.I0(s[42]),
        .I1(s[20]),
        .I2(s[41]),
        .I3(\x_reg[4]_i_41_n_0 ),
        .O(\x_reg[46]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[47]_i_1 
       (.I0(a[47]),
        .I1(\x_reg[47]_i_2_n_0 ),
        .I2(\x_reg[47]_i_3_n_0 ),
        .I3(\x_reg[47]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[47]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[47]_i_10 
       (.I0(s[20]),
        .I1(s[41]),
        .I2(s[40]),
        .I3(\x_reg[4]_i_42_n_0 ),
        .O(\x_reg[47]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[47]_i_2 
       (.I0(x_nl1_42),
        .I1(x_nl1_43643_out),
        .I2(x_nl1_44),
        .I3(x_nl1_46683_out),
        .I4(x_nl1_45),
        .O(\x_reg[47]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h666696663CCC3CCC)) 
    \x_reg[47]_i_3 
       (.I0(x_nl1_45),
        .I1(p_1_in634_in),
        .I2(x_nl1_46683_out),
        .I3(x_nl1_43643_out),
        .I4(x_nl1_44),
        .I5(x_nl1_42),
        .O(\x_reg[47]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[47]_i_4 
       (.I0(x_nl1_44),
        .I1(x_nl1_46683_out),
        .I2(x_nl1_47699_out),
        .I3(x_nl1_45),
        .O(\x_reg[47]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCD0BA6A932F45956)) 
    \x_reg[47]_i_5 
       (.I0(x_ranked_45),
        .I1(x_ranked_44),
        .I2(x_ranked_47),
        .I3(x_ranked_46),
        .I4(x_ranked_43),
        .I5(x_ranked_42),
        .O(x_nl1_42));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[47]_i_6 
       (.I0(\x_reg[47]_i_7_n_0 ),
        .I1(\x_reg[60]_i_7_n_0 ),
        .I2(\x_reg[47]_i_8_n_0 ),
        .I3(\x_reg[63]_i_35_n_0 ),
        .I4(\x_reg[47]_i_9_n_0 ),
        .I5(\x_reg[63]_i_21_n_0 ),
        .O(x_ranked_42));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[47]_i_7 
       (.I0(s[25]),
        .I1(s[44]),
        .I2(s[22]),
        .I3(s[23]),
        .I4(s[28]),
        .I5(s[29]),
        .O(\x_reg[47]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[47]_i_8 
       (.I0(\x_reg[47]_i_10_n_0 ),
        .I1(\x_reg[15]_i_6_n_0 ),
        .I2(s[50]),
        .I3(s[21]),
        .I4(s[47]),
        .I5(s[30]),
        .O(\x_reg[47]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[47]_i_9 
       (.I0(s[45]),
        .I1(s[27]),
        .I2(s[46]),
        .I3(s[14]),
        .I4(s[31]),
        .I5(s[15]),
        .O(\x_reg[47]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[48]_i_1 
       (.I0(a[48]),
        .I1(\x_reg[48]_i_2_n_0 ),
        .I2(\x_reg[48]_i_3_n_0 ),
        .I3(\x_reg[48]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[48]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[48]_i_10 
       (.I0(\x_reg[48]_i_11_n_0 ),
        .I1(\x_reg[63]_i_12_n_0 ),
        .I2(s[46]),
        .I3(s[27]),
        .I4(s[45]),
        .I5(\x_reg[63]_i_30_n_0 ),
        .O(\x_reg[48]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[48]_i_11 
       (.I0(s[44]),
        .I1(s[26]),
        .I2(s[29]),
        .I3(s[28]),
        .O(\x_reg[48]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[48]_i_2 
       (.I0(x_nl1_43643_out),
        .I1(x_nl1_44),
        .I2(x_nl1_45),
        .I3(x_nl1_47699_out),
        .I4(x_nl1_46683_out),
        .O(\x_reg[48]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h55956A6AAA6A6A6A)) 
    \x_reg[48]_i_3 
       (.I0(p_1_in648_in),
        .I1(x_nl1_44),
        .I2(x_nl1_47699_out),
        .I3(x_nl1_45),
        .I4(x_nl1_43643_out),
        .I5(x_nl1_46683_out),
        .O(\x_reg[48]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[48]_i_4 
       (.I0(x_nl1_45),
        .I1(x_nl1_47699_out),
        .I2(x_nl1_48713_out),
        .I3(x_nl1_46683_out),
        .O(\x_reg[48]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCD0BA6A932F45956)) 
    \x_reg[48]_i_5 
       (.I0(x_ranked_46),
        .I1(x_ranked_45),
        .I2(x_ranked_48),
        .I3(x_ranked_47),
        .I4(x_ranked_44),
        .I5(x_ranked_43),
        .O(x_nl1_43643_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[48]_i_6 
       (.I0(\x_reg[48]_i_7_n_0 ),
        .I1(s[25]),
        .I2(\x_reg[48]_i_8_n_0 ),
        .I3(\x_reg[48]_i_9_n_0 ),
        .I4(\x_reg[48]_i_10_n_0 ),
        .I5(\x_reg[63]_i_25_n_0 ),
        .O(x_ranked_43));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[48]_i_7 
       (.I0(s[22]),
        .I1(s[23]),
        .O(\x_reg[48]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[48]_i_8 
       (.I0(\x_reg[63]_i_42_n_0 ),
        .I1(s[38]),
        .I2(s[39]),
        .I3(s[36]),
        .I4(s[37]),
        .O(\x_reg[48]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[48]_i_9 
       (.I0(\x_reg[57]_i_12_n_0 ),
        .I1(s[21]),
        .I2(s[47]),
        .I3(s[30]),
        .I4(s[51]),
        .I5(\x_reg[4]_i_41_n_0 ),
        .O(\x_reg[48]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[49]_i_1 
       (.I0(a[49]),
        .I1(\x_reg[49]_i_2_n_0 ),
        .I2(\x_reg[49]_i_3_n_0 ),
        .I3(\x_reg[49]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[49]));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[49]_i_2 
       (.I0(x_nl1_44),
        .I1(x_nl1_45),
        .I2(x_nl1_46683_out),
        .I3(x_nl1_48713_out),
        .I4(x_nl1_47699_out),
        .O(\x_reg[49]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h666696663CCC3CCC)) 
    \x_reg[49]_i_3 
       (.I0(x_nl1_47699_out),
        .I1(p_1_in661_in),
        .I2(x_nl1_48713_out),
        .I3(x_nl1_45),
        .I4(x_nl1_46683_out),
        .I5(x_nl1_44),
        .O(\x_reg[49]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[49]_i_4 
       (.I0(x_nl1_46683_out),
        .I1(x_nl1_48713_out),
        .I2(x_nl1_49),
        .I3(x_nl1_47699_out),
        .O(\x_reg[49]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hA0CCBD695F334296)) 
    \x_reg[49]_i_5 
       (.I0(x_ranked_46),
        .I1(x_ranked_47),
        .I2(x_ranked_48),
        .I3(x_ranked_45),
        .I4(x_ranked_49),
        .I5(x_ranked_44),
        .O(x_nl1_44));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[49]_i_6 
       (.I0(\x_reg[55]_i_7_n_0 ),
        .I1(\x_reg[49]_i_7_n_0 ),
        .I2(\x_reg[63]_i_36_n_0 ),
        .I3(\x_reg[49]_i_8_n_0 ),
        .I4(\x_reg[55]_i_10_n_0 ),
        .O(x_ranked_44));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[49]_i_7 
       (.I0(s[46]),
        .I1(\x_reg[48]_i_7_n_0 ),
        .I2(s[44]),
        .I3(s[26]),
        .I4(\x_reg[63]_i_29_n_0 ),
        .I5(\x_reg[49]_i_9_n_0 ),
        .O(\x_reg[49]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[49]_i_8 
       (.I0(\x_reg[55]_i_8_n_0 ),
        .I1(s[50]),
        .I2(s[21]),
        .I3(s[47]),
        .I4(s[30]),
        .I5(\x_reg[4]_i_42_n_0 ),
        .O(\x_reg[49]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[49]_i_9 
       (.I0(s[45]),
        .I1(s[27]),
        .O(\x_reg[49]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[4]_i_1 
       (.I0(a[4]),
        .I1(x_nl2_4),
        .I2(p_0_in12_in),
        .I3(load),
        .O(p_1_in__0[4]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[4]_i_10 
       (.I0(\x_reg[4]_i_31_n_0 ),
        .I1(s[24]),
        .I2(s[53]),
        .I3(\x_reg[2]_i_5_n_0 ),
        .I4(\x_reg[4]_i_32_n_0 ),
        .I5(\x_reg[4]_i_33_n_0 ),
        .O(\x_reg[4]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[4]_i_11 
       (.I0(s[57]),
        .I1(s[56]),
        .I2(s[46]),
        .I3(s[58]),
        .O(\x_reg[4]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[4]_i_12 
       (.I0(\x_reg[0]_i_5_n_0 ),
        .I1(s[51]),
        .I2(s[52]),
        .I3(s[25]),
        .I4(s[26]),
        .I5(s[44]),
        .O(\x_reg[4]_i_12_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[4]_i_13 
       (.I0(s[30]),
        .I1(s[23]),
        .I2(s[50]),
        .I3(s[47]),
        .I4(s[45]),
        .O(\x_reg[4]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[4]_i_14 
       (.I0(s[32]),
        .I1(s[41]),
        .I2(s[31]),
        .I3(\x_reg[18]_i_7_n_0 ),
        .I4(s[34]),
        .I5(s[33]),
        .O(\x_reg[4]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[4]_i_15 
       (.I0(s[62]),
        .I1(s[29]),
        .I2(s[63]),
        .I3(s[25]),
        .O(\x_reg[4]_i_15_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[4]_i_16 
       (.I0(\x_reg[4]_i_34_n_0 ),
        .I1(s[40]),
        .I2(s[42]),
        .I3(s[39]),
        .I4(s[48]),
        .O(\x_reg[4]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[4]_i_17 
       (.I0(s[26]),
        .I1(s[27]),
        .I2(\x_reg[15]_i_6_n_0 ),
        .I3(s[54]),
        .I4(s[44]),
        .I5(\x_reg[4]_i_35_n_0 ),
        .O(\x_reg[4]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[4]_i_18 
       (.I0(s[58]),
        .I1(s[59]),
        .I2(\x_reg[4]_i_36_n_0 ),
        .I3(\x_reg[4]_i_37_n_0 ),
        .I4(s[61]),
        .I5(s[60]),
        .O(\x_reg[4]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[4]_i_19 
       (.I0(s[32]),
        .I1(\x_reg[4]_i_38_n_0 ),
        .I2(\x_reg[4]_i_39_n_0 ),
        .I3(s[26]),
        .I4(s[37]),
        .I5(s[36]),
        .O(\x_reg[4]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hCAE635190A79F586)) 
    \x_reg[4]_i_2 
       (.I0(x_ranked_7),
        .I1(x_ranked_8),
        .I2(x_ranked_5),
        .I3(x_ranked_9),
        .I4(x_ranked_4),
        .I5(x_ranked_6),
        .O(x_nl2_4));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[4]_i_20 
       (.I0(s[27]),
        .I1(s[45]),
        .I2(\x_reg[4]_i_23_n_0 ),
        .I3(s[54]),
        .I4(s[55]),
        .I5(\x_reg[4]_i_40_n_0 ),
        .O(\x_reg[4]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[4]_i_21 
       (.I0(s[40]),
        .I1(s[42]),
        .I2(s[38]),
        .I3(s[39]),
        .I4(\x_reg[15]_i_6_n_0 ),
        .I5(\x_reg[4]_i_41_n_0 ),
        .O(\x_reg[4]_i_21_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[4]_i_22 
       (.I0(s[54]),
        .I1(s[56]),
        .I2(s[27]),
        .I3(s[55]),
        .I4(\x_reg[0]_i_12_n_0 ),
        .O(\x_reg[4]_i_22_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[4]_i_23 
       (.I0(s[28]),
        .I1(s[60]),
        .I2(s[62]),
        .I3(s[29]),
        .O(\x_reg[4]_i_23_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[4]_i_24 
       (.I0(s[63]),
        .I1(s[23]),
        .I2(s[22]),
        .O(\x_reg[4]_i_24_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[4]_i_25 
       (.I0(s[32]),
        .I1(\x_reg[4]_i_38_n_0 ),
        .I2(s[30]),
        .I3(s[31]),
        .I4(s[53]),
        .I5(s[47]),
        .O(\x_reg[4]_i_25_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[4]_i_26 
       (.I0(s[37]),
        .I1(s[38]),
        .O(\x_reg[4]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[4]_i_27 
       (.I0(\x_reg[4]_i_42_n_0 ),
        .I1(s[39]),
        .I2(s[40]),
        .I3(\x_reg[15]_i_6_n_0 ),
        .I4(s[50]),
        .I5(s[44]),
        .O(\x_reg[4]_i_27_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[4]_i_28 
       (.I0(s[27]),
        .I1(s[55]),
        .O(\x_reg[4]_i_28_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[4]_i_29 
       (.I0(s[62]),
        .I1(s[63]),
        .O(\x_reg[4]_i_29_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[4]_i_3 
       (.I0(\x_reg[4]_i_9_n_0 ),
        .I1(\x_reg[4]_i_10_n_0 ),
        .I2(\x_reg[4]_i_11_n_0 ),
        .I3(\x_reg[4]_i_12_n_0 ),
        .O(x_ranked_7));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[4]_i_30 
       (.I0(s[61]),
        .I1(s[60]),
        .O(\x_reg[4]_i_30_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[4]_i_31 
       (.I0(s[47]),
        .I1(s[45]),
        .O(\x_reg[4]_i_31_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[4]_i_32 
       (.I0(s[39]),
        .I1(s[38]),
        .I2(s[33]),
        .I3(s[34]),
        .O(\x_reg[4]_i_32_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[4]_i_33 
       (.I0(s[36]),
        .I1(s[41]),
        .I2(s[35]),
        .I3(s[37]),
        .O(\x_reg[4]_i_33_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[4]_i_34 
       (.I0(s[36]),
        .I1(s[35]),
        .I2(s[38]),
        .I3(s[37]),
        .O(\x_reg[4]_i_34_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[4]_i_35 
       (.I0(s[53]),
        .I1(s[55]),
        .O(\x_reg[4]_i_35_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[4]_i_36 
       (.I0(s[56]),
        .I1(s[57]),
        .O(\x_reg[4]_i_36_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[4]_i_37 
       (.I0(s[46]),
        .I1(s[28]),
        .O(\x_reg[4]_i_37_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[4]_i_38 
       (.I0(s[35]),
        .I1(s[41]),
        .I2(s[33]),
        .I3(s[34]),
        .O(\x_reg[4]_i_38_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[4]_i_39 
       (.I0(s[30]),
        .I1(s[31]),
        .I2(s[53]),
        .I3(s[47]),
        .O(\x_reg[4]_i_39_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[4]_i_4 
       (.I0(\x_reg[4]_i_13_n_0 ),
        .I1(\x_reg[4]_i_14_n_0 ),
        .I2(\x_reg[4]_i_15_n_0 ),
        .I3(\x_reg[4]_i_16_n_0 ),
        .I4(\x_reg[4]_i_17_n_0 ),
        .I5(\x_reg[4]_i_18_n_0 ),
        .O(x_ranked_8));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[4]_i_40 
       (.I0(s[59]),
        .I1(s[61]),
        .O(\x_reg[4]_i_40_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[4]_i_41 
       (.I0(s[48]),
        .I1(s[49]),
        .I2(s[43]),
        .I3(s[50]),
        .O(\x_reg[4]_i_41_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[4]_i_42 
       (.I0(s[42]),
        .I1(s[48]),
        .I2(s[49]),
        .I3(s[43]),
        .O(\x_reg[4]_i_42_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[4]_i_5 
       (.I0(\x_reg[4]_i_19_n_0 ),
        .I1(s[63]),
        .I2(s[44]),
        .I3(\x_reg[4]_i_20_n_0 ),
        .I4(\x_reg[4]_i_11_n_0 ),
        .I5(\x_reg[4]_i_21_n_0 ),
        .O(x_ranked_5));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[4]_i_6 
       (.I0(\x_reg[4]_i_22_n_0 ),
        .I1(\x_reg[4]_i_12_n_0 ),
        .I2(\x_reg[4]_i_23_n_0 ),
        .I3(s[46]),
        .I4(\x_reg[4]_i_10_n_0 ),
        .I5(\x_reg[4]_i_24_n_0 ),
        .O(x_ranked_9));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[4]_i_7 
       (.I0(s[36]),
        .I1(\x_reg[4]_i_25_n_0 ),
        .I2(\x_reg[4]_i_26_n_0 ),
        .I3(\x_reg[4]_i_11_n_0 ),
        .I4(\x_reg[4]_i_9_n_0 ),
        .I5(\x_reg[4]_i_27_n_0 ),
        .O(x_ranked_4));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[4]_i_8 
       (.I0(\x_reg[4]_i_19_n_0 ),
        .I1(s[63]),
        .I2(s[25]),
        .I3(\x_reg[4]_i_20_n_0 ),
        .I4(\x_reg[4]_i_11_n_0 ),
        .I5(\x_reg[4]_i_21_n_0 ),
        .O(x_ranked_6));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[4]_i_9 
       (.I0(\x_reg[4]_i_28_n_0 ),
        .I1(\x_reg[63]_i_29_n_0 ),
        .I2(\x_reg[4]_i_29_n_0 ),
        .I3(s[59]),
        .I4(s[54]),
        .I5(\x_reg[4]_i_30_n_0 ),
        .O(\x_reg[4]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[50]_i_1 
       (.I0(a[50]),
        .I1(\x_reg[50]_i_2_n_0 ),
        .I2(\x_reg[50]_i_3_n_0 ),
        .I3(\x_reg[50]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[50]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[50]_i_10 
       (.I0(s[27]),
        .I1(s[44]),
        .O(\x_reg[50]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[50]_i_2 
       (.I0(x_nl1_45),
        .I1(x_nl1_46683_out),
        .I2(x_nl1_47699_out),
        .I3(x_nl1_49),
        .I4(x_nl1_48713_out),
        .O(\x_reg[50]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h666696663CCC3CCC)) 
    \x_reg[50]_i_3 
       (.I0(x_nl1_48713_out),
        .I1(p_1_in674_in),
        .I2(x_nl1_49),
        .I3(x_nl1_46683_out),
        .I4(x_nl1_47699_out),
        .I5(x_nl1_45),
        .O(\x_reg[50]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[50]_i_4 
       (.I0(x_nl1_47699_out),
        .I1(x_nl1_49),
        .I2(x_nl1_50740_out),
        .I3(x_nl1_48713_out),
        .O(\x_reg[50]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCD0BA6A932F45956)) 
    \x_reg[50]_i_5 
       (.I0(x_ranked_48),
        .I1(x_ranked_47),
        .I2(x_ranked_50),
        .I3(x_ranked_49),
        .I4(x_ranked_46),
        .I5(x_ranked_45),
        .O(x_nl1_45));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[50]_i_6 
       (.I0(\x_reg[63]_i_41_n_0 ),
        .I1(\x_reg[50]_i_7_n_0 ),
        .I2(\x_reg[63]_i_29_n_0 ),
        .I3(\x_reg[50]_i_8_n_0 ),
        .I4(\x_reg[50]_i_9_n_0 ),
        .I5(\x_reg[63]_i_40_n_0 ),
        .O(x_ranked_45));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[50]_i_7 
       (.I0(\x_reg[50]_i_10_n_0 ),
        .I1(s[25]),
        .I2(s[46]),
        .I3(s[45]),
        .I4(s[26]),
        .I5(\x_reg[48]_i_7_n_0 ),
        .O(\x_reg[50]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[50]_i_8 
       (.I0(s[30]),
        .I1(s[47]),
        .I2(s[21]),
        .I3(s[14]),
        .I4(s[31]),
        .I5(s[15]),
        .O(\x_reg[50]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[50]_i_9 
       (.I0(\x_reg[60]_i_8_n_0 ),
        .I1(\x_reg[4]_i_42_n_0 ),
        .I2(s[40]),
        .I3(s[41]),
        .I4(s[20]),
        .O(\x_reg[50]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[51]_i_1 
       (.I0(a[51]),
        .I1(\x_reg[51]_i_2_n_0 ),
        .I2(\x_reg[51]_i_3_n_0 ),
        .I3(\x_reg[51]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[51]));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[51]_i_10 
       (.I0(s[21]),
        .I1(s[47]),
        .I2(s[30]),
        .O(\x_reg[51]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[51]_i_11 
       (.I0(s[16]),
        .I1(s[40]),
        .I2(s[28]),
        .I3(s[29]),
        .I4(s[17]),
        .O(\x_reg[51]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[51]_i_2 
       (.I0(x_nl1_46683_out),
        .I1(x_nl1_47699_out),
        .I2(x_nl1_48713_out),
        .I3(x_nl1_50740_out),
        .I4(x_nl1_49),
        .O(\x_reg[51]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h666696663CCC3CCC)) 
    \x_reg[51]_i_3 
       (.I0(x_nl1_49),
        .I1(p_1_in690_in),
        .I2(x_nl1_50740_out),
        .I3(x_nl1_47699_out),
        .I4(x_nl1_48713_out),
        .I5(x_nl1_46683_out),
        .O(\x_reg[51]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[51]_i_4 
       (.I0(x_nl1_48713_out),
        .I1(x_nl1_50740_out),
        .I2(x_nl1_51756_out),
        .I3(x_nl1_49),
        .O(\x_reg[51]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCD0BA6A932F45956)) 
    \x_reg[51]_i_5 
       (.I0(x_ranked_49),
        .I1(x_ranked_48),
        .I2(x_ranked_51),
        .I3(x_ranked_50),
        .I4(x_ranked_47),
        .I5(x_ranked_46),
        .O(x_nl1_46683_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[51]_i_6 
       (.I0(s[41]),
        .I1(s[18]),
        .I2(s[19]),
        .I3(\x_reg[63]_i_21_n_0 ),
        .I4(\x_reg[51]_i_7_n_0 ),
        .I5(\x_reg[51]_i_8_n_0 ),
        .O(x_ranked_46));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[51]_i_7 
       (.I0(\x_reg[51]_i_9_n_0 ),
        .I1(s[39]),
        .I2(s[48]),
        .I3(s[37]),
        .I4(s[38]),
        .O(\x_reg[51]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[51]_i_8 
       (.I0(\x_reg[50]_i_7_n_0 ),
        .I1(\x_reg[51]_i_10_n_0 ),
        .I2(\x_reg[51]_i_11_n_0 ),
        .I3(\x_reg[63]_i_35_n_0 ),
        .I4(\x_reg[32]_i_7_n_0 ),
        .I5(\x_reg[60]_i_6_n_0 ),
        .O(\x_reg[51]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[51]_i_9 
       (.I0(s[34]),
        .I1(s[33]),
        .I2(s[36]),
        .I3(s[35]),
        .O(\x_reg[51]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[52]_i_1 
       (.I0(a[52]),
        .I1(\x_reg[52]_i_2_n_0 ),
        .I2(\x_reg[52]_i_3_n_0 ),
        .I3(\x_reg[52]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[52]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[52]_i_10 
       (.I0(s[45]),
        .I1(s[47]),
        .I2(s[23]),
        .I3(s[22]),
        .O(\x_reg[52]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[52]_i_2 
       (.I0(x_nl1_47699_out),
        .I1(x_nl1_48713_out),
        .I2(x_nl1_49),
        .I3(x_nl1_51756_out),
        .I4(x_nl1_50740_out),
        .O(\x_reg[52]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h55956A6AAA6A6A6A)) 
    \x_reg[52]_i_3 
       (.I0(p_1_in704_in),
        .I1(x_nl1_48713_out),
        .I2(x_nl1_51756_out),
        .I3(x_nl1_49),
        .I4(x_nl1_47699_out),
        .I5(x_nl1_50740_out),
        .O(\x_reg[52]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[52]_i_4 
       (.I0(x_nl1_49),
        .I1(x_nl1_51756_out),
        .I2(x_nl1_52),
        .I3(x_nl1_50740_out),
        .O(\x_reg[52]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hA0CCBD695F334296)) 
    \x_reg[52]_i_5 
       (.I0(x_ranked_49),
        .I1(x_ranked_50),
        .I2(x_ranked_51),
        .I3(x_ranked_48),
        .I4(x_ranked_52),
        .I5(x_ranked_47),
        .O(x_nl1_47699_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[52]_i_6 
       (.I0(s[27]),
        .I1(s[44]),
        .I2(s[26]),
        .I3(\x_reg[63]_i_40_n_0 ),
        .I4(\x_reg[52]_i_7_n_0 ),
        .I5(\x_reg[52]_i_8_n_0 ),
        .O(x_ranked_47));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[52]_i_7 
       (.I0(\x_reg[60]_i_8_n_0 ),
        .I1(s[42]),
        .I2(s[21]),
        .I3(s[43]),
        .I4(s[30]),
        .I5(\x_reg[52]_i_9_n_0 ),
        .O(\x_reg[52]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[52]_i_8 
       (.I0(\x_reg[52]_i_10_n_0 ),
        .I1(\x_reg[60]_i_6_n_0 ),
        .I2(\x_reg[4]_i_37_n_0 ),
        .I3(s[25]),
        .I4(s[29]),
        .I5(\x_reg[63]_i_41_n_0 ),
        .O(\x_reg[52]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[52]_i_9 
       (.I0(s[40]),
        .I1(s[41]),
        .I2(s[20]),
        .O(\x_reg[52]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[53]_i_1 
       (.I0(a[53]),
        .I1(\x_reg[53]_i_2_n_0 ),
        .I2(\x_reg[53]_i_3_n_0 ),
        .I3(\x_reg[53]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[53]));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[53]_i_2 
       (.I0(x_nl1_48713_out),
        .I1(x_nl1_49),
        .I2(x_nl1_50740_out),
        .I3(x_nl1_52),
        .I4(x_nl1_51756_out),
        .O(\x_reg[53]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h55956A6AAA6A6A6A)) 
    \x_reg[53]_i_3 
       (.I0(p_1_in718_in),
        .I1(x_nl1_49),
        .I2(x_nl1_52),
        .I3(x_nl1_50740_out),
        .I4(x_nl1_48713_out),
        .I5(x_nl1_51756_out),
        .O(\x_reg[53]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[53]_i_4 
       (.I0(x_nl1_50740_out),
        .I1(x_nl1_52),
        .I2(x_nl1_53783_out),
        .I3(x_nl1_51756_out),
        .O(\x_reg[53]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hA0CCBD695F334296)) 
    \x_reg[53]_i_5 
       (.I0(x_ranked_50),
        .I1(x_ranked_51),
        .I2(x_ranked_52),
        .I3(x_ranked_49),
        .I4(x_ranked_53),
        .I5(x_ranked_48),
        .O(x_nl1_48713_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[53]_i_6 
       (.I0(\x_reg[63]_i_25_n_0 ),
        .I1(\x_reg[53]_i_7_n_0 ),
        .I2(s[27]),
        .I3(s[46]),
        .I4(\x_reg[63]_i_30_n_0 ),
        .I5(\x_reg[54]_i_7_n_0 ),
        .O(x_ranked_48));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[53]_i_7 
       (.I0(s[29]),
        .I1(s[28]),
        .I2(s[15]),
        .I3(s[31]),
        .O(\x_reg[53]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[54]_i_1 
       (.I0(a[54]),
        .I1(\x_reg[54]_i_2_n_0 ),
        .I2(\x_reg[54]_i_3_n_0 ),
        .I3(\x_reg[54]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[54]));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[54]_i_2 
       (.I0(x_nl1_49),
        .I1(x_nl1_50740_out),
        .I2(x_nl1_51756_out),
        .I3(x_nl1_53783_out),
        .I4(x_nl1_52),
        .O(\x_reg[54]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h666696663CCC3CCC)) 
    \x_reg[54]_i_3 
       (.I0(x_nl1_52),
        .I1(p_1_in731_in),
        .I2(x_nl1_53783_out),
        .I3(x_nl1_50740_out),
        .I4(x_nl1_51756_out),
        .I5(x_nl1_49),
        .O(\x_reg[54]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[54]_i_4 
       (.I0(x_nl1_51756_out),
        .I1(x_nl1_53783_out),
        .I2(x_nl1_54),
        .I3(x_nl1_52),
        .O(\x_reg[54]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCD0BA6A932F45956)) 
    \x_reg[54]_i_5 
       (.I0(x_ranked_52),
        .I1(x_ranked_51),
        .I2(x_ranked_54),
        .I3(x_ranked_53),
        .I4(x_ranked_50),
        .I5(x_ranked_49),
        .O(x_nl1_49));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[54]_i_6 
       (.I0(\x_reg[63]_i_25_n_0 ),
        .I1(s[31]),
        .I2(s[15]),
        .I3(\x_reg[63]_i_20_n_0 ),
        .I4(\x_reg[63]_i_30_n_0 ),
        .I5(\x_reg[54]_i_7_n_0 ),
        .O(x_ranked_49));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[54]_i_7 
       (.I0(\x_reg[48]_i_8_n_0 ),
        .I1(\x_reg[56]_i_9_n_0 ),
        .I2(s[45]),
        .I3(s[22]),
        .I4(s[44]),
        .I5(\x_reg[57]_i_12_n_0 ),
        .O(\x_reg[54]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[55]_i_1 
       (.I0(a[55]),
        .I1(\x_reg[55]_i_2_n_0 ),
        .I2(\x_reg[55]_i_3_n_0 ),
        .I3(\x_reg[55]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[55]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[55]_i_10 
       (.I0(\x_reg[63]_i_45_n_0 ),
        .I1(s[37]),
        .I2(s[38]),
        .I3(s[35]),
        .I4(s[36]),
        .O(\x_reg[55]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[55]_i_11 
       (.I0(s[10]),
        .I1(s[11]),
        .I2(s[8]),
        .I3(s[9]),
        .O(\x_reg[55]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[55]_i_12 
       (.I0(s[39]),
        .I1(s[18]),
        .I2(s[19]),
        .I3(s[17]),
        .I4(s[16]),
        .I5(s[24]),
        .O(\x_reg[55]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[55]_i_13 
       (.I0(s[26]),
        .I1(s[25]),
        .O(\x_reg[55]_i_13_n_0 ));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[55]_i_2 
       (.I0(x_nl1_50740_out),
        .I1(x_nl1_51756_out),
        .I2(x_nl1_52),
        .I3(x_nl1_54),
        .I4(x_nl1_53783_out),
        .O(\x_reg[55]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h55956A6AAA6A6A6A)) 
    \x_reg[55]_i_3 
       (.I0(p_1_in745_in),
        .I1(x_nl1_51756_out),
        .I2(x_nl1_54),
        .I3(x_nl1_52),
        .I4(x_nl1_50740_out),
        .I5(x_nl1_53783_out),
        .O(\x_reg[55]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[55]_i_4 
       (.I0(x_nl1_52),
        .I1(x_nl1_54),
        .I2(x_nl1_55),
        .I3(x_nl1_53783_out),
        .O(\x_reg[55]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCD0BA6A932F45956)) 
    \x_reg[55]_i_5 
       (.I0(x_ranked_53),
        .I1(x_ranked_52),
        .I2(x_ranked_55),
        .I3(x_ranked_54),
        .I4(x_ranked_51),
        .I5(x_ranked_50),
        .O(x_nl1_50740_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[55]_i_6 
       (.I0(\x_reg[55]_i_7_n_0 ),
        .I1(\x_reg[63]_i_20_n_0 ),
        .I2(\x_reg[63]_i_36_n_0 ),
        .I3(\x_reg[55]_i_8_n_0 ),
        .I4(\x_reg[55]_i_9_n_0 ),
        .I5(\x_reg[55]_i_10_n_0 ),
        .O(x_ranked_50));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[55]_i_7 
       (.I0(\x_reg[55]_i_11_n_0 ),
        .I1(s[5]),
        .I2(s[4]),
        .I3(s[1]),
        .I4(s[7]),
        .I5(s[6]),
        .O(\x_reg[55]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[55]_i_8 
       (.I0(\x_reg[55]_i_12_n_0 ),
        .I1(s[20]),
        .I2(s[41]),
        .I3(s[40]),
        .O(\x_reg[55]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[55]_i_9 
       (.I0(s[30]),
        .I1(s[43]),
        .I2(s[21]),
        .I3(s[42]),
        .I4(s[44]),
        .I5(\x_reg[55]_i_13_n_0 ),
        .O(\x_reg[55]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[56]_i_1 
       (.I0(a[56]),
        .I1(\x_reg[56]_i_2_n_0 ),
        .I2(\x_reg[56]_i_3_n_0 ),
        .I3(\x_reg[56]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[56]));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[56]_i_10 
       (.I0(s[41]),
        .I1(s[20]),
        .I2(s[42]),
        .O(\x_reg[56]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[56]_i_11 
       (.I0(s[18]),
        .I1(s[19]),
        .I2(s[17]),
        .I3(s[16]),
        .I4(s[24]),
        .I5(s[40]),
        .O(\x_reg[56]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[56]_i_2 
       (.I0(x_nl1_51756_out),
        .I1(x_nl1_52),
        .I2(x_nl1_53783_out),
        .I3(x_nl1_55),
        .I4(x_nl1_54),
        .O(\x_reg[56]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h666696663CCC3CCC)) 
    \x_reg[56]_i_3 
       (.I0(x_nl1_54),
        .I1(p_1_in761_in),
        .I2(x_nl1_55),
        .I3(x_nl1_52),
        .I4(x_nl1_53783_out),
        .I5(x_nl1_51756_out),
        .O(\x_reg[56]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[56]_i_4 
       (.I0(x_nl1_53783_out),
        .I1(x_nl1_55),
        .I2(x_nl1_56821_out),
        .I3(x_nl1_54),
        .O(\x_reg[56]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hA0CCBD695F334296)) 
    \x_reg[56]_i_5 
       (.I0(x_ranked_53),
        .I1(x_ranked_54),
        .I2(x_ranked_55),
        .I3(x_ranked_52),
        .I4(x_ranked_56),
        .I5(x_ranked_51),
        .O(x_nl1_51756_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[56]_i_6 
       (.I0(\x_reg[62]_i_9_n_0 ),
        .I1(\x_reg[56]_i_7_n_0 ),
        .I2(\x_reg[56]_i_8_n_0 ),
        .I3(\x_reg[56]_i_9_n_0 ),
        .I4(\x_reg[56]_i_10_n_0 ),
        .I5(\x_reg[62]_i_8_n_0 ),
        .O(x_ranked_51));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[56]_i_7 
       (.I0(s[28]),
        .I1(s[29]),
        .I2(s[27]),
        .I3(\x_reg[63]_i_17_n_0 ),
        .I4(\x_reg[48]_i_7_n_0 ),
        .I5(\x_reg[63]_i_12_n_0 ),
        .O(\x_reg[56]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[56]_i_8 
       (.I0(s[39]),
        .I1(s[38]),
        .I2(\x_reg[56]_i_11_n_0 ),
        .O(\x_reg[56]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[56]_i_9 
       (.I0(s[21]),
        .I1(s[43]),
        .I2(s[30]),
        .I3(s[25]),
        .I4(s[26]),
        .O(\x_reg[56]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[57]_i_1 
       (.I0(a[57]),
        .I1(\x_reg[57]_i_2_n_0 ),
        .I2(\x_reg[57]_i_3_n_0 ),
        .I3(\x_reg[57]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[57]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[57]_i_10 
       (.I0(s[23]),
        .I1(s[22]),
        .I2(s[15]),
        .I3(s[31]),
        .O(\x_reg[57]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[57]_i_11 
       (.I0(s[29]),
        .I1(s[25]),
        .O(\x_reg[57]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[57]_i_12 
       (.I0(\x_reg[56]_i_11_n_0 ),
        .I1(s[42]),
        .I2(s[20]),
        .I3(s[41]),
        .O(\x_reg[57]_i_12_n_0 ));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[57]_i_2 
       (.I0(x_nl1_52),
        .I1(x_nl1_53783_out),
        .I2(x_nl1_54),
        .I3(x_nl1_56821_out),
        .I4(x_nl1_55),
        .O(\x_reg[57]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h666696663CCC3CCC)) 
    \x_reg[57]_i_3 
       (.I0(x_nl1_55),
        .I1(p_1_in774_in),
        .I2(x_nl1_56821_out),
        .I3(x_nl1_53783_out),
        .I4(x_nl1_54),
        .I5(x_nl1_52),
        .O(\x_reg[57]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[57]_i_4 
       (.I0(x_nl1_54),
        .I1(x_nl1_56821_out),
        .I2(x_nl1_57837_out),
        .I3(x_nl1_55),
        .O(\x_reg[57]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hCD0BA6A932F45956)) 
    \x_reg[57]_i_5 
       (.I0(x_ranked_55),
        .I1(x_ranked_54),
        .I2(x_ranked_57),
        .I3(x_ranked_56),
        .I4(x_ranked_53),
        .I5(x_ranked_52),
        .O(x_nl1_52));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[57]_i_6 
       (.I0(\x_reg[57]_i_7_n_0 ),
        .I1(\x_reg[57]_i_8_n_0 ),
        .I2(\x_reg[57]_i_9_n_0 ),
        .I3(\x_reg[63]_i_31_n_0 ),
        .O(x_ranked_52));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[57]_i_7 
       (.I0(\x_reg[63]_i_30_n_0 ),
        .I1(s[8]),
        .I2(s[7]),
        .I3(s[10]),
        .I4(s[9]),
        .O(\x_reg[57]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[57]_i_8 
       (.I0(s[27]),
        .I1(s[28]),
        .I2(s[30]),
        .I3(s[26]),
        .I4(\x_reg[57]_i_10_n_0 ),
        .I5(\x_reg[57]_i_11_n_0 ),
        .O(\x_reg[57]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[57]_i_9 
       (.I0(s[38]),
        .I1(s[39]),
        .I2(s[36]),
        .I3(s[37]),
        .I4(\x_reg[57]_i_12_n_0 ),
        .O(\x_reg[57]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[58]_i_1 
       (.I0(a[58]),
        .I1(\x_reg[58]_i_2_n_0 ),
        .I2(\x_reg[58]_i_3_n_0 ),
        .I3(\x_reg[58]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[58]));
  LUT5 #(
    .INIT(32'h3AEEA6EE)) 
    \x_reg[58]_i_2 
       (.I0(x_nl1_53783_out),
        .I1(x_nl1_54),
        .I2(x_nl1_55),
        .I3(x_nl1_57837_out),
        .I4(x_nl1_56821_out),
        .O(\x_reg[58]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h55956A6AAA6A6A6A)) 
    \x_reg[58]_i_3 
       (.I0(p_1_in788_in),
        .I1(x_nl1_54),
        .I2(x_nl1_57837_out),
        .I3(x_nl1_55),
        .I4(x_nl1_53783_out),
        .I5(x_nl1_56821_out),
        .O(\x_reg[58]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[58]_i_4 
       (.I0(x_nl1_55),
        .I1(x_nl1_57837_out),
        .I2(x_nl1_58850_out),
        .I3(x_nl1_56821_out),
        .O(\x_reg[58]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hA0CCBD695F334296)) 
    \x_reg[58]_i_5 
       (.I0(x_ranked_55),
        .I1(x_ranked_56),
        .I2(x_ranked_57),
        .I3(x_ranked_54),
        .I4(x_ranked_58),
        .I5(x_ranked_53),
        .O(x_nl1_53783_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[58]_i_6 
       (.I0(\x_reg[58]_i_7_n_0 ),
        .I1(s[63]),
        .I2(\x_reg[63]_i_32_n_0 ),
        .I3(\x_reg[58]_i_8_n_0 ),
        .I4(\x_reg[63]_i_37_n_0 ),
        .O(x_ranked_53));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[58]_i_7 
       (.I0(\x_reg[63]_i_36_n_0 ),
        .I1(s[9]),
        .I2(s[8]),
        .I3(s[11]),
        .I4(s[10]),
        .O(\x_reg[58]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[58]_i_8 
       (.I0(s[37]),
        .I1(s[38]),
        .I2(s[35]),
        .I3(s[36]),
        .I4(\x_reg[55]_i_8_n_0 ),
        .O(\x_reg[58]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[59]_i_1 
       (.I0(a[59]),
        .I1(\x_reg[59]_i_2_n_0 ),
        .I2(\x_reg[59]_i_3_n_0 ),
        .I3(load),
        .O(p_1_in__0[59]));
  LUT6 #(
    .INIT(64'h655AA5A595A5AA5A)) 
    \x_reg[59]_i_2 
       (.I0(x_nl1_59),
        .I1(x_nl1_54),
        .I2(x_nl1_56821_out),
        .I3(x_nl1_58850_out),
        .I4(x_nl1_55),
        .I5(x_nl1_57837_out),
        .O(\x_reg[59]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h66666AA659A66AA6)) 
    \x_reg[59]_i_3 
       (.I0(p_3_in),
        .I1(x_nl1_54),
        .I2(x_nl1_57837_out),
        .I3(x_nl1_55),
        .I4(x_nl1_58850_out),
        .I5(x_nl1_56821_out),
        .O(\x_reg[59]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hA0CCBD695F334296)) 
    \x_reg[59]_i_4 
       (.I0(x_ranked_56),
        .I1(x_ranked_57),
        .I2(x_ranked_58),
        .I3(x_ranked_55),
        .I4(x_nl1_59),
        .I5(x_ranked_54),
        .O(x_nl1_54));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[59]_i_5 
       (.I0(\x_reg[63]_i_17_n_0 ),
        .I1(\x_reg[59]_i_6_n_0 ),
        .I2(\x_reg[63]_i_18_n_0 ),
        .I3(\x_reg[63]_i_20_n_0 ),
        .I4(\x_reg[59]_i_7_n_0 ),
        .I5(\x_reg[63]_i_16_n_0 ),
        .O(x_ranked_54));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[59]_i_6 
       (.I0(s[22]),
        .I1(s[21]),
        .I2(s[25]),
        .I3(s[26]),
        .I4(s[30]),
        .I5(\x_reg[63]_i_12_n_0 ),
        .O(\x_reg[59]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[59]_i_7 
       (.I0(s[36]),
        .I1(s[37]),
        .I2(s[34]),
        .I3(s[35]),
        .I4(\x_reg[56]_i_8_n_0 ),
        .O(\x_reg[59]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[5]_i_1 
       (.I0(a[5]),
        .I1(\x_reg[5]_i_2_n_0 ),
        .I2(\x_reg[5]_i_3_n_0 ),
        .I3(\x_reg[5]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[5]));
  LUT5 #(
    .INIT(32'h0FF07878)) 
    \x_reg[5]_i_2 
       (.I0(x_nl2_4),
        .I1(x_nl2_1),
        .I2(x_nl1_5),
        .I3(x_nl2_3),
        .I4(x_nl2_0),
        .O(\x_reg[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h2AAAD555D5552AAA)) 
    \x_reg[5]_i_3 
       (.I0(x_nl2_1),
        .I1(x_nl2_4),
        .I2(x_nl2_2),
        .I3(x_nl2_0),
        .I4(p_1_in35_in),
        .I5(x_nl2_3),
        .O(\x_reg[5]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h6ED5FB80)) 
    \x_reg[5]_i_4 
       (.I0(x_nl2_1),
        .I1(x_nl2_4),
        .I2(x_nl2_3),
        .I3(x_nl2_2),
        .I4(x_nl2_0),
        .O(\x_reg[5]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[60]_i_1 
       (.I0(a[60]),
        .I1(\x_reg[60]_i_2_n_0 ),
        .I2(\x_reg[60]_i_3_n_0 ),
        .I3(load),
        .O(p_1_in__0[60]));
  LUT6 #(
    .INIT(64'h655AA5A595A5AA5A)) 
    \x_reg[60]_i_2 
       (.I0(x_nl1_60851_out),
        .I1(x_nl1_55),
        .I2(x_nl1_57837_out),
        .I3(x_nl1_59),
        .I4(x_nl1_56821_out),
        .I5(x_nl1_58850_out),
        .O(\x_reg[60]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h66666AA659A66AA6)) 
    \x_reg[60]_i_3 
       (.I0(p_2_in),
        .I1(x_nl1_55),
        .I2(x_nl1_58850_out),
        .I3(x_nl1_56821_out),
        .I4(x_nl1_59),
        .I5(x_nl1_57837_out),
        .O(\x_reg[60]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hA0CCBD695F334296)) 
    \x_reg[60]_i_4 
       (.I0(x_ranked_57),
        .I1(x_ranked_58),
        .I2(x_nl1_59),
        .I3(x_ranked_56),
        .I4(x_nl1_60851_out),
        .I5(x_ranked_55),
        .O(x_nl1_55));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[60]_i_5 
       (.I0(\x_reg[60]_i_6_n_0 ),
        .I1(\x_reg[63]_i_19_n_0 ),
        .I2(\x_reg[63]_i_35_n_0 ),
        .I3(\x_reg[63]_i_20_n_0 ),
        .I4(\x_reg[60]_i_7_n_0 ),
        .I5(\x_reg[63]_i_21_n_0 ),
        .O(x_ranked_55));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[60]_i_6 
       (.I0(s[15]),
        .I1(s[31]),
        .I2(s[14]),
        .O(\x_reg[60]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[60]_i_7 
       (.I0(s[35]),
        .I1(s[36]),
        .I2(s[33]),
        .I3(s[34]),
        .I4(\x_reg[60]_i_8_n_0 ),
        .O(\x_reg[60]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[60]_i_8 
       (.I0(s[38]),
        .I1(s[37]),
        .I2(\x_reg[55]_i_12_n_0 ),
        .O(\x_reg[60]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[61]_i_1 
       (.I0(a[61]),
        .I1(\x_reg[61]_i_2_n_0 ),
        .I2(\x_reg[61]_i_3_n_0 ),
        .I3(\x_reg[61]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[61]));
  LUT5 #(
    .INIT(32'h3AA6EEEE)) 
    \x_reg[61]_i_2 
       (.I0(x_nl1_56821_out),
        .I1(x_nl1_57837_out),
        .I2(x_nl1_58850_out),
        .I3(x_nl1_59),
        .I4(x_nl1_60851_out),
        .O(\x_reg[61]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h55956A6AAA6A6A6A)) 
    \x_reg[61]_i_3 
       (.I0(p_1_in828_in),
        .I1(x_nl1_57837_out),
        .I2(x_nl1_60851_out),
        .I3(x_nl1_58850_out),
        .I4(x_nl1_56821_out),
        .I5(x_nl1_59),
        .O(\x_reg[61]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h2DD2)) 
    \x_reg[61]_i_4 
       (.I0(x_nl1_58850_out),
        .I1(x_nl1_60851_out),
        .I2(x_nl1_61852_out),
        .I3(x_nl1_59),
        .O(\x_reg[61]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hA0CCBD695F334296)) 
    \x_reg[61]_i_5 
       (.I0(x_ranked_58),
        .I1(x_nl1_59),
        .I2(x_nl1_60851_out),
        .I3(x_ranked_57),
        .I4(x_nl1_61852_out),
        .I5(x_ranked_56),
        .O(x_nl1_56821_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[61]_i_6 
       (.I0(\x_reg[63]_i_11_n_0 ),
        .I1(\x_reg[63]_i_36_n_0 ),
        .I2(s[18]),
        .I3(s[17]),
        .I4(s[16]),
        .I5(\x_reg[61]_i_7_n_0 ),
        .O(x_ranked_56));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[61]_i_7 
       (.I0(\x_reg[55]_i_7_n_0 ),
        .I1(\x_reg[55]_i_10_n_0 ),
        .O(\x_reg[61]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[62]_i_1 
       (.I0(a[62]),
        .I1(\x_reg[62]_i_2_n_0 ),
        .I2(\x_reg[62]_i_3_n_0 ),
        .I3(load),
        .O(p_1_in__0[62]));
  LUT6 #(
    .INIT(64'h450AEA55BAF515AA)) 
    \x_reg[62]_i_2 
       (.I0(x_nl1_59),
        .I1(x_nl1_57837_out),
        .I2(x_nl1_61852_out),
        .I3(x_nl1_58850_out),
        .I4(x_nl1_60851_out),
        .I5(x_nl1_62),
        .O(\x_reg[62]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0FC387B478B478B4)) 
    \x_reg[62]_i_3 
       (.I0(x_nl1_60851_out),
        .I1(x_nl1_57837_out),
        .I2(p_0_in),
        .I3(x_nl1_58850_out),
        .I4(x_nl1_59),
        .I5(x_nl1_61852_out),
        .O(\x_reg[62]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hA0CCBD695F334296)) 
    \x_reg[62]_i_4 
       (.I0(x_nl1_59),
        .I1(x_nl1_60851_out),
        .I2(x_nl1_61852_out),
        .I3(x_ranked_58),
        .I4(x_nl1_62),
        .I5(x_ranked_57),
        .O(x_nl1_57837_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[62]_i_5 
       (.I0(\x_reg[62]_i_6_n_0 ),
        .I1(\x_reg[62]_i_7_n_0 ),
        .I2(s[16]),
        .I3(\x_reg[63]_i_32_n_0 ),
        .I4(\x_reg[62]_i_8_n_0 ),
        .I5(\x_reg[62]_i_9_n_0 ),
        .O(x_ranked_57));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[62]_i_6 
       (.I0(s[24]),
        .I1(s[20]),
        .I2(s[18]),
        .I3(s[19]),
        .O(\x_reg[62]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[62]_i_7 
       (.I0(s[31]),
        .I1(s[15]),
        .I2(s[17]),
        .I3(s[13]),
        .I4(s[14]),
        .O(\x_reg[62]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[62]_i_8 
       (.I0(\x_reg[63]_i_33_n_0 ),
        .I1(s[36]),
        .I2(s[37]),
        .I3(s[34]),
        .I4(s[35]),
        .O(\x_reg[62]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[62]_i_9 
       (.I0(\x_reg[63]_i_18_n_0 ),
        .I1(s[6]),
        .I2(s[5]),
        .I3(s[8]),
        .I4(s[7]),
        .O(\x_reg[62]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \x_reg[63]_i_1 
       (.I0(en),
        .I1(load),
        .O(\x_reg[63]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBD8A4275360DC9F2)) 
    \x_reg[63]_i_10 
       (.I0(x_nl1_62),
        .I1(x_nl1_59),
        .I2(x_nl1_63853_out),
        .I3(x_nl1_61852_out),
        .I4(x_ranked_58),
        .I5(x_nl1_60851_out),
        .O(x_nl1_58850_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_11 
       (.I0(\x_reg[63]_i_28_n_0 ),
        .I1(s[27]),
        .I2(s[23]),
        .I3(\x_reg[63]_i_29_n_0 ),
        .I4(s[24]),
        .I5(s[20]),
        .O(\x_reg[63]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[63]_i_12 
       (.I0(s[31]),
        .I1(s[15]),
        .O(\x_reg[63]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[63]_i_13 
       (.I0(s[19]),
        .I1(s[18]),
        .O(\x_reg[63]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_14 
       (.I0(s[9]),
        .I1(s[10]),
        .I2(s[7]),
        .I3(s[8]),
        .I4(\x_reg[63]_i_30_n_0 ),
        .I5(\x_reg[63]_i_31_n_0 ),
        .O(\x_reg[63]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_15 
       (.I0(\x_reg[63]_i_32_n_0 ),
        .I1(s[16]),
        .I2(s[19]),
        .I3(s[18]),
        .I4(s[20]),
        .I5(s[24]),
        .O(\x_reg[63]_i_15_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[63]_i_16 
       (.I0(s[6]),
        .I1(s[5]),
        .I2(s[8]),
        .I3(s[7]),
        .I4(\x_reg[63]_i_33_n_0 ),
        .O(\x_reg[63]_i_16_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[63]_i_17 
       (.I0(s[14]),
        .I1(s[13]),
        .O(\x_reg[63]_i_17_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[63]_i_18 
       (.I0(s[11]),
        .I1(s[12]),
        .I2(s[9]),
        .I3(s[10]),
        .O(\x_reg[63]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_19 
       (.I0(s[22]),
        .I1(s[21]),
        .I2(s[25]),
        .I3(s[26]),
        .I4(s[30]),
        .I5(s[20]),
        .O(\x_reg[63]_i_19_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[63]_i_2 
       (.I0(a[63]),
        .I1(\x_reg[63]_i_3_n_0 ),
        .I2(\x_reg[63]_i_4_n_0 ),
        .I3(load),
        .O(p_1_in__0[63]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[63]_i_20 
       (.I0(s[27]),
        .I1(s[23]),
        .I2(s[29]),
        .I3(s[28]),
        .O(\x_reg[63]_i_20_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[63]_i_21 
       (.I0(s[7]),
        .I1(s[6]),
        .I2(s[9]),
        .I3(s[8]),
        .I4(\x_reg[63]_i_34_n_0 ),
        .O(\x_reg[63]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_22 
       (.I0(s[15]),
        .I1(s[31]),
        .I2(s[14]),
        .I3(s[18]),
        .I4(s[17]),
        .I5(\x_reg[63]_i_35_n_0 ),
        .O(\x_reg[63]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_23 
       (.I0(s[16]),
        .I1(\x_reg[63]_i_28_n_0 ),
        .I2(s[27]),
        .I3(s[23]),
        .I4(s[29]),
        .I5(s[28]),
        .O(\x_reg[63]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_24 
       (.I0(s[10]),
        .I1(s[11]),
        .I2(s[8]),
        .I3(s[9]),
        .I4(\x_reg[63]_i_36_n_0 ),
        .I5(\x_reg[63]_i_37_n_0 ),
        .O(\x_reg[63]_i_24_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_25 
       (.I0(\x_reg[63]_i_38_n_0 ),
        .I1(s[4]),
        .I2(s[1]),
        .I3(s[0]),
        .I4(s[6]),
        .I5(s[5]),
        .O(\x_reg[63]_i_25_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_26 
       (.I0(s[17]),
        .I1(s[15]),
        .I2(s[31]),
        .I3(s[19]),
        .I4(s[18]),
        .I5(\x_reg[63]_i_30_n_0 ),
        .O(\x_reg[63]_i_26_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[63]_i_27 
       (.I0(\x_reg[63]_i_39_n_0 ),
        .I1(s[16]),
        .I2(\x_reg[63]_i_40_n_0 ),
        .I3(\x_reg[63]_i_41_n_0 ),
        .O(x_ranked_58));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[63]_i_28 
       (.I0(s[30]),
        .I1(s[26]),
        .I2(s[25]),
        .I3(s[21]),
        .I4(s[22]),
        .O(\x_reg[63]_i_28_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[63]_i_29 
       (.I0(s[28]),
        .I1(s[29]),
        .O(\x_reg[63]_i_29_n_0 ));
  LUT5 #(
    .INIT(32'h78691E96)) 
    \x_reg[63]_i_3 
       (.I0(x_nl1_59),
        .I1(x_nl1_61852_out),
        .I2(p_1_in),
        .I3(x_nl1_62),
        .I4(x_nl1_60851_out),
        .O(\x_reg[63]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[63]_i_30 
       (.I0(s[13]),
        .I1(s[14]),
        .I2(s[11]),
        .I3(s[12]),
        .O(\x_reg[63]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_31 
       (.I0(s[4]),
        .I1(s[1]),
        .I2(s[0]),
        .I3(s[6]),
        .I4(s[5]),
        .I5(\x_reg[63]_i_42_n_0 ),
        .O(\x_reg[63]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_32 
       (.I0(\x_reg[63]_i_20_n_0 ),
        .I1(s[22]),
        .I2(s[21]),
        .I3(s[25]),
        .I4(s[26]),
        .I5(s[30]),
        .O(\x_reg[63]_i_32_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[63]_i_33 
       (.I0(s[0]),
        .I1(s[1]),
        .I2(s[4]),
        .I3(\x_reg[63]_i_43_n_0 ),
        .O(\x_reg[63]_i_33_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[63]_i_34 
       (.I0(s[1]),
        .I1(s[4]),
        .I2(s[5]),
        .I3(\x_reg[63]_i_44_n_0 ),
        .O(\x_reg[63]_i_34_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[63]_i_35 
       (.I0(s[12]),
        .I1(s[13]),
        .I2(s[10]),
        .I3(s[11]),
        .O(\x_reg[63]_i_35_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[63]_i_36 
       (.I0(s[14]),
        .I1(s[31]),
        .I2(s[15]),
        .I3(s[12]),
        .I4(s[13]),
        .O(\x_reg[63]_i_36_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_37 
       (.I0(s[5]),
        .I1(s[4]),
        .I2(s[1]),
        .I3(s[7]),
        .I4(s[6]),
        .I5(\x_reg[63]_i_45_n_0 ),
        .O(\x_reg[63]_i_37_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[63]_i_38 
       (.I0(s[9]),
        .I1(s[10]),
        .I2(s[7]),
        .I3(s[8]),
        .O(\x_reg[63]_i_38_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_39 
       (.I0(\x_reg[63]_i_19_n_0 ),
        .I1(s[17]),
        .I2(\x_reg[63]_i_20_n_0 ),
        .I3(\x_reg[60]_i_6_n_0 ),
        .I4(s[24]),
        .I5(s[19]),
        .O(\x_reg[63]_i_39_n_0 ));
  LUT6 #(
    .INIT(64'h555A6A9A659A6A9A)) 
    \x_reg[63]_i_4 
       (.I0(x_nl1_63853_out),
        .I1(x_nl1_61852_out),
        .I2(x_nl1_58850_out),
        .I3(x_nl1_59),
        .I4(x_nl1_62),
        .I5(x_nl1_60851_out),
        .O(\x_reg[63]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[63]_i_40 
       (.I0(\x_reg[63]_i_34_n_0 ),
        .I1(s[35]),
        .I2(s[36]),
        .I3(s[33]),
        .I4(s[34]),
        .O(\x_reg[63]_i_40_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[63]_i_41 
       (.I0(\x_reg[63]_i_35_n_0 ),
        .I1(s[7]),
        .I2(s[6]),
        .I3(s[9]),
        .I4(s[8]),
        .O(\x_reg[63]_i_41_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_42 
       (.I0(s[33]),
        .I1(s[32]),
        .I2(s[3]),
        .I3(s[2]),
        .I4(s[35]),
        .I5(s[34]),
        .O(\x_reg[63]_i_42_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[63]_i_43 
       (.I0(s[2]),
        .I1(s[3]),
        .I2(s[32]),
        .I3(s[33]),
        .O(\x_reg[63]_i_43_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[63]_i_44 
       (.I0(s[0]),
        .I1(s[2]),
        .I2(s[3]),
        .I3(s[32]),
        .O(\x_reg[63]_i_44_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_45 
       (.I0(s[32]),
        .I1(s[3]),
        .I2(s[2]),
        .I3(s[0]),
        .I4(s[34]),
        .I5(s[33]),
        .O(\x_reg[63]_i_45_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_5 
       (.I0(\x_reg[63]_i_11_n_0 ),
        .I1(s[17]),
        .I2(\x_reg[63]_i_12_n_0 ),
        .I3(\x_reg[63]_i_13_n_0 ),
        .I4(s[16]),
        .I5(\x_reg[63]_i_14_n_0 ),
        .O(x_nl1_59));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_6 
       (.I0(\x_reg[63]_i_15_n_0 ),
        .I1(\x_reg[63]_i_16_n_0 ),
        .I2(\x_reg[63]_i_17_n_0 ),
        .I3(s[17]),
        .I4(\x_reg[63]_i_12_n_0 ),
        .I5(\x_reg[63]_i_18_n_0 ),
        .O(x_nl1_61852_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_7 
       (.I0(\x_reg[63]_i_19_n_0 ),
        .I1(s[19]),
        .I2(s[24]),
        .I3(\x_reg[63]_i_20_n_0 ),
        .I4(\x_reg[63]_i_21_n_0 ),
        .I5(\x_reg[63]_i_22_n_0 ),
        .O(x_nl1_62));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_8 
       (.I0(s[24]),
        .I1(s[20]),
        .I2(s[18]),
        .I3(s[19]),
        .I4(\x_reg[63]_i_23_n_0 ),
        .I5(\x_reg[63]_i_24_n_0 ),
        .O(x_nl1_60851_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_9 
       (.I0(\x_reg[63]_i_11_n_0 ),
        .I1(s[2]),
        .I2(s[16]),
        .I3(s[3]),
        .I4(\x_reg[63]_i_25_n_0 ),
        .I5(\x_reg[63]_i_26_n_0 ),
        .O(x_nl1_63853_out));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[6]_i_1 
       (.I0(a[6]),
        .I1(\x_reg[6]_i_2_n_0 ),
        .I2(\x_reg[6]_i_3_n_0 ),
        .I3(\x_reg[6]_i_4_n_0 ),
        .I4(load),
        .O(p_1_in__0[6]));
  LUT5 #(
    .INIT(32'h66669666)) 
    \x_reg[6]_i_2 
       (.I0(p_1_in49_in),
        .I1(x_nl1_6),
        .I2(x_nl2_2),
        .I3(x_nl1_5),
        .I4(x_nl2_1),
        .O(\x_reg[6]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h4B443CCC)) 
    \x_reg[6]_i_3 
       (.I0(x_nl1_5),
        .I1(x_nl2_3),
        .I2(x_nl2_2),
        .I3(x_nl2_1),
        .I4(x_nl2_4),
        .O(\x_reg[6]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h75991666)) 
    \x_reg[6]_i_4 
       (.I0(x_nl2_1),
        .I1(x_nl2_4),
        .I2(x_nl2_3),
        .I3(x_nl1_5),
        .I4(x_nl2_2),
        .O(\x_reg[6]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[7]_i_1 
       (.I0(a[7]),
        .I1(\x_reg[7]_i_2_n_0 ),
        .I2(\x_reg[7]_i_3_n_0 ),
        .I3(load),
        .O(p_1_in__0[7]));
  LUT6 #(
    .INIT(64'h2878D787E7771888)) 
    \x_reg[7]_i_2 
       (.I0(x_nl1_5),
        .I1(x_nl2_2),
        .I2(x_nl1_6),
        .I3(x_nl2_3),
        .I4(x_nl1_7),
        .I5(x_nl2_4),
        .O(\x_reg[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6CCCC333C9996666)) 
    \x_reg[7]_i_3 
       (.I0(x_nl2_2),
        .I1(p_1_in62_in),
        .I2(x_nl2_4),
        .I3(x_nl1_6),
        .I4(x_nl1_5),
        .I5(x_nl2_3),
        .O(\x_reg[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[8]_i_1 
       (.I0(a[8]),
        .I1(\x_reg[8]_i_2_n_0 ),
        .I2(\x_reg[8]_i_3_n_0 ),
        .I3(\x_reg[8]_i_4_n_0 ),
        .I4(\x_reg[8]_i_5_n_0 ),
        .I5(load),
        .O(p_1_in__0[8]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[8]_i_2 
       (.I0(x_nl1_8),
        .I1(x_nl1_6),
        .O(\x_reg[8]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \x_reg[8]_i_3 
       (.I0(p_1_in75_in),
        .I1(x_nl2_3),
        .I2(x_nl1_5),
        .I3(x_nl1_7),
        .I4(x_nl2_4),
        .O(\x_reg[8]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h3408)) 
    \x_reg[8]_i_4 
       (.I0(x_nl1_7),
        .I1(x_nl2_4),
        .I2(x_nl1_6),
        .I3(x_nl2_3),
        .O(\x_reg[8]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h4FA5EA5A)) 
    \x_reg[8]_i_5 
       (.I0(x_nl2_3),
        .I1(x_nl1_6),
        .I2(x_nl1_5),
        .I3(x_nl1_7),
        .I4(x_nl2_4),
        .O(\x_reg[8]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[9]_i_1 
       (.I0(a[9]),
        .I1(\x_reg[9]_i_2_n_0 ),
        .I2(\x_reg[9]_i_3_n_0 ),
        .I3(load),
        .O(p_1_in__0[9]));
  LUT6 #(
    .INIT(64'h3FA5F369C05A0C96)) 
    \x_reg[9]_i_2 
       (.I0(x_nl1_5),
        .I1(x_nl1_7),
        .I2(x_nl1_6),
        .I3(x_nl1_8),
        .I4(x_nl2_4),
        .I5(p_1_in89_in),
        .O(\x_reg[9]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h39CC9C3C96CC3C3C)) 
    \x_reg[9]_i_3 
       (.I0(x_nl1_7),
        .I1(x_nl1_9),
        .I2(x_nl2_4),
        .I3(x_nl1_8),
        .I4(x_nl1_5),
        .I5(x_nl1_6),
        .O(\x_reg[9]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[0] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[0]),
        .Q(s[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[10] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[10]),
        .Q(s[10]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[11] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[11]),
        .Q(s[11]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[12] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[12]),
        .Q(s[12]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[13] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[13]),
        .Q(s[13]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[14] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[14]),
        .Q(s[14]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[15] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[15]),
        .Q(s[15]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[16] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[16]),
        .Q(s[16]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[17] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[17]),
        .Q(s[17]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[18] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[18]),
        .Q(s[18]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[19] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[19]),
        .Q(s[19]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[1] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[1]),
        .Q(s[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[20] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[20]),
        .Q(s[20]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[21] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[21]),
        .Q(s[21]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[22] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[22]),
        .Q(s[22]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[23] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[23]),
        .Q(s[23]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[24] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[24]),
        .Q(s[24]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[25] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[25]),
        .Q(s[25]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[26] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[26]),
        .Q(s[26]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[27] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[27]),
        .Q(s[27]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[28] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[28]),
        .Q(s[28]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[29] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[29]),
        .Q(s[29]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[2] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[2]),
        .Q(s[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[30] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[30]),
        .Q(s[30]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[31] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[31]),
        .Q(s[31]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[32] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[32]),
        .Q(s[32]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[33] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[33]),
        .Q(s[33]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[34] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[34]),
        .Q(s[34]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[35] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[35]),
        .Q(s[35]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[36] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[36]),
        .Q(s[36]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[37] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[37]),
        .Q(s[37]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[38] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[38]),
        .Q(s[38]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[39] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[39]),
        .Q(s[39]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[3] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[3]),
        .Q(s[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[40] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[40]),
        .Q(s[40]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[41] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[41]),
        .Q(s[41]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[42] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[42]),
        .Q(s[42]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[43] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[43]),
        .Q(s[43]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[44] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[44]),
        .Q(s[44]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[45] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[45]),
        .Q(s[45]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[46] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[46]),
        .Q(s[46]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[47] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[47]),
        .Q(s[47]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[48] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[48]),
        .Q(s[48]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[49] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[49]),
        .Q(s[49]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[4] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[4]),
        .Q(s[4]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[50] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[50]),
        .Q(s[50]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[51] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[51]),
        .Q(s[51]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[52] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[52]),
        .Q(s[52]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[53] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[53]),
        .Q(s[53]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[54] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[54]),
        .Q(s[54]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[55] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[55]),
        .Q(s[55]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[56] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[56]),
        .Q(s[56]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[57] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[57]),
        .Q(s[57]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[58] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[58]),
        .Q(s[58]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[59] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[59]),
        .Q(s[59]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[5] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[5]),
        .Q(s[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[60] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[60]),
        .Q(s[60]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[61] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[61]),
        .Q(s[61]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[62] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[62]),
        .Q(s[62]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[63] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[63]),
        .Q(s[63]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[6] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[6]),
        .Q(s[6]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[7] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[7]),
        .Q(s[7]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[8] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[8]),
        .Q(s[8]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[9] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in__0[9]),
        .Q(s[9]),
        .R(rst));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
