// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Thu Aug 13 14:11:10 2026
// Host        : arthur-Precision-5820-Tower-X-Series running 64-bit Ubuntu 22.04.5 LTS
// Command     : write_verilog -force -mode timesim -rename_top xormap_post -sdf_anno true -sdf_file
//               /home/arthur/xormapverilog/results/proposals/vivado_route/k64_filter/post_timesim.sdf
//               /home/arthur/xormapverilog/results/proposals/vivado_route/k64_filter/post_timesim.v
// Design      : Ben_xormap_64_filter
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7z007sclg225-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* ECO_CHECKSUM = "b521b2e5" *) 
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

  wire I0;
  wire I1;
  wire I2;
  wire I3;
  wire I4;
  wire I40_in;
  wire I410_in;
  wire I411_in;
  wire I412_in;
  wire I413_in;
  wire I414_in;
  wire I415_in;
  wire I416_in;
  wire I417_in;
  wire I418_in;
  wire I419_in;
  wire I41_in;
  wire I420_in;
  wire I421_in;
  wire I422_in;
  wire I423_in;
  wire I424_in;
  wire I425_in;
  wire I426_in;
  wire I427_in;
  wire I428_in;
  wire I429_in;
  wire I42_in;
  wire I430_in;
  wire I431_in;
  wire I432_in;
  wire I432_in32_in;
  wire I434_in;
  wire I434_in33_in;
  wire I436_in;
  wire I436_in34_in;
  wire I438_in;
  wire I438_in35_in;
  wire I438_in50_in;
  wire I43_in;
  wire I440_in;
  wire I440_in36_in;
  wire I440_in48_in;
  wire I440_in49_in;
  wire I442_in;
  wire I442_in37_in;
  wire I442_in46_in;
  wire I442_in47_in;
  wire I444_in;
  wire I444_in38_in;
  wire I444_in43_in;
  wire I444_in44_in;
  wire I446_in;
  wire I446_in39_in;
  wire I446_in41_in;
  wire I446_in42_in;
  wire I448_in;
  wire I448_in40_in;
  wire I44_in;
  wire I45_in;
  wire I46_in;
  wire I47_in;
  wire I48_in;
  wire I49_in;
  wire O;
  wire [63:0]a;
  wire clk;
  wire en;
  wire filter_lut_0_n_0;
  wire filter_lut_10_n_0;
  wire filter_lut_11_n_0;
  wire filter_lut_12_n_0;
  wire filter_lut_13_n_0;
  wire filter_lut_14_n_0;
  wire filter_lut_15_n_0;
  wire filter_lut_16_n_0;
  wire filter_lut_17_n_0;
  wire filter_lut_18_n_0;
  wire filter_lut_19_n_0;
  wire filter_lut_1_n_0;
  wire filter_lut_20_n_0;
  wire filter_lut_21_n_0;
  wire filter_lut_22_n_0;
  wire filter_lut_23_n_0;
  wire filter_lut_24_n_0;
  wire filter_lut_25_n_0;
  wire filter_lut_26_n_0;
  wire filter_lut_27_n_0;
  wire filter_lut_28_n_0;
  wire filter_lut_29_n_0;
  wire filter_lut_2_n_0;
  wire filter_lut_30_n_0;
  wire filter_lut_31_n_0;
  wire filter_lut_32_n_0;
  wire filter_lut_33_n_0;
  wire filter_lut_34_n_0;
  wire filter_lut_35_n_0;
  wire filter_lut_36_n_0;
  wire filter_lut_37_n_0;
  wire filter_lut_38_n_0;
  wire filter_lut_39_n_0;
  wire filter_lut_3_n_0;
  wire filter_lut_40_n_0;
  wire filter_lut_41_n_0;
  wire filter_lut_42_n_0;
  wire filter_lut_43_n_0;
  wire filter_lut_44_n_0;
  wire filter_lut_45_n_0;
  wire filter_lut_46_n_0;
  wire filter_lut_47_n_0;
  wire filter_lut_48_n_0;
  wire filter_lut_49_n_0;
  wire filter_lut_4_n_0;
  wire filter_lut_50_n_0;
  wire filter_lut_51_n_0;
  wire filter_lut_52_n_0;
  wire filter_lut_53_n_0;
  wire filter_lut_54_n_0;
  wire filter_lut_55_n_0;
  wire filter_lut_56_n_0;
  wire filter_lut_57_n_0;
  wire filter_lut_58_n_0;
  wire filter_lut_5_n_0;
  wire filter_lut_6_n_0;
  wire filter_lut_7_n_0;
  wire filter_lut_8_n_0;
  wire filter_lut_9_n_0;
  wire [0:0]filter_reg;
  wire load;
  wire [63:0]p_0_in;
  wire rst;
  wire [63:0]s;
  wire x_ranked_15;
  wire x_ranked_47;
  wire \x_reg[0]_i_2_n_0 ;
  wire \x_reg[0]_i_3_n_0 ;
  wire \x_reg[10]_i_2_n_0 ;
  wire \x_reg[12]_i_2_n_0 ;
  wire \x_reg[14]_i_2_n_0 ;
  wire \x_reg[16]_i_2_n_0 ;
  wire \x_reg[16]_i_3_n_0 ;
  wire \x_reg[16]_i_4_n_0 ;
  wire \x_reg[18]_i_2_n_0 ;
  wire \x_reg[19]_i_2_n_0 ;
  wire \x_reg[20]_i_2_n_0 ;
  wire \x_reg[22]_i_2_n_0 ;
  wire \x_reg[22]_i_3_n_0 ;
  wire \x_reg[22]_i_4_n_0 ;
  wire \x_reg[23]_i_2_n_0 ;
  wire \x_reg[24]_i_2_n_0 ;
  wire \x_reg[24]_i_3_n_0 ;
  wire \x_reg[24]_i_4_n_0 ;
  wire \x_reg[24]_i_5_n_0 ;
  wire \x_reg[25]_i_2_n_0 ;
  wire \x_reg[27]_i_2_n_0 ;
  wire \x_reg[28]_i_2_n_0 ;
  wire \x_reg[29]_i_2_n_0 ;
  wire \x_reg[2]_i_2_n_0 ;
  wire \x_reg[2]_i_3_n_0 ;
  wire \x_reg[30]_i_2_n_0 ;
  wire \x_reg[30]_i_3_n_0 ;
  wire \x_reg[30]_i_4_n_0 ;
  wire \x_reg[31]_i_3_n_0 ;
  wire \x_reg[32]_i_2_n_0 ;
  wire \x_reg[32]_i_3_n_0 ;
  wire \x_reg[33]_i_2_n_0 ;
  wire \x_reg[34]_i_2_n_0 ;
  wire \x_reg[36]_i_2_n_0 ;
  wire \x_reg[36]_i_3_n_0 ;
  wire \x_reg[37]_i_2_n_0 ;
  wire \x_reg[38]_i_2_n_0 ;
  wire \x_reg[38]_i_3_n_0 ;
  wire \x_reg[38]_i_4_n_0 ;
  wire \x_reg[38]_i_5_n_0 ;
  wire \x_reg[40]_i_2_n_0 ;
  wire \x_reg[41]_i_2_n_0 ;
  wire \x_reg[42]_i_2_n_0 ;
  wire \x_reg[42]_i_3_n_0 ;
  wire \x_reg[43]_i_2_n_0 ;
  wire \x_reg[44]_i_2_n_0 ;
  wire \x_reg[46]_i_2_n_0 ;
  wire \x_reg[46]_i_3_n_0 ;
  wire \x_reg[46]_i_4_n_0 ;
  wire \x_reg[46]_i_5_n_0 ;
  wire \x_reg[48]_i_2_n_0 ;
  wire \x_reg[49]_i_2_n_0 ;
  wire \x_reg[50]_i_2_n_0 ;
  wire \x_reg[50]_i_3_n_0 ;
  wire \x_reg[51]_i_2_n_0 ;
  wire \x_reg[52]_i_2_n_0 ;
  wire \x_reg[52]_i_3_n_0 ;
  wire \x_reg[54]_i_2_n_0 ;
  wire \x_reg[54]_i_3_n_0 ;
  wire \x_reg[54]_i_4_n_0 ;
  wire \x_reg[56]_i_2_n_0 ;
  wire \x_reg[58]_i_2_n_0 ;
  wire \x_reg[58]_i_3_n_0 ;
  wire \x_reg[58]_i_4_n_0 ;
  wire \x_reg[59]_i_2_n_0 ;
  wire \x_reg[60]_i_2_n_0 ;
  wire \x_reg[61]_i_2_n_0 ;
  wire \x_reg[62]_i_2_n_0 ;
  wire \x_reg[62]_i_3_n_0 ;
  wire \x_reg[62]_i_4_n_0 ;
  wire \x_reg[63]_i_2_n_0 ;
  wire \x_reg[63]_i_3_n_0 ;
  wire \x_reg[63]_i_4_n_0 ;
  wire \x_reg[6]_i_2_n_0 ;
  wire \x_reg[8]_i_2_n_0 ;
  wire \x_reg[8]_i_3_n_0 ;
  wire \x_reg[9]_i_2_n_0 ;

initial begin
 $sdf_annotate("/home/arthur/xormapverilog/results/proposals/vivado_route/k64_filter/post_timesim.sdf",,,,"tool_control");
end
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_0
       (.I0(I0),
        .I1(I1),
        .I2(I2),
        .I3(I3),
        .I4(I438_in50_in),
        .O(filter_lut_0_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_1
       (.I0(I1),
        .I1(I2),
        .I2(I3),
        .I3(I438_in50_in),
        .I4(I440_in49_in),
        .O(filter_lut_1_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_10
       (.I0(I444_in43_in),
        .I1(I446_in42_in),
        .I2(I446_in41_in),
        .I3(I448_in40_in),
        .I4(I448_in),
        .O(filter_lut_10_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_11
       (.I0(I446_in42_in),
        .I1(I446_in41_in),
        .I2(I448_in40_in),
        .I3(I448_in),
        .I4(I446_in39_in),
        .O(filter_lut_11_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_12
       (.I0(I446_in41_in),
        .I1(I448_in40_in),
        .I2(I448_in),
        .I3(I446_in39_in),
        .I4(I446_in),
        .O(filter_lut_12_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_13
       (.I0(I448_in40_in),
        .I1(I448_in),
        .I2(I446_in39_in),
        .I3(I446_in),
        .I4(I444_in38_in),
        .O(filter_lut_13_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_14
       (.I0(I448_in),
        .I1(I446_in39_in),
        .I2(I446_in),
        .I3(I444_in38_in),
        .I4(I444_in),
        .O(filter_lut_14_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_15
       (.I0(I446_in39_in),
        .I1(I446_in),
        .I2(I444_in38_in),
        .I3(I444_in),
        .I4(I442_in37_in),
        .O(filter_lut_15_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_16
       (.I0(I446_in),
        .I1(I444_in38_in),
        .I2(I444_in),
        .I3(I442_in37_in),
        .I4(I442_in),
        .O(filter_lut_16_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_17
       (.I0(I444_in38_in),
        .I1(I444_in),
        .I2(I442_in37_in),
        .I3(I442_in),
        .I4(I440_in36_in),
        .O(filter_lut_17_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_18
       (.I0(I444_in),
        .I1(I442_in37_in),
        .I2(I442_in),
        .I3(I440_in36_in),
        .I4(I440_in),
        .O(filter_lut_18_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_19
       (.I0(I442_in37_in),
        .I1(I442_in),
        .I2(I440_in36_in),
        .I3(I440_in),
        .I4(I438_in35_in),
        .O(filter_lut_19_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_2
       (.I0(I2),
        .I1(I3),
        .I2(I438_in50_in),
        .I3(I440_in49_in),
        .I4(I440_in48_in),
        .O(filter_lut_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_20
       (.I0(I442_in),
        .I1(I440_in36_in),
        .I2(I440_in),
        .I3(I438_in35_in),
        .I4(I438_in),
        .O(filter_lut_20_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_21
       (.I0(I440_in36_in),
        .I1(I440_in),
        .I2(I438_in35_in),
        .I3(I438_in),
        .I4(I436_in34_in),
        .O(filter_lut_21_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_22
       (.I0(I440_in),
        .I1(I438_in35_in),
        .I2(I438_in),
        .I3(I436_in34_in),
        .I4(I436_in),
        .O(filter_lut_22_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_23
       (.I0(I438_in35_in),
        .I1(I438_in),
        .I2(I436_in34_in),
        .I3(I436_in),
        .I4(I434_in33_in),
        .O(filter_lut_23_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_24
       (.I0(I438_in),
        .I1(I436_in34_in),
        .I2(I436_in),
        .I3(I434_in33_in),
        .I4(I434_in),
        .O(filter_lut_24_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_25
       (.I0(I436_in34_in),
        .I1(I436_in),
        .I2(I434_in33_in),
        .I3(I434_in),
        .I4(I432_in32_in),
        .O(filter_lut_25_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_26
       (.I0(I436_in),
        .I1(I434_in33_in),
        .I2(I434_in),
        .I3(I432_in32_in),
        .I4(I432_in),
        .O(filter_lut_26_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_27
       (.I0(I434_in33_in),
        .I1(I434_in),
        .I2(I432_in32_in),
        .I3(I432_in),
        .I4(I430_in),
        .O(filter_lut_27_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_28
       (.I0(I434_in),
        .I1(I432_in32_in),
        .I2(I432_in),
        .I3(I430_in),
        .I4(I428_in),
        .O(filter_lut_28_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_29
       (.I0(I432_in32_in),
        .I1(I432_in),
        .I2(I430_in),
        .I3(I428_in),
        .I4(I426_in),
        .O(filter_lut_29_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_3
       (.I0(I3),
        .I1(I438_in50_in),
        .I2(I440_in49_in),
        .I3(I440_in48_in),
        .I4(I442_in47_in),
        .O(filter_lut_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_30
       (.I0(I432_in),
        .I1(I430_in),
        .I2(I428_in),
        .I3(I426_in),
        .I4(I424_in),
        .O(filter_lut_30_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_31
       (.I0(I430_in),
        .I1(I428_in),
        .I2(I426_in),
        .I3(I424_in),
        .I4(I422_in),
        .O(filter_lut_31_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_32
       (.I0(I428_in),
        .I1(I426_in),
        .I2(I424_in),
        .I3(I422_in),
        .I4(I420_in),
        .O(filter_lut_32_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_33
       (.I0(I426_in),
        .I1(I424_in),
        .I2(I422_in),
        .I3(I420_in),
        .I4(I418_in),
        .O(filter_lut_33_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_34
       (.I0(I424_in),
        .I1(I422_in),
        .I2(I420_in),
        .I3(I418_in),
        .I4(I416_in),
        .O(filter_lut_34_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_35
       (.I0(I422_in),
        .I1(I420_in),
        .I2(I418_in),
        .I3(I416_in),
        .I4(I414_in),
        .O(filter_lut_35_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_36
       (.I0(I420_in),
        .I1(I418_in),
        .I2(I416_in),
        .I3(I414_in),
        .I4(I412_in),
        .O(filter_lut_36_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_37
       (.I0(I418_in),
        .I1(I416_in),
        .I2(I414_in),
        .I3(I412_in),
        .I4(I410_in),
        .O(filter_lut_37_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_38
       (.I0(I416_in),
        .I1(I414_in),
        .I2(I412_in),
        .I3(I410_in),
        .I4(I48_in),
        .O(filter_lut_38_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_39
       (.I0(I414_in),
        .I1(I412_in),
        .I2(I410_in),
        .I3(I48_in),
        .I4(I46_in),
        .O(filter_lut_39_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_4
       (.I0(I438_in50_in),
        .I1(I440_in49_in),
        .I2(I440_in48_in),
        .I3(I442_in47_in),
        .I4(I442_in46_in),
        .O(filter_lut_4_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_40
       (.I0(I412_in),
        .I1(I410_in),
        .I2(I48_in),
        .I3(I46_in),
        .I4(I44_in),
        .O(filter_lut_40_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_41
       (.I0(I410_in),
        .I1(I48_in),
        .I2(I46_in),
        .I3(I44_in),
        .I4(I42_in),
        .O(filter_lut_41_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_42
       (.I0(I48_in),
        .I1(I46_in),
        .I2(I44_in),
        .I3(I42_in),
        .I4(I40_in),
        .O(filter_lut_42_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_43
       (.I0(I46_in),
        .I1(I44_in),
        .I2(I42_in),
        .I3(I40_in),
        .I4(I431_in),
        .O(filter_lut_43_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_44
       (.I0(I44_in),
        .I1(I42_in),
        .I2(I40_in),
        .I3(I431_in),
        .I4(I4),
        .O(filter_lut_44_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_45
       (.I0(I42_in),
        .I1(I40_in),
        .I2(I431_in),
        .I3(I4),
        .I4(I41_in),
        .O(filter_lut_45_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_46
       (.I0(I40_in),
        .I1(I431_in),
        .I2(I4),
        .I3(I41_in),
        .I4(I43_in),
        .O(filter_lut_46_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_47
       (.I0(I431_in),
        .I1(I4),
        .I2(I41_in),
        .I3(I43_in),
        .I4(I45_in),
        .O(filter_lut_47_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_48
       (.I0(I4),
        .I1(I41_in),
        .I2(I43_in),
        .I3(I45_in),
        .I4(I47_in),
        .O(filter_lut_48_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_49
       (.I0(I41_in),
        .I1(I43_in),
        .I2(I45_in),
        .I3(I47_in),
        .I4(I49_in),
        .O(filter_lut_49_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_5
       (.I0(I440_in49_in),
        .I1(I440_in48_in),
        .I2(I442_in47_in),
        .I3(I442_in46_in),
        .I4(I444_in44_in),
        .O(filter_lut_5_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_50
       (.I0(I43_in),
        .I1(I45_in),
        .I2(I47_in),
        .I3(I49_in),
        .I4(I411_in),
        .O(filter_lut_50_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_51
       (.I0(I45_in),
        .I1(I47_in),
        .I2(I49_in),
        .I3(I411_in),
        .I4(I413_in),
        .O(filter_lut_51_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_52
       (.I0(I47_in),
        .I1(I49_in),
        .I2(I411_in),
        .I3(I413_in),
        .I4(I415_in),
        .O(filter_lut_52_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_53
       (.I0(I49_in),
        .I1(I411_in),
        .I2(I413_in),
        .I3(I415_in),
        .I4(I417_in),
        .O(filter_lut_53_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_54
       (.I0(I411_in),
        .I1(I413_in),
        .I2(I415_in),
        .I3(I417_in),
        .I4(I419_in),
        .O(filter_lut_54_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_55
       (.I0(I413_in),
        .I1(I415_in),
        .I2(I417_in),
        .I3(I419_in),
        .I4(I421_in),
        .O(filter_lut_55_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_56
       (.I0(I415_in),
        .I1(I417_in),
        .I2(I419_in),
        .I3(I421_in),
        .I4(I423_in),
        .O(filter_lut_56_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_57
       (.I0(I417_in),
        .I1(I419_in),
        .I2(I421_in),
        .I3(I423_in),
        .I4(I425_in),
        .O(filter_lut_57_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_58
       (.I0(I419_in),
        .I1(I421_in),
        .I2(I423_in),
        .I3(I425_in),
        .I4(I427_in),
        .O(filter_lut_58_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_59
       (.I0(I421_in),
        .I1(I423_in),
        .I2(I425_in),
        .I3(I427_in),
        .I4(I429_in),
        .O(O));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_6
       (.I0(I440_in48_in),
        .I1(I442_in47_in),
        .I2(I442_in46_in),
        .I3(I444_in44_in),
        .I4(I444_in43_in),
        .O(filter_lut_6_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_7
       (.I0(I442_in47_in),
        .I1(I442_in46_in),
        .I2(I444_in44_in),
        .I3(I444_in43_in),
        .I4(I446_in42_in),
        .O(filter_lut_7_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_8
       (.I0(I442_in46_in),
        .I1(I444_in44_in),
        .I2(I444_in43_in),
        .I3(I446_in42_in),
        .I4(I446_in41_in),
        .O(filter_lut_8_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    filter_lut_9
       (.I0(I444_in44_in),
        .I1(I444_in43_in),
        .I2(I446_in42_in),
        .I3(I446_in41_in),
        .I4(I448_in40_in),
        .O(filter_lut_9_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    \filter_reg[63]_i_1 
       (.I0(en),
        .I1(load),
        .O(filter_reg));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[0] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_0_n_0),
        .Q(s[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[10] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_10_n_0),
        .Q(s[10]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[11] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_11_n_0),
        .Q(s[11]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[12] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_12_n_0),
        .Q(s[12]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[13] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_13_n_0),
        .Q(s[13]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[14] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_14_n_0),
        .Q(s[14]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[15] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_15_n_0),
        .Q(s[15]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[16] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_16_n_0),
        .Q(s[16]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[17] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_17_n_0),
        .Q(s[17]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[18] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_18_n_0),
        .Q(s[18]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[19] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_19_n_0),
        .Q(s[19]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[1] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_1_n_0),
        .Q(s[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[20] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_20_n_0),
        .Q(s[20]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[21] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_21_n_0),
        .Q(s[21]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[22] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_22_n_0),
        .Q(s[22]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[23] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_23_n_0),
        .Q(s[23]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[24] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_24_n_0),
        .Q(s[24]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[25] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_25_n_0),
        .Q(s[25]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[26] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_26_n_0),
        .Q(s[26]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[27] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_27_n_0),
        .Q(s[27]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[28] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_28_n_0),
        .Q(s[28]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[29] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_29_n_0),
        .Q(s[29]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[2] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_2_n_0),
        .Q(s[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[30] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_30_n_0),
        .Q(s[30]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[31] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_31_n_0),
        .Q(s[31]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[32] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_32_n_0),
        .Q(s[32]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[33] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_33_n_0),
        .Q(s[33]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[34] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_34_n_0),
        .Q(s[34]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[35] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_35_n_0),
        .Q(s[35]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[36] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_36_n_0),
        .Q(s[36]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[37] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_37_n_0),
        .Q(s[37]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[38] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_38_n_0),
        .Q(s[38]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[39] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_39_n_0),
        .Q(s[39]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[3] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_3_n_0),
        .Q(s[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[40] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_40_n_0),
        .Q(s[40]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[41] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_41_n_0),
        .Q(s[41]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[42] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_42_n_0),
        .Q(s[42]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[43] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_43_n_0),
        .Q(s[43]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[44] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_44_n_0),
        .Q(s[44]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[45] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_45_n_0),
        .Q(s[45]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[46] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_46_n_0),
        .Q(s[46]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[47] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_47_n_0),
        .Q(s[47]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[48] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_48_n_0),
        .Q(s[48]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[49] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_49_n_0),
        .Q(s[49]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[4] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_4_n_0),
        .Q(s[4]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[50] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_50_n_0),
        .Q(s[50]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[51] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_51_n_0),
        .Q(s[51]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[52] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_52_n_0),
        .Q(s[52]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[53] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_53_n_0),
        .Q(s[53]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[54] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_54_n_0),
        .Q(s[54]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[55] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_55_n_0),
        .Q(s[55]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[56] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_56_n_0),
        .Q(s[56]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[57] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_57_n_0),
        .Q(s[57]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[58] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_58_n_0),
        .Q(s[58]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[59] 
       (.C(clk),
        .CE(filter_reg),
        .D(O),
        .Q(s[59]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[5] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_5_n_0),
        .Q(s[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[60] 
       (.C(clk),
        .CE(filter_reg),
        .D(I423_in),
        .Q(s[60]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[61] 
       (.C(clk),
        .CE(filter_reg),
        .D(I425_in),
        .Q(s[61]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[62] 
       (.C(clk),
        .CE(filter_reg),
        .D(I427_in),
        .Q(s[62]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[63] 
       (.C(clk),
        .CE(filter_reg),
        .D(I429_in),
        .Q(s[63]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[6] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_6_n_0),
        .Q(s[6]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[7] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_7_n_0),
        .Q(s[7]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[8] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_8_n_0),
        .Q(s[8]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \filter_reg_reg[9] 
       (.C(clk),
        .CE(filter_reg),
        .D(filter_lut_9_n_0),
        .Q(s[9]),
        .R(rst));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[0]_i_1 
       (.I0(a[0]),
        .I1(\x_reg[2]_i_3_n_0 ),
        .I2(\x_reg[0]_i_2_n_0 ),
        .I3(\x_reg[0]_i_3_n_0 ),
        .I4(load),
        .O(p_0_in[0]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[0]_i_2 
       (.I0(I42_in),
        .I1(I40_in),
        .I2(I44_in),
        .I3(I46_in),
        .O(\x_reg[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[0]_i_3 
       (.I0(\x_reg[37]_i_2_n_0 ),
        .I1(I427_in),
        .I2(\x_reg[33]_i_2_n_0 ),
        .I3(I429_in),
        .I4(\x_reg[51]_i_2_n_0 ),
        .O(\x_reg[0]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[10]_i_1 
       (.I0(a[10]),
        .I1(\x_reg[54]_i_2_n_0 ),
        .I2(\x_reg[54]_i_3_n_0 ),
        .I3(\x_reg[10]_i_2_n_0 ),
        .I4(load),
        .O(p_0_in[10]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[10]_i_2 
       (.I0(\x_reg[9]_i_2_n_0 ),
        .I1(\x_reg[31]_i_3_n_0 ),
        .I2(I431_in),
        .I3(\x_reg[0]_i_2_n_0 ),
        .I4(I410_in),
        .I5(I440_in36_in),
        .O(\x_reg[10]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[11]_i_1 
       (.I0(a[11]),
        .I1(\x_reg[58]_i_3_n_0 ),
        .I2(\x_reg[30]_i_4_n_0 ),
        .I3(load),
        .O(p_0_in[11]));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[12]_i_1 
       (.I0(a[12]),
        .I1(\x_reg[12]_i_2_n_0 ),
        .I2(\x_reg[58]_i_3_n_0 ),
        .I3(\x_reg[16]_i_3_n_0 ),
        .I4(load),
        .O(p_0_in[12]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[12]_i_2 
       (.I0(I414_in),
        .I1(I412_in),
        .I2(\x_reg[56]_i_2_n_0 ),
        .I3(I48_in),
        .I4(I442_in37_in),
        .O(\x_reg[12]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[13]_i_1 
       (.I0(a[13]),
        .I1(\x_reg[60]_i_2_n_0 ),
        .I2(\x_reg[30]_i_4_n_0 ),
        .I3(load),
        .O(p_0_in[13]));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[14]_i_1 
       (.I0(a[14]),
        .I1(\x_reg[16]_i_3_n_0 ),
        .I2(\x_reg[60]_i_2_n_0 ),
        .I3(\x_reg[14]_i_2_n_0 ),
        .I4(load),
        .O(p_0_in[14]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[14]_i_2 
       (.I0(\x_reg[56]_i_2_n_0 ),
        .I1(I410_in),
        .I2(I48_in),
        .I3(I444_in38_in),
        .I4(I414_in),
        .O(\x_reg[14]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[15]_i_1 
       (.I0(a[15]),
        .I1(x_ranked_15),
        .I2(load),
        .O(p_0_in[15]));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[16]_i_1 
       (.I0(a[16]),
        .I1(\x_reg[16]_i_2_n_0 ),
        .I2(\x_reg[16]_i_3_n_0 ),
        .I3(\x_reg[16]_i_4_n_0 ),
        .I4(load),
        .O(p_0_in[16]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[16]_i_2 
       (.I0(I444_in38_in),
        .I1(I446_in),
        .I2(I444_in),
        .I3(I442_in37_in),
        .I4(\x_reg[62]_i_2_n_0 ),
        .I5(\x_reg[9]_i_2_n_0 ),
        .O(\x_reg[16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[16]_i_3 
       (.I0(\x_reg[31]_i_3_n_0 ),
        .I1(I431_in),
        .I2(I42_in),
        .I3(I40_in),
        .I4(I44_in),
        .I5(I46_in),
        .O(\x_reg[16]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[16]_i_4 
       (.I0(\x_reg[56]_i_2_n_0 ),
        .I1(I410_in),
        .I2(I48_in),
        .I3(I412_in),
        .I4(I446_in39_in),
        .O(\x_reg[16]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[17]_i_1 
       (.I0(a[17]),
        .I1(x_ranked_15),
        .I2(I448_in),
        .I3(I446_in39_in),
        .I4(load),
        .O(p_0_in[17]));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[18]_i_1 
       (.I0(a[18]),
        .I1(I418_in),
        .I2(\x_reg[58]_i_2_n_0 ),
        .I3(\x_reg[18]_i_2_n_0 ),
        .I4(\x_reg[24]_i_4_n_0 ),
        .I5(load),
        .O(p_0_in[18]));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[18]_i_2 
       (.I0(I448_in),
        .I1(I446_in39_in),
        .I2(I448_in40_in),
        .O(\x_reg[18]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[19]_i_1 
       (.I0(a[19]),
        .I1(x_ranked_15),
        .I2(\x_reg[19]_i_2_n_0 ),
        .I3(load),
        .O(p_0_in[19]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[19]_i_2 
       (.I0(I448_in40_in),
        .I1(I446_in39_in),
        .I2(I448_in),
        .I3(I446_in41_in),
        .O(\x_reg[19]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[1]_i_1 
       (.I0(a[1]),
        .I1(I432_in),
        .I2(\x_reg[2]_i_3_n_0 ),
        .I3(\x_reg[30]_i_4_n_0 ),
        .I4(load),
        .O(p_0_in[1]));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[20]_i_1 
       (.I0(a[20]),
        .I1(I416_in),
        .I2(\x_reg[58]_i_2_n_0 ),
        .I3(\x_reg[20]_i_2_n_0 ),
        .I4(\x_reg[24]_i_4_n_0 ),
        .I5(load),
        .O(p_0_in[20]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[20]_i_2 
       (.I0(I446_in41_in),
        .I1(I448_in),
        .I2(I446_in39_in),
        .I3(I448_in40_in),
        .I4(I446_in42_in),
        .O(\x_reg[20]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[21]_i_1 
       (.I0(a[21]),
        .I1(x_ranked_15),
        .I2(\x_reg[23]_i_2_n_0 ),
        .I3(load),
        .O(p_0_in[21]));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[22]_i_1 
       (.I0(a[22]),
        .I1(\x_reg[22]_i_2_n_0 ),
        .I2(\x_reg[22]_i_3_n_0 ),
        .I3(\x_reg[22]_i_4_n_0 ),
        .I4(\x_reg[38]_i_3_n_0 ),
        .I5(load),
        .O(p_0_in[22]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[22]_i_2 
       (.I0(\x_reg[16]_i_2_n_0 ),
        .I1(I414_in),
        .I2(I412_in),
        .I3(I410_in),
        .I4(I48_in),
        .O(\x_reg[22]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[22]_i_3 
       (.I0(\x_reg[36]_i_3_n_0 ),
        .I1(\x_reg[23]_i_2_n_0 ),
        .I2(I444_in44_in),
        .I3(I422_in),
        .I4(I416_in),
        .I5(I418_in),
        .O(\x_reg[22]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[22]_i_4 
       (.I0(I427_in),
        .I1(I423_in),
        .I2(I419_in),
        .I3(I421_in),
        .I4(I425_in),
        .I5(I429_in),
        .O(\x_reg[22]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[23]_i_1 
       (.I0(a[23]),
        .I1(x_ranked_15),
        .I2(I442_in46_in),
        .I3(\x_reg[23]_i_2_n_0 ),
        .I4(I444_in44_in),
        .I5(load),
        .O(p_0_in[23]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[23]_i_2 
       (.I0(I446_in42_in),
        .I1(I448_in40_in),
        .I2(I446_in39_in),
        .I3(I448_in),
        .I4(I446_in41_in),
        .I5(I444_in43_in),
        .O(\x_reg[23]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[24]_i_1 
       (.I0(a[24]),
        .I1(I420_in),
        .I2(\x_reg[24]_i_2_n_0 ),
        .I3(\x_reg[24]_i_3_n_0 ),
        .I4(\x_reg[24]_i_4_n_0 ),
        .I5(load),
        .O(p_0_in[24]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[24]_i_2 
       (.I0(I416_in),
        .I1(I418_in),
        .O(\x_reg[24]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[24]_i_3 
       (.I0(I442_in46_in),
        .I1(\x_reg[23]_i_2_n_0 ),
        .I2(I444_in44_in),
        .I3(I442_in47_in),
        .O(\x_reg[24]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[24]_i_4 
       (.I0(\x_reg[24]_i_5_n_0 ),
        .I1(\x_reg[16]_i_2_n_0 ),
        .I2(\x_reg[0]_i_2_n_0 ),
        .I3(I431_in),
        .I4(\x_reg[31]_i_3_n_0 ),
        .O(\x_reg[24]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[24]_i_5 
       (.I0(I48_in),
        .I1(I410_in),
        .I2(I412_in),
        .I3(I414_in),
        .O(\x_reg[24]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[25]_i_1 
       (.I0(a[25]),
        .I1(x_ranked_15),
        .I2(\x_reg[25]_i_2_n_0 ),
        .I3(load),
        .O(p_0_in[25]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[25]_i_2 
       (.I0(I442_in47_in),
        .I1(I444_in44_in),
        .I2(\x_reg[23]_i_2_n_0 ),
        .I3(I442_in46_in),
        .I4(I440_in48_in),
        .O(\x_reg[25]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[26]_i_1 
       (.I0(a[26]),
        .I1(I426_in),
        .I2(\x_reg[27]_i_2_n_0 ),
        .I3(\x_reg[30]_i_4_n_0 ),
        .I4(\x_reg[61]_i_2_n_0 ),
        .I5(load),
        .O(p_0_in[26]));
  (* \PinAttr:I2:HOLD_DETOUR  = "205" *) 
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[27]_i_1 
       (.I0(a[27]),
        .I1(x_ranked_15),
        .I2(I438_in50_in),
        .I3(\x_reg[27]_i_2_n_0 ),
        .I4(load),
        .O(p_0_in[27]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[27]_i_2 
       (.I0(I440_in48_in),
        .I1(I442_in46_in),
        .I2(\x_reg[23]_i_2_n_0 ),
        .I3(I444_in44_in),
        .I4(I442_in47_in),
        .I5(I440_in49_in),
        .O(\x_reg[27]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[28]_i_1 
       (.I0(a[28]),
        .I1(I424_in),
        .I2(\x_reg[28]_i_2_n_0 ),
        .I3(\x_reg[30]_i_4_n_0 ),
        .I4(\x_reg[61]_i_2_n_0 ),
        .I5(load),
        .O(p_0_in[28]));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[28]_i_2 
       (.I0(I438_in50_in),
        .I1(\x_reg[27]_i_2_n_0 ),
        .I2(I3),
        .O(\x_reg[28]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[29]_i_1 
       (.I0(a[29]),
        .I1(x_ranked_15),
        .I2(\x_reg[29]_i_2_n_0 ),
        .I3(load),
        .O(p_0_in[29]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[29]_i_2 
       (.I0(I3),
        .I1(\x_reg[27]_i_2_n_0 ),
        .I2(I438_in50_in),
        .I3(I2),
        .O(\x_reg[29]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[2]_i_1 
       (.I0(a[2]),
        .I1(\x_reg[2]_i_2_n_0 ),
        .I2(\x_reg[2]_i_3_n_0 ),
        .I3(I46_in),
        .I4(I44_in),
        .I5(load),
        .O(p_0_in[2]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[2]_i_2 
       (.I0(\x_reg[0]_i_3_n_0 ),
        .I1(I42_in),
        .I2(I432_in32_in),
        .I3(I432_in),
        .O(\x_reg[2]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[2]_i_3 
       (.I0(I424_in),
        .I1(I426_in),
        .I2(I430_in),
        .I3(I428_in),
        .O(\x_reg[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[30]_i_1 
       (.I0(a[30]),
        .I1(\x_reg[30]_i_2_n_0 ),
        .I2(\x_reg[63]_i_2_n_0 ),
        .I3(\x_reg[30]_i_3_n_0 ),
        .I4(\x_reg[30]_i_4_n_0 ),
        .I5(load),
        .O(p_0_in[30]));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[30]_i_2 
       (.I0(I424_in),
        .I1(I426_in),
        .I2(I430_in),
        .O(\x_reg[30]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[30]_i_3 
       (.I0(I2),
        .I1(I438_in50_in),
        .I2(\x_reg[27]_i_2_n_0 ),
        .I3(I3),
        .I4(I1),
        .O(\x_reg[30]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[30]_i_4 
       (.I0(\x_reg[31]_i_3_n_0 ),
        .I1(\x_reg[51]_i_2_n_0 ),
        .I2(\x_reg[0]_i_2_n_0 ),
        .I3(I431_in),
        .O(\x_reg[30]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[31]_i_1 
       (.I0(a[31]),
        .I1(x_ranked_15),
        .I2(\x_reg[63]_i_3_n_0 ),
        .I3(load),
        .O(p_0_in[31]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[31]_i_2 
       (.I0(I431_in),
        .I1(\x_reg[0]_i_2_n_0 ),
        .I2(\x_reg[51]_i_2_n_0 ),
        .I3(\x_reg[31]_i_3_n_0 ),
        .I4(\x_reg[16]_i_2_n_0 ),
        .O(x_ranked_15));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[31]_i_3 
       (.I0(I429_in),
        .I1(\x_reg[33]_i_2_n_0 ),
        .I2(I427_in),
        .I3(\x_reg[37]_i_2_n_0 ),
        .O(\x_reg[31]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[32]_i_1 
       (.I0(a[32]),
        .I1(\x_reg[32]_i_2_n_0 ),
        .I2(\x_reg[33]_i_2_n_0 ),
        .I3(I427_in),
        .I4(\x_reg[63]_i_2_n_0 ),
        .I5(load),
        .O(p_0_in[32]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[32]_i_2 
       (.I0(\x_reg[37]_i_2_n_0 ),
        .I1(\x_reg[63]_i_3_n_0 ),
        .I2(\x_reg[32]_i_3_n_0 ),
        .I3(I428_in),
        .I4(I426_in),
        .I5(I424_in),
        .O(\x_reg[32]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[32]_i_3 
       (.I0(I431_in),
        .I1(I42_in),
        .I2(I40_in),
        .I3(I44_in),
        .I4(I46_in),
        .I5(\x_reg[51]_i_2_n_0 ),
        .O(\x_reg[32]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[33]_i_1 
       (.I0(a[33]),
        .I1(\x_reg[33]_i_2_n_0 ),
        .I2(\x_reg[37]_i_2_n_0 ),
        .I3(x_ranked_47),
        .I4(load),
        .O(p_0_in[33]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[33]_i_2 
       (.I0(I423_in),
        .I1(I419_in),
        .I2(I421_in),
        .I3(I425_in),
        .O(\x_reg[33]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[34]_i_1 
       (.I0(a[34]),
        .I1(I434_in),
        .I2(I432_in32_in),
        .I3(\x_reg[34]_i_2_n_0 ),
        .I4(\x_reg[36]_i_2_n_0 ),
        .I5(load),
        .O(p_0_in[34]));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[34]_i_2 
       (.I0(I421_in),
        .I1(I419_in),
        .I2(I423_in),
        .O(\x_reg[34]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[35]_i_1 
       (.I0(a[35]),
        .I1(I419_in),
        .I2(I421_in),
        .I3(\x_reg[38]_i_2_n_0 ),
        .I4(\x_reg[36]_i_2_n_0 ),
        .I5(load),
        .O(p_0_in[35]));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[36]_i_1 
       (.I0(a[36]),
        .I1(I434_in),
        .I2(I432_in),
        .I3(I419_in),
        .I4(\x_reg[36]_i_2_n_0 ),
        .I5(load),
        .O(p_0_in[36]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[36]_i_2 
       (.I0(\x_reg[37]_i_2_n_0 ),
        .I1(\x_reg[63]_i_3_n_0 ),
        .I2(\x_reg[51]_i_2_n_0 ),
        .I3(\x_reg[36]_i_3_n_0 ),
        .I4(\x_reg[2]_i_3_n_0 ),
        .I5(\x_reg[63]_i_4_n_0 ),
        .O(\x_reg[36]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[36]_i_3 
       (.I0(I46_in),
        .I1(I44_in),
        .I2(I40_in),
        .I3(I42_in),
        .I4(I431_in),
        .O(\x_reg[36]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[37]_i_1 
       (.I0(a[37]),
        .I1(x_ranked_47),
        .I2(\x_reg[37]_i_2_n_0 ),
        .I3(load),
        .O(p_0_in[37]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[37]_i_2 
       (.I0(I415_in),
        .I1(I411_in),
        .I2(\x_reg[41]_i_2_n_0 ),
        .I3(I413_in),
        .I4(I417_in),
        .O(\x_reg[37]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[38]_i_1 
       (.I0(a[38]),
        .I1(\x_reg[38]_i_2_n_0 ),
        .I2(\x_reg[38]_i_3_n_0 ),
        .I3(\x_reg[38]_i_4_n_0 ),
        .I4(\x_reg[38]_i_5_n_0 ),
        .I5(load),
        .O(p_0_in[38]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[38]_i_2 
       (.I0(I432_in32_in),
        .I1(I432_in),
        .O(\x_reg[38]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[38]_i_3 
       (.I0(I413_in),
        .I1(\x_reg[41]_i_2_n_0 ),
        .I2(I411_in),
        .I3(I415_in),
        .O(\x_reg[38]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[38]_i_4 
       (.I0(\x_reg[63]_i_3_n_0 ),
        .I1(\x_reg[51]_i_2_n_0 ),
        .I2(\x_reg[0]_i_2_n_0 ),
        .I3(I431_in),
        .O(\x_reg[38]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[38]_i_5 
       (.I0(\x_reg[63]_i_4_n_0 ),
        .I1(I428_in),
        .I2(I430_in),
        .I3(I426_in),
        .I4(I424_in),
        .O(\x_reg[38]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[39]_i_1 
       (.I0(a[39]),
        .I1(x_ranked_47),
        .I2(I413_in),
        .I3(\x_reg[41]_i_2_n_0 ),
        .I4(I411_in),
        .I5(load),
        .O(p_0_in[39]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[3]_i_1 
       (.I0(a[3]),
        .I1(\x_reg[30]_i_4_n_0 ),
        .I2(\x_reg[9]_i_2_n_0 ),
        .I3(load),
        .O(p_0_in[3]));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[40]_i_1 
       (.I0(a[40]),
        .I1(I436_in),
        .I2(\x_reg[42]_i_2_n_0 ),
        .I3(\x_reg[40]_i_2_n_0 ),
        .I4(\x_reg[46]_i_3_n_0 ),
        .I5(load),
        .O(p_0_in[40]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[40]_i_2 
       (.I0(\x_reg[41]_i_2_n_0 ),
        .I1(I411_in),
        .O(\x_reg[40]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[41]_i_1 
       (.I0(a[41]),
        .I1(x_ranked_47),
        .I2(\x_reg[41]_i_2_n_0 ),
        .I3(load),
        .O(p_0_in[41]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[41]_i_2 
       (.I0(I47_in),
        .I1(I43_in),
        .I2(I4),
        .I3(I41_in),
        .I4(I45_in),
        .I5(I49_in),
        .O(\x_reg[41]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[42]_i_1 
       (.I0(a[42]),
        .I1(I434_in33_in),
        .I2(\x_reg[42]_i_2_n_0 ),
        .I3(\x_reg[42]_i_3_n_0 ),
        .I4(\x_reg[46]_i_3_n_0 ),
        .I5(load),
        .O(p_0_in[42]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[42]_i_2 
       (.I0(I436_in34_in),
        .I1(I438_in),
        .O(\x_reg[42]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[42]_i_3 
       (.I0(I45_in),
        .I1(I41_in),
        .I2(I4),
        .I3(I43_in),
        .I4(I47_in),
        .O(\x_reg[42]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[43]_i_1 
       (.I0(a[43]),
        .I1(x_ranked_47),
        .I2(\x_reg[43]_i_2_n_0 ),
        .I3(load),
        .O(p_0_in[43]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[43]_i_2 
       (.I0(I43_in),
        .I1(I4),
        .I2(I41_in),
        .I3(I45_in),
        .O(\x_reg[43]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[44]_i_1 
       (.I0(a[44]),
        .I1(I438_in),
        .I2(\x_reg[46]_i_2_n_0 ),
        .I3(\x_reg[44]_i_2_n_0 ),
        .I4(\x_reg[46]_i_3_n_0 ),
        .I5(load),
        .O(p_0_in[44]));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[44]_i_2 
       (.I0(I41_in),
        .I1(I4),
        .I2(I43_in),
        .O(\x_reg[44]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[45]_i_1 
       (.I0(a[45]),
        .I1(x_ranked_47),
        .I2(I41_in),
        .I3(I4),
        .I4(load),
        .O(p_0_in[45]));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[46]_i_1 
       (.I0(a[46]),
        .I1(I4),
        .I2(I436_in34_in),
        .I3(\x_reg[46]_i_2_n_0 ),
        .I4(\x_reg[46]_i_3_n_0 ),
        .I5(load),
        .O(p_0_in[46]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[46]_i_2 
       (.I0(I434_in33_in),
        .I1(I436_in),
        .O(\x_reg[46]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[46]_i_3 
       (.I0(\x_reg[46]_i_4_n_0 ),
        .I1(\x_reg[46]_i_5_n_0 ),
        .I2(I431_in),
        .I3(\x_reg[0]_i_2_n_0 ),
        .I4(\x_reg[51]_i_2_n_0 ),
        .I5(\x_reg[63]_i_3_n_0 ),
        .O(\x_reg[46]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[46]_i_4 
       (.I0(I442_in),
        .I1(I440_in36_in),
        .I2(I440_in),
        .I3(I438_in35_in),
        .O(\x_reg[46]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[46]_i_5 
       (.I0(I442_in37_in),
        .I1(I444_in),
        .I2(I446_in),
        .I3(I444_in38_in),
        .I4(\x_reg[9]_i_2_n_0 ),
        .O(\x_reg[46]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[47]_i_1 
       (.I0(a[47]),
        .I1(x_ranked_47),
        .I2(load),
        .O(p_0_in[47]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[47]_i_2 
       (.I0(I431_in),
        .I1(\x_reg[0]_i_2_n_0 ),
        .I2(\x_reg[51]_i_2_n_0 ),
        .I3(\x_reg[63]_i_3_n_0 ),
        .I4(\x_reg[16]_i_2_n_0 ),
        .O(x_ranked_47));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[48]_i_1 
       (.I0(a[48]),
        .I1(\x_reg[50]_i_2_n_0 ),
        .I2(I440_in),
        .I3(\x_reg[52]_i_2_n_0 ),
        .I4(\x_reg[48]_i_2_n_0 ),
        .I5(load),
        .O(p_0_in[48]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[48]_i_2 
       (.I0(I46_in),
        .I1(I44_in),
        .I2(I40_in),
        .I3(I42_in),
        .I4(I442_in),
        .I5(I440_in36_in),
        .O(\x_reg[48]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[49]_i_1 
       (.I0(a[49]),
        .I1(I42_in),
        .I2(\x_reg[49]_i_2_n_0 ),
        .I3(\x_reg[51]_i_2_n_0 ),
        .I4(\x_reg[59]_i_2_n_0 ),
        .I5(load),
        .O(p_0_in[49]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[49]_i_2 
       (.I0(I46_in),
        .I1(I44_in),
        .O(\x_reg[49]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[4]_i_1 
       (.I0(a[4]),
        .I1(I434_in33_in),
        .I2(I40_in),
        .I3(\x_reg[49]_i_2_n_0 ),
        .I4(\x_reg[8]_i_2_n_0 ),
        .I5(load),
        .O(p_0_in[4]));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[50]_i_1 
       (.I0(a[50]),
        .I1(\x_reg[50]_i_2_n_0 ),
        .I2(I438_in35_in),
        .I3(\x_reg[52]_i_2_n_0 ),
        .I4(\x_reg[50]_i_3_n_0 ),
        .I5(load),
        .O(p_0_in[50]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[50]_i_2 
       (.I0(I438_in),
        .I1(I436_in34_in),
        .I2(I436_in),
        .I3(I434_in33_in),
        .O(\x_reg[50]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[50]_i_3 
       (.I0(I44_in),
        .I1(I46_in),
        .I2(I442_in),
        .I3(I440_in36_in),
        .O(\x_reg[50]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[51]_i_1 
       (.I0(a[51]),
        .I1(I46_in),
        .I2(\x_reg[51]_i_2_n_0 ),
        .I3(\x_reg[59]_i_2_n_0 ),
        .I4(load),
        .O(p_0_in[51]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[51]_i_2 
       (.I0(I414_in),
        .I1(I412_in),
        .I2(I410_in),
        .I3(I48_in),
        .I4(\x_reg[56]_i_2_n_0 ),
        .O(\x_reg[51]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[52]_i_1 
       (.I0(a[52]),
        .I1(I442_in),
        .I2(\x_reg[54]_i_3_n_0 ),
        .I3(\x_reg[52]_i_2_n_0 ),
        .I4(load),
        .O(p_0_in[52]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[52]_i_2 
       (.I0(\x_reg[63]_i_3_n_0 ),
        .I1(\x_reg[52]_i_3_n_0 ),
        .I2(I446_in),
        .I3(I444_in38_in),
        .I4(\x_reg[9]_i_2_n_0 ),
        .I5(\x_reg[51]_i_2_n_0 ),
        .O(\x_reg[52]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[52]_i_3 
       (.I0(I442_in37_in),
        .I1(I444_in),
        .O(\x_reg[52]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[53]_i_1 
       (.I0(a[53]),
        .I1(I410_in),
        .I2(I429_in),
        .I3(\x_reg[59]_i_2_n_0 ),
        .I4(\x_reg[54]_i_2_n_0 ),
        .I5(load),
        .O(p_0_in[53]));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[54]_i_1 
       (.I0(a[54]),
        .I1(I440_in36_in),
        .I2(\x_reg[54]_i_2_n_0 ),
        .I3(\x_reg[54]_i_3_n_0 ),
        .I4(\x_reg[54]_i_4_n_0 ),
        .I5(load),
        .O(p_0_in[54]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[54]_i_2 
       (.I0(I422_in),
        .I1(I420_in),
        .I2(I416_in),
        .I3(I418_in),
        .I4(I412_in),
        .I5(I414_in),
        .O(\x_reg[54]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[54]_i_3 
       (.I0(I434_in33_in),
        .I1(I436_in),
        .I2(I436_in34_in),
        .I3(I438_in),
        .I4(I440_in),
        .I5(I438_in35_in),
        .O(\x_reg[54]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[54]_i_4 
       (.I0(\x_reg[9]_i_2_n_0 ),
        .I1(I444_in38_in),
        .I2(I446_in),
        .I3(I444_in),
        .I4(I442_in37_in),
        .I5(\x_reg[63]_i_3_n_0 ),
        .O(\x_reg[54]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[55]_i_1 
       (.I0(a[55]),
        .I1(I414_in),
        .I2(\x_reg[56]_i_2_n_0 ),
        .I3(\x_reg[59]_i_2_n_0 ),
        .I4(load),
        .O(p_0_in[55]));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[56]_i_1 
       (.I0(a[56]),
        .I1(\x_reg[56]_i_2_n_0 ),
        .I2(I444_in),
        .I3(\x_reg[58]_i_3_n_0 ),
        .I4(\x_reg[58]_i_4_n_0 ),
        .I5(load),
        .O(p_0_in[56]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[56]_i_2 
       (.I0(I418_in),
        .I1(I416_in),
        .I2(I420_in),
        .I3(I422_in),
        .O(\x_reg[56]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[57]_i_1 
       (.I0(a[57]),
        .I1(I418_in),
        .I2(I422_in),
        .I3(I420_in),
        .I4(\x_reg[59]_i_2_n_0 ),
        .I5(load),
        .O(p_0_in[57]));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[58]_i_1 
       (.I0(a[58]),
        .I1(\x_reg[58]_i_2_n_0 ),
        .I2(I442_in37_in),
        .I3(\x_reg[58]_i_3_n_0 ),
        .I4(\x_reg[58]_i_4_n_0 ),
        .I5(load),
        .O(p_0_in[58]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[58]_i_2 
       (.I0(I422_in),
        .I1(I420_in),
        .O(\x_reg[58]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[58]_i_3 
       (.I0(\x_reg[50]_i_2_n_0 ),
        .I1(I442_in),
        .I2(I440_in36_in),
        .I3(I440_in),
        .I4(I438_in35_in),
        .I5(\x_reg[9]_i_2_n_0 ),
        .O(\x_reg[58]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[58]_i_4 
       (.I0(\x_reg[63]_i_3_n_0 ),
        .I1(I444_in38_in),
        .I2(I446_in),
        .O(\x_reg[58]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[59]_i_1 
       (.I0(a[59]),
        .I1(\x_reg[59]_i_2_n_0 ),
        .I2(I422_in),
        .I3(load),
        .O(p_0_in[59]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[59]_i_2 
       (.I0(\x_reg[16]_i_2_n_0 ),
        .I1(\x_reg[63]_i_3_n_0 ),
        .O(\x_reg[59]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[5]_i_1 
       (.I0(a[5]),
        .I1(\x_reg[9]_i_2_n_0 ),
        .I2(\x_reg[30]_i_4_n_0 ),
        .I3(I436_in),
        .I4(I434_in33_in),
        .I5(load),
        .O(p_0_in[5]));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[60]_i_1 
       (.I0(a[60]),
        .I1(I446_in),
        .I2(\x_reg[60]_i_2_n_0 ),
        .I3(\x_reg[63]_i_3_n_0 ),
        .I4(load),
        .O(p_0_in[60]));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[60]_i_2 
       (.I0(\x_reg[58]_i_3_n_0 ),
        .I1(I444_in),
        .I2(I442_in37_in),
        .O(\x_reg[60]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[61]_i_1 
       (.I0(a[61]),
        .I1(I426_in),
        .I2(\x_reg[61]_i_2_n_0 ),
        .I3(\x_reg[63]_i_3_n_0 ),
        .I4(load),
        .O(p_0_in[61]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[61]_i_2 
       (.I0(I432_in),
        .I1(I432_in32_in),
        .I2(I434_in),
        .I3(\x_reg[63]_i_4_n_0 ),
        .I4(I430_in),
        .I5(I428_in),
        .O(\x_reg[61]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[62]_i_1 
       (.I0(a[62]),
        .I1(\x_reg[62]_i_2_n_0 ),
        .I2(\x_reg[63]_i_3_n_0 ),
        .I3(\x_reg[62]_i_3_n_0 ),
        .I4(load),
        .O(p_0_in[62]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[62]_i_2 
       (.I0(I438_in35_in),
        .I1(I440_in),
        .I2(I440_in36_in),
        .I3(I442_in),
        .I4(\x_reg[50]_i_2_n_0 ),
        .O(\x_reg[62]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[62]_i_3 
       (.I0(\x_reg[62]_i_4_n_0 ),
        .I1(I442_in37_in),
        .I2(I444_in),
        .I3(I444_in38_in),
        .I4(I428_in),
        .I5(I430_in),
        .O(\x_reg[62]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[62]_i_4 
       (.I0(I432_in),
        .I1(I432_in32_in),
        .I2(I434_in),
        .O(\x_reg[62]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[63]_i_1 
       (.I0(a[63]),
        .I1(I430_in),
        .I2(\x_reg[63]_i_2_n_0 ),
        .I3(\x_reg[63]_i_3_n_0 ),
        .I4(load),
        .O(p_0_in[63]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[63]_i_2 
       (.I0(\x_reg[63]_i_4_n_0 ),
        .I1(I434_in),
        .I2(I432_in32_in),
        .I3(I432_in),
        .O(\x_reg[63]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[63]_i_3 
       (.I0(I1),
        .I1(I3),
        .I2(\x_reg[27]_i_2_n_0 ),
        .I3(I438_in50_in),
        .I4(I2),
        .I5(I0),
        .O(\x_reg[63]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[63]_i_4 
       (.I0(\x_reg[62]_i_2_n_0 ),
        .I1(I442_in37_in),
        .I2(I444_in),
        .I3(I446_in),
        .I4(I444_in38_in),
        .O(\x_reg[63]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[6]_i_1 
       (.I0(a[6]),
        .I1(I436_in34_in),
        .I2(I46_in),
        .I3(\x_reg[8]_i_2_n_0 ),
        .I4(\x_reg[6]_i_2_n_0 ),
        .I5(load),
        .O(p_0_in[6]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[6]_i_2 
       (.I0(I42_in),
        .I1(I40_in),
        .I2(I436_in),
        .I3(I434_in33_in),
        .O(\x_reg[6]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[7]_i_1 
       (.I0(a[7]),
        .I1(\x_reg[9]_i_2_n_0 ),
        .I2(\x_reg[30]_i_4_n_0 ),
        .I3(\x_reg[50]_i_2_n_0 ),
        .I4(load),
        .O(p_0_in[7]));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[8]_i_1 
       (.I0(a[8]),
        .I1(I438_in35_in),
        .I2(I44_in),
        .I3(\x_reg[8]_i_2_n_0 ),
        .I4(\x_reg[8]_i_3_n_0 ),
        .I5(load),
        .O(p_0_in[8]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[8]_i_2 
       (.I0(I431_in),
        .I1(I434_in),
        .I2(I432_in32_in),
        .I3(I432_in),
        .I4(\x_reg[2]_i_3_n_0 ),
        .I5(\x_reg[0]_i_3_n_0 ),
        .O(\x_reg[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[8]_i_3 
       (.I0(I42_in),
        .I1(I40_in),
        .I2(I434_in33_in),
        .I3(I436_in),
        .I4(I436_in34_in),
        .I5(I438_in),
        .O(\x_reg[8]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[9]_i_1 
       (.I0(a[9]),
        .I1(\x_reg[9]_i_2_n_0 ),
        .I2(\x_reg[30]_i_4_n_0 ),
        .I3(\x_reg[54]_i_3_n_0 ),
        .I4(load),
        .O(p_0_in[9]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[9]_i_2 
       (.I0(I434_in),
        .I1(I432_in32_in),
        .I2(I432_in),
        .I3(\x_reg[2]_i_3_n_0 ),
        .O(\x_reg[9]_i_2_n_0 ));
  FDSE #(
    .INIT(1'b0)) 
    \x_reg_reg[0] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[0]),
        .Q(I0),
        .S(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[10] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[10]),
        .Q(I444_in43_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[11] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[11]),
        .Q(I446_in42_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[12] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[12]),
        .Q(I446_in41_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[13] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[13]),
        .Q(I448_in40_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[14] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[14]),
        .Q(I448_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[15] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[15]),
        .Q(I446_in39_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[16] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[16]),
        .Q(I446_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[17] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[17]),
        .Q(I444_in38_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[18] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[18]),
        .Q(I444_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[19] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[19]),
        .Q(I442_in37_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[1] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[1]),
        .Q(I1),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[20] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[20]),
        .Q(I442_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[21] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[21]),
        .Q(I440_in36_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[22] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[22]),
        .Q(I440_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[23] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[23]),
        .Q(I438_in35_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[24] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[24]),
        .Q(I438_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[25] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[25]),
        .Q(I436_in34_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[26] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[26]),
        .Q(I436_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[27] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[27]),
        .Q(I434_in33_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[28] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[28]),
        .Q(I434_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[29] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[29]),
        .Q(I432_in32_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[2] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[2]),
        .Q(I2),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[30] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[30]),
        .Q(I432_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[31] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[31]),
        .Q(I430_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[32] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[32]),
        .Q(I428_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[33] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[33]),
        .Q(I426_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[34] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[34]),
        .Q(I424_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[35] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[35]),
        .Q(I422_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[36] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[36]),
        .Q(I420_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[37] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[37]),
        .Q(I418_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[38] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[38]),
        .Q(I416_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[39] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[39]),
        .Q(I414_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[3] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[3]),
        .Q(I3),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[40] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[40]),
        .Q(I412_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[41] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[41]),
        .Q(I410_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[42] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[42]),
        .Q(I48_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[43] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[43]),
        .Q(I46_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[44] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[44]),
        .Q(I44_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[45] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[45]),
        .Q(I42_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[46] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[46]),
        .Q(I40_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[47] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[47]),
        .Q(I431_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[48] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[48]),
        .Q(I4),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[49] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[49]),
        .Q(I41_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[4] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[4]),
        .Q(I438_in50_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[50] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[50]),
        .Q(I43_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[51] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[51]),
        .Q(I45_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[52] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[52]),
        .Q(I47_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[53] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[53]),
        .Q(I49_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[54] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[54]),
        .Q(I411_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[55] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[55]),
        .Q(I413_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[56] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[56]),
        .Q(I415_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[57] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[57]),
        .Q(I417_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[58] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[58]),
        .Q(I419_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[59] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[59]),
        .Q(I421_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[5] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[5]),
        .Q(I440_in49_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[60] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[60]),
        .Q(I423_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[61] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[61]),
        .Q(I425_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[62] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[62]),
        .Q(I427_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[63] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[63]),
        .Q(I429_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[6] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[6]),
        .Q(I440_in48_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[7] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[7]),
        .Q(I442_in47_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[8] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[8]),
        .Q(I442_in46_in),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[9] 
       (.C(clk),
        .CE(filter_reg),
        .D(p_0_in[9]),
        .Q(I444_in44_in),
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
