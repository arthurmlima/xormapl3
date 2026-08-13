// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Thu Aug 13 14:12:05 2026
// Host        : arthur-Precision-5820-Tower-X-Series running 64-bit Ubuntu 22.04.5 LTS
// Command     : write_verilog -force -mode timesim -rename_top xormap_post -sdf_anno true -sdf_file
//               /home/arthur/xormapverilog/results/proposals/vivado_route/k64_nl_antidiag/post_timesim.sdf
//               /home/arthur/xormapverilog/results/proposals/vivado_route/k64_nl_antidiag/post_timesim.v
// Design      : Ben_xormap_64_nl_antidiag
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7z007sclg225-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* ECO_CHECKSUM = "994edbc9" *) 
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
  wire I210_out;
  wire I211_out;
  wire I213_out;
  wire I214_out;
  wire I216_out;
  wire I217_out;
  wire I219_out;
  wire I220_out;
  wire I222_out;
  wire I223_out;
  wire I225_out;
  wire I227_out;
  wire I229_out;
  wire I22_out;
  wire I231_out;
  wire I233_out;
  wire I235_out;
  wire I237_out;
  wire I239_out;
  wire I241_out;
  wire I243_out;
  wire I245_out;
  wire I247_out;
  wire I249_out;
  wire I24_out;
  wire I250_out;
  wire I251_out;
  wire I252_out;
  wire I253_out;
  wire I254_out;
  wire I255_out;
  wire I256_out;
  wire I257_out;
  wire I258_out;
  wire I259_out;
  wire I25_out;
  wire I260_out;
  wire I261_out;
  wire I262_out;
  wire I263_out;
  wire I264_out;
  wire I265_out;
  wire I266_out;
  wire I267_out;
  wire I268_out;
  wire I269_out;
  wire I270_out;
  wire I271_out;
  wire I272_out;
  wire I273_out;
  wire I274_out;
  wire I275_out;
  wire I276_out;
  wire I277_out;
  wire I278_out;
  wire I279_out;
  wire I27_out;
  wire I280_out;
  wire I281_out;
  wire I282_out;
  wire I28_out;
  wire O;
  wire [63:0]a;
  wire clk;
  wire en;
  wire load;
  wire [63:0]p_1_in;
  wire rst;
  wire [63:0]s;
  wire tri_l1_b0_i_4_n_0;
  wire tri_l1_b0_i_5_n_0;
  wire tri_l1_b0_i_6_n_0;
  wire tri_l1_b0_i_7_n_0;
  wire tri_l1_b0_i_8_n_0;
  wire tri_l1_b10_i_2_n_0;
  wire tri_l1_b11_i_2_n_0;
  wire tri_l1_b12_i_2_n_0;
  wire tri_l1_b13_i_2_n_0;
  wire tri_l1_b14_i_2_n_0;
  wire tri_l1_b14_i_3_n_0;
  wire tri_l1_b16_i_2_n_0;
  wire tri_l1_b18_i_2_n_0;
  wire tri_l1_b18_i_3_n_0;
  wire tri_l1_b18_i_4_n_0;
  wire tri_l1_b19_i_2_n_0;
  wire tri_l1_b1_i_2_n_0;
  wire tri_l1_b20_i_2_n_0;
  wire tri_l1_b22_i_2_n_0;
  wire tri_l1_b22_i_3_n_0;
  wire tri_l1_b22_i_4_n_0;
  wire tri_l1_b23_i_2_n_0;
  wire tri_l1_b24_i_2_n_0;
  wire tri_l1_b26_i_2_n_0;
  wire tri_l1_b26_i_3_n_0;
  wire tri_l1_b28_i_2_n_0;
  wire tri_l1_b29_i_2_n_0;
  wire tri_l1_b2_i_2_n_0;
  wire tri_l1_b30_i_2_n_0;
  wire tri_l1_b30_i_3_n_0;
  wire tri_l1_b30_i_4_n_0;
  wire tri_l1_b31_i_2_n_0;
  wire tri_l1_b32_i_2_n_0;
  wire tri_l1_b35_i_2_n_0;
  wire tri_l1_b36_i_2_n_0;
  wire tri_l1_b37_i_2_n_0;
  wire tri_l1_b38_i_2_n_0;
  wire tri_l1_b38_i_3_n_0;
  wire tri_l1_b40_i_2_n_0;
  wire tri_l1_b42_i_2_n_0;
  wire tri_l1_b46_i_2_n_0;
  wire tri_l1_b46_i_3_n_0;
  wire tri_l1_b47_i_2_n_0;
  wire tri_l1_b48_i_2_n_0;
  wire tri_l1_b49_i_2_n_0;
  wire tri_l1_b4_i_2_n_0;
  wire tri_l1_b52_i_2_n_0;
  wire tri_l1_b54_i_2_n_0;
  wire tri_l1_b5_i_2_n_0;
  wire tri_l1_b6_i_2_n_0;
  wire tri_l1_b6_i_3_n_0;
  wire tri_l1_b6_i_4_n_0;
  wire tri_l1_b8_i_2_n_0;
  wire tri_l1_b9_i_2_n_0;
  wire tri_l2_b10_n_0;
  wire tri_l2_b11_n_0;
  wire tri_l2_b12_n_0;
  wire tri_l2_b13_n_0;
  wire tri_l2_b14_n_0;
  wire tri_l2_b15_n_0;
  wire tri_l2_b16_n_0;
  wire tri_l2_b17_n_0;
  wire tri_l2_b18_n_0;
  wire tri_l2_b19_n_0;
  wire tri_l2_b20_n_0;
  wire tri_l2_b21_n_0;
  wire tri_l2_b22_n_0;
  wire tri_l2_b23_n_0;
  wire tri_l2_b24_n_0;
  wire tri_l2_b25_n_0;
  wire tri_l2_b26_n_0;
  wire tri_l2_b27_n_0;
  wire tri_l2_b28_n_0;
  wire tri_l2_b29_n_0;
  wire tri_l2_b2_n_0;
  wire tri_l2_b30_n_0;
  wire tri_l2_b31_n_0;
  wire tri_l2_b32_n_0;
  wire tri_l2_b33_n_0;
  wire tri_l2_b34_n_0;
  wire tri_l2_b35_n_0;
  wire tri_l2_b36_n_0;
  wire tri_l2_b37_n_0;
  wire tri_l2_b38_n_0;
  wire tri_l2_b39_n_0;
  wire tri_l2_b3_n_0;
  wire tri_l2_b40_n_0;
  wire tri_l2_b41_n_0;
  wire tri_l2_b42_n_0;
  wire tri_l2_b43_n_0;
  wire tri_l2_b44_n_0;
  wire tri_l2_b45_n_0;
  wire tri_l2_b46_n_0;
  wire tri_l2_b47_n_0;
  wire tri_l2_b48_n_0;
  wire tri_l2_b49_n_0;
  wire tri_l2_b4_n_0;
  wire tri_l2_b50_n_0;
  wire tri_l2_b51_n_0;
  wire tri_l2_b52_n_0;
  wire tri_l2_b53_n_0;
  wire tri_l2_b54_n_0;
  wire tri_l2_b55_n_0;
  wire tri_l2_b56_n_0;
  wire tri_l2_b57_n_0;
  wire tri_l2_b58_n_0;
  wire tri_l2_b59_n_0;
  wire tri_l2_b5_n_0;
  wire tri_l2_b60_n_0;
  wire tri_l2_b61_n_0;
  wire tri_l2_b62_n_0;
  wire tri_l2_b6_n_0;
  wire tri_l2_b7_n_0;
  wire tri_l2_b8_n_0;
  wire tri_l2_b9_n_0;
  wire x_nl1_0;
  wire x_nl1_1;
  wire x_nl1_10;
  wire x_nl1_11;
  wire x_nl1_12;
  wire x_nl1_13;
  wire x_nl1_14;
  wire x_nl1_15;
  wire x_nl1_16;
  wire x_nl1_17;
  wire x_nl1_18;
  wire x_nl1_19;
  wire x_nl1_2;
  wire x_nl1_20;
  wire x_nl1_21;
  wire x_nl1_22;
  wire x_nl1_23;
  wire x_nl1_24;
  wire x_nl1_25;
  wire x_nl1_26;
  wire x_nl1_27;
  wire x_nl1_28;
  wire x_nl1_29;
  wire x_nl1_3;
  wire x_nl1_30;
  wire x_nl1_31;
  wire x_nl1_32;
  wire x_nl1_33;
  wire x_nl1_34;
  wire x_nl1_35;
  wire x_nl1_36;
  wire x_nl1_37;
  wire x_nl1_38;
  wire x_nl1_39;
  wire x_nl1_4;
  wire x_nl1_40;
  wire x_nl1_41;
  wire x_nl1_42;
  wire x_nl1_43;
  wire x_nl1_44;
  wire x_nl1_45;
  wire x_nl1_46;
  wire x_nl1_47;
  wire x_nl1_48;
  wire x_nl1_49;
  wire x_nl1_5;
  wire x_nl1_50;
  wire x_nl1_51;
  wire x_nl1_52;
  wire x_nl1_53;
  wire x_nl1_54;
  wire x_nl1_55;
  wire x_nl1_56;
  wire x_nl1_57;
  wire x_nl1_58;
  wire x_nl1_59;
  wire x_nl1_6;
  wire x_nl1_60;
  wire x_nl1_61;
  wire x_nl1_7;
  wire x_nl1_8;
  wire x_nl1_9;
  wire \x_reg[63]_i_1_n_0 ;

initial begin
 $sdf_annotate("/home/arthur/xormapverilog/results/proposals/vivado_route/k64_nl_antidiag/post_timesim.sdf",,,,"tool_control");
end
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b0
       (.I0(I0),
        .I1(I1),
        .I2(I2),
        .O(x_nl1_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b0_i_1
       (.I0(s[31]),
        .I1(s[46]),
        .I2(tri_l1_b0_i_4_n_0),
        .I3(tri_l1_b0_i_5_n_0),
        .I4(tri_l1_b0_i_6_n_0),
        .O(I0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b0_i_2
       (.I0(s[31]),
        .I1(s[30]),
        .I2(tri_l1_b0_i_5_n_0),
        .I3(tri_l1_b0_i_7_n_0),
        .I4(tri_l1_b0_i_6_n_0),
        .O(I1));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b0_i_3
       (.I0(tri_l1_b0_i_6_n_0),
        .I1(tri_l1_b0_i_4_n_0),
        .I2(s[29]),
        .I3(s[47]),
        .I4(tri_l1_b0_i_5_n_0),
        .I5(tri_l1_b0_i_8_n_0),
        .O(I2));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b0_i_4
       (.I0(s[40]),
        .I1(s[41]),
        .I2(s[42]),
        .I3(s[43]),
        .I4(s[45]),
        .I5(s[44]),
        .O(tri_l1_b0_i_4_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b0_i_5
       (.I0(s[37]),
        .I1(s[36]),
        .I2(s[38]),
        .I3(s[39]),
        .I4(tri_l1_b22_i_2_n_0),
        .I5(tri_l1_b26_i_2_n_0),
        .O(tri_l1_b0_i_5_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b0_i_6
       (.I0(s[62]),
        .I1(s[60]),
        .I2(tri_l1_b31_i_2_n_0),
        .I3(s[59]),
        .I4(s[61]),
        .I5(s[63]),
        .O(tri_l1_b0_i_6_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b0_i_7
       (.I0(s[44]),
        .I1(s[45]),
        .I2(s[47]),
        .I3(s[46]),
        .I4(tri_l1_b49_i_2_n_0),
        .O(tri_l1_b0_i_7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b0_i_8
       (.I0(s[31]),
        .I1(s[30]),
        .O(tri_l1_b0_i_8_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b1
       (.I0(I1),
        .I1(I2),
        .I2(I22_out),
        .O(x_nl1_1));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b10
       (.I0(I213_out),
        .I1(I214_out),
        .I2(I216_out),
        .O(x_nl1_10));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b10_i_1
       (.I0(s[19]),
        .I1(s[40]),
        .I2(tri_l1_b6_i_3_n_0),
        .I3(tri_l1_b0_i_6_n_0),
        .I4(tri_l1_b6_i_4_n_0),
        .I5(tri_l1_b10_i_2_n_0),
        .O(I216_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b10_i_2
       (.I0(s[23]),
        .I1(s[22]),
        .I2(s[21]),
        .I3(s[20]),
        .I4(s[43]),
        .I5(s[42]),
        .O(tri_l1_b10_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b11
       (.I0(I214_out),
        .I1(I216_out),
        .I2(I217_out),
        .O(x_nl1_11));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b11_i_1
       (.I0(tri_l1_b0_i_7_n_0),
        .I1(tri_l1_b0_i_6_n_0),
        .I2(tri_l1_b5_i_2_n_0),
        .I3(tri_l1_b0_i_5_n_0),
        .I4(tri_l1_b11_i_2_n_0),
        .O(I217_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b11_i_2
       (.I0(s[23]),
        .I1(s[22]),
        .I2(s[21]),
        .I3(s[20]),
        .I4(s[19]),
        .I5(s[18]),
        .O(tri_l1_b11_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b12
       (.I0(I216_out),
        .I1(I217_out),
        .I2(I219_out),
        .O(x_nl1_12));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b12_i_1
       (.I0(s[41]),
        .I1(s[17]),
        .I2(tri_l1_b6_i_3_n_0),
        .I3(tri_l1_b0_i_6_n_0),
        .I4(tri_l1_b6_i_4_n_0),
        .I5(tri_l1_b12_i_2_n_0),
        .O(I219_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b12_i_2
       (.I0(s[18]),
        .I1(s[19]),
        .I2(tri_l1_b9_i_2_n_0),
        .I3(s[43]),
        .I4(s[42]),
        .O(tri_l1_b12_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b13
       (.I0(I217_out),
        .I1(I219_out),
        .I2(I220_out),
        .O(x_nl1_13));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b13_i_1
       (.I0(tri_l1_b13_i_2_n_0),
        .I1(tri_l1_b0_i_6_n_0),
        .O(I220_out));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b13_i_2
       (.I0(tri_l1_b5_i_2_n_0),
        .I1(tri_l1_b0_i_5_n_0),
        .I2(tri_l1_b14_i_2_n_0),
        .O(tri_l1_b13_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b14
       (.I0(I219_out),
        .I1(I220_out),
        .I2(I222_out),
        .O(x_nl1_14));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b14_i_1
       (.I0(s[38]),
        .I1(s[15]),
        .I2(tri_l1_b0_i_6_n_0),
        .I3(tri_l1_b14_i_2_n_0),
        .I4(tri_l1_b14_i_3_n_0),
        .O(I222_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b14_i_2
       (.I0(s[43]),
        .I1(s[42]),
        .I2(tri_l1_b6_i_2_n_0),
        .I3(tri_l1_b6_i_4_n_0),
        .I4(tri_l1_b9_i_2_n_0),
        .I5(tri_l1_b46_i_2_n_0),
        .O(tri_l1_b14_i_2_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b14_i_3
       (.I0(s[35]),
        .I1(s[34]),
        .I2(tri_l1_b22_i_2_n_0),
        .I3(tri_l1_b5_i_2_n_0),
        .I4(s[36]),
        .I5(s[37]),
        .O(tri_l1_b14_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b15
       (.I0(I220_out),
        .I1(I222_out),
        .I2(I223_out),
        .O(x_nl1_15));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b15_i_1
       (.I0(tri_l1_b0_i_6_n_0),
        .I1(tri_l1_b13_i_2_n_0),
        .I2(s[15]),
        .I3(s[14]),
        .O(I223_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b16
       (.I0(I222_out),
        .I1(I223_out),
        .I2(I225_out),
        .O(x_nl1_16));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b16_i_1
       (.I0(s[39]),
        .I1(tri_l1_b16_i_2_n_0),
        .I2(tri_l1_b0_i_6_n_0),
        .I3(tri_l1_b14_i_2_n_0),
        .I4(tri_l1_b14_i_3_n_0),
        .O(I225_out));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b16_i_2
       (.I0(s[15]),
        .I1(s[14]),
        .I2(s[13]),
        .O(tri_l1_b16_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b17
       (.I0(I223_out),
        .I1(I225_out),
        .I2(I227_out),
        .O(x_nl1_17));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b17_i_1
       (.I0(tri_l1_b0_i_6_n_0),
        .I1(tri_l1_b13_i_2_n_0),
        .I2(s[12]),
        .I3(s[15]),
        .I4(s[14]),
        .I5(s[13]),
        .O(I227_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b18
       (.I0(I225_out),
        .I1(I227_out),
        .I2(I229_out),
        .O(x_nl1_18));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b18_i_1
       (.I0(tri_l1_b18_i_2_n_0),
        .I1(s[36]),
        .I2(tri_l1_b0_i_6_n_0),
        .I3(tri_l1_b14_i_2_n_0),
        .I4(tri_l1_b18_i_3_n_0),
        .I5(tri_l1_b18_i_4_n_0),
        .O(I229_out));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b18_i_2
       (.I0(s[38]),
        .I1(s[39]),
        .O(tri_l1_b18_i_2_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b18_i_3
       (.I0(s[12]),
        .I1(s[15]),
        .I2(s[14]),
        .I3(s[13]),
        .I4(s[11]),
        .O(tri_l1_b18_i_3_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b18_i_4
       (.I0(tri_l1_b5_i_2_n_0),
        .I1(s[33]),
        .I2(s[32]),
        .I3(s[34]),
        .I4(s[35]),
        .O(tri_l1_b18_i_4_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b19
       (.I0(I227_out),
        .I1(I229_out),
        .I2(I231_out),
        .O(x_nl1_19));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b19_i_1
       (.I0(tri_l1_b0_i_6_n_0),
        .I1(tri_l1_b13_i_2_n_0),
        .I2(tri_l1_b19_i_2_n_0),
        .O(I231_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b19_i_2
       (.I0(s[11]),
        .I1(s[13]),
        .I2(s[14]),
        .I3(s[15]),
        .I4(s[12]),
        .I5(s[10]),
        .O(tri_l1_b19_i_2_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b1_i_1
       (.I0(tri_l1_b0_i_7_n_0),
        .I1(tri_l1_b0_i_6_n_0),
        .I2(tri_l1_b1_i_2_n_0),
        .O(I22_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b1_i_2
       (.I0(tri_l1_b0_i_5_n_0),
        .I1(s[31]),
        .I2(s[30]),
        .I3(s[29]),
        .I4(s[28]),
        .O(tri_l1_b1_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b2
       (.I0(I2),
        .I1(I22_out),
        .I2(I24_out),
        .O(x_nl1_2));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b20
       (.I0(I229_out),
        .I1(I231_out),
        .I2(I233_out),
        .O(x_nl1_20));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b20_i_1
       (.I0(tri_l1_b18_i_2_n_0),
        .I1(s[37]),
        .I2(tri_l1_b0_i_6_n_0),
        .I3(tri_l1_b14_i_2_n_0),
        .I4(tri_l1_b20_i_2_n_0),
        .I5(tri_l1_b18_i_4_n_0),
        .O(I233_out));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b20_i_2
       (.I0(tri_l1_b19_i_2_n_0),
        .I1(s[9]),
        .O(tri_l1_b20_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b21
       (.I0(I231_out),
        .I1(I233_out),
        .I2(I235_out),
        .O(x_nl1_21));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b21_i_1
       (.I0(tri_l1_b0_i_6_n_0),
        .I1(tri_l1_b13_i_2_n_0),
        .I2(s[8]),
        .I3(tri_l1_b19_i_2_n_0),
        .I4(s[9]),
        .O(I235_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b22
       (.I0(I233_out),
        .I1(I235_out),
        .I2(I237_out),
        .O(x_nl1_22));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b22_i_1
       (.I0(s[34]),
        .I1(tri_l1_b22_i_2_n_0),
        .I2(tri_l1_b22_i_3_n_0),
        .I3(tri_l1_b22_i_4_n_0),
        .I4(tri_l1_b14_i_2_n_0),
        .I5(tri_l1_b0_i_6_n_0),
        .O(I237_out));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b22_i_2
       (.I0(s[33]),
        .I1(s[32]),
        .O(tri_l1_b22_i_2_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b22_i_3
       (.I0(s[8]),
        .I1(tri_l1_b19_i_2_n_0),
        .I2(s[9]),
        .I3(s[7]),
        .O(tri_l1_b22_i_3_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b22_i_4
       (.I0(tri_l1_b5_i_2_n_0),
        .I1(s[37]),
        .I2(s[36]),
        .I3(s[38]),
        .I4(s[39]),
        .O(tri_l1_b22_i_4_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b23
       (.I0(I235_out),
        .I1(I237_out),
        .I2(I239_out),
        .O(x_nl1_23));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b23_i_1
       (.I0(tri_l1_b0_i_6_n_0),
        .I1(tri_l1_b13_i_2_n_0),
        .I2(tri_l1_b23_i_2_n_0),
        .O(I239_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b23_i_2
       (.I0(s[7]),
        .I1(s[9]),
        .I2(tri_l1_b19_i_2_n_0),
        .I3(s[8]),
        .I4(s[6]),
        .O(tri_l1_b23_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b24
       (.I0(I237_out),
        .I1(I239_out),
        .I2(I241_out),
        .O(x_nl1_24));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b24_i_1
       (.I0(s[35]),
        .I1(tri_l1_b22_i_2_n_0),
        .I2(tri_l1_b24_i_2_n_0),
        .I3(tri_l1_b22_i_4_n_0),
        .I4(tri_l1_b14_i_2_n_0),
        .I5(tri_l1_b0_i_6_n_0),
        .O(I241_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b24_i_2
       (.I0(s[6]),
        .I1(s[8]),
        .I2(tri_l1_b19_i_2_n_0),
        .I3(s[9]),
        .I4(s[7]),
        .I5(s[5]),
        .O(tri_l1_b24_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b25
       (.I0(I239_out),
        .I1(I241_out),
        .I2(I243_out),
        .O(x_nl1_25));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b25_i_1
       (.I0(tri_l1_b0_i_6_n_0),
        .I1(tri_l1_b13_i_2_n_0),
        .I2(s[4]),
        .I3(tri_l1_b24_i_2_n_0),
        .O(I243_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b26
       (.I0(I241_out),
        .I1(I243_out),
        .I2(I245_out),
        .O(x_nl1_26));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b26_i_1
       (.I0(s[32]),
        .I1(tri_l1_b26_i_2_n_0),
        .I2(tri_l1_b26_i_3_n_0),
        .I3(tri_l1_b22_i_4_n_0),
        .I4(tri_l1_b14_i_2_n_0),
        .I5(tri_l1_b0_i_6_n_0),
        .O(I245_out));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b26_i_2
       (.I0(s[34]),
        .I1(s[35]),
        .O(tri_l1_b26_i_2_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b26_i_3
       (.I0(s[4]),
        .I1(tri_l1_b24_i_2_n_0),
        .I2(s[3]),
        .O(tri_l1_b26_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b27
       (.I0(I243_out),
        .I1(I245_out),
        .I2(I247_out),
        .O(x_nl1_27));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b27_i_1
       (.I0(tri_l1_b0_i_6_n_0),
        .I1(tri_l1_b13_i_2_n_0),
        .I2(s[2]),
        .I3(s[4]),
        .I4(tri_l1_b24_i_2_n_0),
        .I5(s[3]),
        .O(I247_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b28
       (.I0(I245_out),
        .I1(I247_out),
        .I2(I249_out),
        .O(x_nl1_28));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b28_i_1
       (.I0(s[33]),
        .I1(tri_l1_b26_i_2_n_0),
        .I2(tri_l1_b28_i_2_n_0),
        .I3(tri_l1_b22_i_4_n_0),
        .I4(tri_l1_b14_i_2_n_0),
        .I5(tri_l1_b0_i_6_n_0),
        .O(I249_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b28_i_2
       (.I0(s[2]),
        .I1(s[4]),
        .I2(tri_l1_b24_i_2_n_0),
        .I3(s[3]),
        .I4(s[1]),
        .O(tri_l1_b28_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b29
       (.I0(I247_out),
        .I1(I249_out),
        .I2(I250_out),
        .O(x_nl1_29));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b29_i_1
       (.I0(tri_l1_b0_i_6_n_0),
        .I1(tri_l1_b13_i_2_n_0),
        .I2(tri_l1_b29_i_2_n_0),
        .O(I250_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b29_i_2
       (.I0(s[1]),
        .I1(s[3]),
        .I2(tri_l1_b24_i_2_n_0),
        .I3(s[4]),
        .I4(s[2]),
        .I5(s[0]),
        .O(tri_l1_b29_i_2_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b2_i_1
       (.I0(tri_l1_b0_i_6_n_0),
        .I1(tri_l1_b1_i_2_n_0),
        .I2(s[44]),
        .I3(s[27]),
        .I4(tri_l1_b2_i_2_n_0),
        .O(I24_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b2_i_2
       (.I0(s[46]),
        .I1(s[47]),
        .I2(s[40]),
        .I3(s[41]),
        .I4(s[42]),
        .I5(s[43]),
        .O(tri_l1_b2_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b3
       (.I0(I22_out),
        .I1(I24_out),
        .I2(I25_out),
        .O(x_nl1_3));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b30
       (.I0(I249_out),
        .I1(I250_out),
        .I2(I251_out),
        .O(x_nl1_30));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b30_i_1
       (.I0(s[30]),
        .I1(tri_l1_b30_i_2_n_0),
        .I2(tri_l1_b30_i_3_n_0),
        .I3(tri_l1_b30_i_4_n_0),
        .I4(tri_l1_b14_i_2_n_0),
        .I5(tri_l1_b29_i_2_n_0),
        .O(I251_out));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b30_i_2
       (.I0(s[29]),
        .I1(s[28]),
        .O(tri_l1_b30_i_2_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b30_i_3
       (.I0(s[61]),
        .I1(s[59]),
        .I2(tri_l1_b31_i_2_n_0),
        .I3(s[60]),
        .I4(s[62]),
        .O(tri_l1_b30_i_3_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b30_i_4
       (.I0(tri_l1_b0_i_5_n_0),
        .I1(s[26]),
        .I2(s[27]),
        .I3(s[25]),
        .I4(s[24]),
        .O(tri_l1_b30_i_4_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b31
       (.I0(I250_out),
        .I1(I251_out),
        .I2(I252_out),
        .O(x_nl1_31));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b31_i_1
       (.I0(tri_l1_b29_i_2_n_0),
        .I1(tri_l1_b13_i_2_n_0),
        .I2(s[61]),
        .I3(s[59]),
        .I4(tri_l1_b31_i_2_n_0),
        .I5(s[60]),
        .O(I252_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b31_i_2
       (.I0(s[57]),
        .I1(s[55]),
        .I2(tri_l1_b37_i_2_n_0),
        .I3(s[54]),
        .I4(s[56]),
        .I5(s[58]),
        .O(tri_l1_b31_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b32
       (.I0(I251_out),
        .I1(I252_out),
        .I2(I253_out),
        .O(x_nl1_32));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b32_i_1
       (.I0(s[31]),
        .I1(tri_l1_b30_i_2_n_0),
        .I2(tri_l1_b32_i_2_n_0),
        .I3(tri_l1_b30_i_4_n_0),
        .I4(tri_l1_b14_i_2_n_0),
        .I5(tri_l1_b29_i_2_n_0),
        .O(I253_out));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b32_i_2
       (.I0(s[59]),
        .I1(tri_l1_b31_i_2_n_0),
        .I2(s[60]),
        .O(tri_l1_b32_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b33
       (.I0(I252_out),
        .I1(I253_out),
        .I2(I254_out),
        .O(x_nl1_33));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b33_i_1
       (.I0(tri_l1_b29_i_2_n_0),
        .I1(tri_l1_b13_i_2_n_0),
        .I2(s[59]),
        .I3(tri_l1_b31_i_2_n_0),
        .O(I254_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b34
       (.I0(I253_out),
        .I1(I254_out),
        .I2(I255_out),
        .O(x_nl1_34));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b34_i_1
       (.I0(s[28]),
        .I1(tri_l1_b0_i_8_n_0),
        .I2(tri_l1_b31_i_2_n_0),
        .I3(tri_l1_b30_i_4_n_0),
        .I4(tri_l1_b14_i_2_n_0),
        .I5(tri_l1_b29_i_2_n_0),
        .O(I255_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b35
       (.I0(I254_out),
        .I1(I255_out),
        .I2(I256_out),
        .O(x_nl1_35));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b35_i_1
       (.I0(tri_l1_b29_i_2_n_0),
        .I1(tri_l1_b13_i_2_n_0),
        .I2(tri_l1_b35_i_2_n_0),
        .O(I256_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b35_i_2
       (.I0(s[56]),
        .I1(s[54]),
        .I2(tri_l1_b37_i_2_n_0),
        .I3(s[55]),
        .I4(s[57]),
        .O(tri_l1_b35_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b36
       (.I0(I255_out),
        .I1(I256_out),
        .I2(I257_out),
        .O(x_nl1_36));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b36_i_1
       (.I0(s[29]),
        .I1(tri_l1_b0_i_8_n_0),
        .I2(tri_l1_b36_i_2_n_0),
        .I3(tri_l1_b30_i_4_n_0),
        .I4(tri_l1_b14_i_2_n_0),
        .I5(tri_l1_b29_i_2_n_0),
        .O(I257_out));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b36_i_2
       (.I0(s[55]),
        .I1(tri_l1_b37_i_2_n_0),
        .I2(s[54]),
        .I3(s[56]),
        .O(tri_l1_b36_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b37
       (.I0(I256_out),
        .I1(I257_out),
        .I2(I258_out),
        .O(x_nl1_37));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b37_i_1
       (.I0(tri_l1_b29_i_2_n_0),
        .I1(tri_l1_b13_i_2_n_0),
        .I2(s[55]),
        .I3(tri_l1_b37_i_2_n_0),
        .I4(s[54]),
        .O(I258_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b37_i_2
       (.I0(s[52]),
        .I1(s[50]),
        .I2(s[48]),
        .I3(s[49]),
        .I4(s[51]),
        .I5(s[53]),
        .O(tri_l1_b37_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b38
       (.I0(I257_out),
        .I1(I258_out),
        .I2(I259_out),
        .O(x_nl1_38));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b38_i_1
       (.I0(tri_l1_b38_i_2_n_0),
        .I1(s[26]),
        .I2(tri_l1_b29_i_2_n_0),
        .I3(tri_l1_b14_i_2_n_0),
        .I4(tri_l1_b38_i_3_n_0),
        .I5(tri_l1_b1_i_2_n_0),
        .O(I259_out));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b38_i_2
       (.I0(s[25]),
        .I1(s[24]),
        .O(tri_l1_b38_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b38_i_3
       (.I0(tri_l1_b37_i_2_n_0),
        .I1(s[54]),
        .O(tri_l1_b38_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b39
       (.I0(I258_out),
        .I1(I259_out),
        .I2(I260_out),
        .O(x_nl1_39));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b39_i_1
       (.I0(tri_l1_b29_i_2_n_0),
        .I1(tri_l1_b13_i_2_n_0),
        .I2(tri_l1_b37_i_2_n_0),
        .O(I260_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b3_i_1
       (.I0(tri_l1_b0_i_7_n_0),
        .I1(tri_l1_b0_i_6_n_0),
        .I2(s[26]),
        .I3(s[27]),
        .I4(tri_l1_b1_i_2_n_0),
        .O(I25_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b4
       (.I0(I24_out),
        .I1(I25_out),
        .I2(I27_out),
        .O(x_nl1_4));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b40
       (.I0(I259_out),
        .I1(I260_out),
        .I2(I261_out),
        .O(x_nl1_40));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b40_i_1
       (.I0(tri_l1_b38_i_2_n_0),
        .I1(s[27]),
        .I2(tri_l1_b29_i_2_n_0),
        .I3(tri_l1_b14_i_2_n_0),
        .I4(tri_l1_b40_i_2_n_0),
        .I5(tri_l1_b1_i_2_n_0),
        .O(I261_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b40_i_2
       (.I0(s[51]),
        .I1(s[49]),
        .I2(s[48]),
        .I3(s[50]),
        .I4(s[52]),
        .O(tri_l1_b40_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b41
       (.I0(I260_out),
        .I1(I261_out),
        .I2(I262_out),
        .O(x_nl1_41));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b41_i_1
       (.I0(tri_l1_b29_i_2_n_0),
        .I1(tri_l1_b13_i_2_n_0),
        .I2(s[51]),
        .I3(s[49]),
        .I4(s[48]),
        .I5(s[50]),
        .O(I262_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b42
       (.I0(I261_out),
        .I1(I262_out),
        .I2(I263_out),
        .O(x_nl1_42));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b42_i_1
       (.I0(s[24]),
        .I1(tri_l1_b42_i_2_n_0),
        .I2(tri_l1_b29_i_2_n_0),
        .I3(tri_l1_b14_i_2_n_0),
        .I4(tri_l1_b4_i_2_n_0),
        .O(I263_out));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b42_i_2
       (.I0(s[49]),
        .I1(s[48]),
        .I2(s[50]),
        .O(tri_l1_b42_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b43
       (.I0(I262_out),
        .I1(I263_out),
        .I2(I264_out),
        .O(x_nl1_43));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b43_i_1
       (.I0(tri_l1_b29_i_2_n_0),
        .I1(tri_l1_b13_i_2_n_0),
        .I2(s[49]),
        .I3(s[48]),
        .O(I264_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b44
       (.I0(I263_out),
        .I1(I264_out),
        .I2(I265_out),
        .O(x_nl1_44));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b44_i_1
       (.I0(s[48]),
        .I1(s[25]),
        .I2(tri_l1_b29_i_2_n_0),
        .I3(tri_l1_b14_i_2_n_0),
        .I4(tri_l1_b4_i_2_n_0),
        .O(I265_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b45
       (.I0(I264_out),
        .I1(I265_out),
        .I2(I266_out),
        .O(x_nl1_45));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b45_i_1
       (.I0(tri_l1_b13_i_2_n_0),
        .I1(tri_l1_b29_i_2_n_0),
        .O(I266_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b46
       (.I0(I265_out),
        .I1(I266_out),
        .I2(I267_out),
        .O(x_nl1_46));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b46_i_1
       (.I0(s[22]),
        .I1(s[46]),
        .I2(tri_l1_b6_i_3_n_0),
        .I3(tri_l1_b29_i_2_n_0),
        .I4(tri_l1_b46_i_2_n_0),
        .I5(tri_l1_b46_i_3_n_0),
        .O(I267_out));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b46_i_2
       (.I0(s[17]),
        .I1(s[16]),
        .I2(s[19]),
        .I3(s[18]),
        .O(tri_l1_b46_i_2_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b46_i_3
       (.I0(s[44]),
        .I1(s[45]),
        .I2(tri_l1_b49_i_2_n_0),
        .I3(s[20]),
        .I4(s[21]),
        .O(tri_l1_b46_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b47
       (.I0(I266_out),
        .I1(I267_out),
        .I2(I268_out),
        .O(x_nl1_47));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b47_i_1
       (.I0(tri_l1_b47_i_2_n_0),
        .I1(tri_l1_b29_i_2_n_0),
        .I2(tri_l1_b5_i_2_n_0),
        .I3(tri_l1_b0_i_5_n_0),
        .I4(tri_l1_b0_i_4_n_0),
        .O(I268_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b47_i_2
       (.I0(s[18]),
        .I1(s[19]),
        .I2(s[16]),
        .I3(s[17]),
        .I4(tri_l1_b9_i_2_n_0),
        .O(tri_l1_b47_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b48
       (.I0(I267_out),
        .I1(I268_out),
        .I2(I269_out),
        .O(x_nl1_48));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b48_i_1
       (.I0(s[23]),
        .I1(s[44]),
        .I2(tri_l1_b6_i_3_n_0),
        .I3(tri_l1_b29_i_2_n_0),
        .I4(tri_l1_b46_i_2_n_0),
        .I5(tri_l1_b48_i_2_n_0),
        .O(I269_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b48_i_2
       (.I0(s[40]),
        .I1(s[41]),
        .I2(s[42]),
        .I3(s[43]),
        .I4(s[20]),
        .I5(s[21]),
        .O(tri_l1_b48_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b49
       (.I0(I268_out),
        .I1(I269_out),
        .I2(I270_out),
        .O(x_nl1_49));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b49_i_1
       (.I0(tri_l1_b47_i_2_n_0),
        .I1(tri_l1_b29_i_2_n_0),
        .I2(tri_l1_b5_i_2_n_0),
        .I3(tri_l1_b0_i_5_n_0),
        .I4(tri_l1_b49_i_2_n_0),
        .O(I270_out));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b49_i_2
       (.I0(s[43]),
        .I1(s[42]),
        .I2(s[41]),
        .I3(s[40]),
        .O(tri_l1_b49_i_2_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b4_i_1
       (.I0(tri_l1_b0_i_6_n_0),
        .I1(tri_l1_b4_i_2_n_0),
        .I2(s[25]),
        .I3(s[45]),
        .I4(tri_l1_b2_i_2_n_0),
        .O(I27_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b4_i_2
       (.I0(s[28]),
        .I1(s[29]),
        .I2(tri_l1_b0_i_8_n_0),
        .I3(tri_l1_b0_i_5_n_0),
        .I4(s[27]),
        .I5(s[26]),
        .O(tri_l1_b4_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b5
       (.I0(I25_out),
        .I1(I27_out),
        .I2(I28_out),
        .O(x_nl1_5));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b50
       (.I0(I269_out),
        .I1(I270_out),
        .I2(I271_out),
        .O(x_nl1_50));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b50_i_1
       (.I0(s[20]),
        .I1(s[42]),
        .I2(tri_l1_b6_i_3_n_0),
        .I3(tri_l1_b29_i_2_n_0),
        .I4(tri_l1_b46_i_2_n_0),
        .I5(tri_l1_b8_i_2_n_0),
        .O(I271_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b51
       (.I0(I270_out),
        .I1(I271_out),
        .I2(I272_out),
        .O(x_nl1_51));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b51_i_1
       (.I0(s[63]),
        .I1(s[40]),
        .I2(s[41]),
        .I3(tri_l1_b47_i_2_n_0),
        .I4(tri_l1_b29_i_2_n_0),
        .I5(tri_l1_b6_i_3_n_0),
        .O(I272_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b52
       (.I0(I271_out),
        .I1(I272_out),
        .I2(I273_out),
        .O(x_nl1_52));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b52_i_1
       (.I0(s[40]),
        .I1(s[21]),
        .I2(tri_l1_b52_i_2_n_0),
        .I3(tri_l1_b6_i_3_n_0),
        .I4(tri_l1_b29_i_2_n_0),
        .I5(tri_l1_b46_i_2_n_0),
        .O(I273_out));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b52_i_2
       (.I0(s[23]),
        .I1(s[22]),
        .O(tri_l1_b52_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b53
       (.I0(I272_out),
        .I1(I273_out),
        .I2(I274_out),
        .O(x_nl1_53));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b53_i_1
       (.I0(tri_l1_b0_i_5_n_0),
        .I1(tri_l1_b5_i_2_n_0),
        .I2(tri_l1_b29_i_2_n_0),
        .I3(tri_l1_b47_i_2_n_0),
        .O(I274_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b54
       (.I0(I273_out),
        .I1(I274_out),
        .I2(I275_out),
        .O(x_nl1_54));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b54_i_1
       (.I0(tri_l1_b29_i_2_n_0),
        .I1(tri_l1_b14_i_3_n_0),
        .I2(s[38]),
        .I3(s[18]),
        .I4(tri_l1_b54_i_2_n_0),
        .O(I275_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b54_i_2
       (.I0(s[17]),
        .I1(s[16]),
        .I2(s[23]),
        .I3(s[22]),
        .I4(s[21]),
        .I5(s[20]),
        .O(tri_l1_b54_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b55
       (.I0(I274_out),
        .I1(I275_out),
        .I2(I276_out),
        .O(x_nl1_55));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b55_i_1
       (.I0(tri_l1_b47_i_2_n_0),
        .I1(tri_l1_b29_i_2_n_0),
        .I2(s[37]),
        .I3(s[36]),
        .I4(tri_l1_b18_i_4_n_0),
        .O(I276_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b56
       (.I0(I275_out),
        .I1(I276_out),
        .I2(I277_out),
        .O(x_nl1_56));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b56_i_1
       (.I0(tri_l1_b29_i_2_n_0),
        .I1(tri_l1_b18_i_4_n_0),
        .I2(s[36]),
        .I3(s[19]),
        .I4(tri_l1_b54_i_2_n_0),
        .O(I277_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b57
       (.I0(I276_out),
        .I1(I277_out),
        .I2(I278_out),
        .O(x_nl1_57));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b57_i_1
       (.I0(tri_l1_b47_i_2_n_0),
        .I1(tri_l1_b29_i_2_n_0),
        .I2(tri_l1_b18_i_4_n_0),
        .O(I278_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b58
       (.I0(I277_out),
        .I1(I278_out),
        .I2(I279_out),
        .O(x_nl1_58));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b58_i_1
       (.I0(tri_l1_b29_i_2_n_0),
        .I1(tri_l1_b11_i_2_n_0),
        .I2(s[34]),
        .I3(s[16]),
        .I4(tri_l1_b5_i_2_n_0),
        .I5(tri_l1_b22_i_2_n_0),
        .O(I279_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b59
       (.I0(I278_out),
        .I1(I279_out),
        .I2(I280_out),
        .O(x_nl1_59));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b59_i_1
       (.I0(s[33]),
        .I1(s[32]),
        .I2(tri_l1_b5_i_2_n_0),
        .I3(tri_l1_b47_i_2_n_0),
        .I4(tri_l1_b29_i_2_n_0),
        .O(I280_out));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b5_i_1
       (.I0(tri_l1_b0_i_5_n_0),
        .I1(tri_l1_b5_i_2_n_0),
        .I2(tri_l1_b0_i_6_n_0),
        .I3(tri_l1_b0_i_7_n_0),
        .O(I28_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b5_i_2
       (.I0(s[26]),
        .I1(s[27]),
        .I2(s[25]),
        .I3(s[24]),
        .I4(tri_l1_b0_i_8_n_0),
        .I5(tri_l1_b30_i_2_n_0),
        .O(tri_l1_b5_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b6
       (.I0(I27_out),
        .I1(I28_out),
        .I2(I210_out),
        .O(x_nl1_6));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b60
       (.I0(I279_out),
        .I1(I280_out),
        .I2(I281_out),
        .O(x_nl1_60));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b60_i_1
       (.I0(s[32]),
        .I1(s[17]),
        .I2(tri_l1_b11_i_2_n_0),
        .I3(tri_l1_b5_i_2_n_0),
        .I4(tri_l1_b29_i_2_n_0),
        .O(I281_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b61
       (.I0(I280_out),
        .I1(I281_out),
        .I2(I282_out),
        .O(x_nl1_61));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b61_i_1
       (.I0(tri_l1_b47_i_2_n_0),
        .I1(tri_l1_b29_i_2_n_0),
        .I2(tri_l1_b5_i_2_n_0),
        .O(I282_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b6_i_1
       (.I0(s[42]),
        .I1(s[23]),
        .I2(tri_l1_b6_i_2_n_0),
        .I3(tri_l1_b6_i_3_n_0),
        .I4(tri_l1_b0_i_6_n_0),
        .I5(tri_l1_b6_i_4_n_0),
        .O(I210_out));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b6_i_2
       (.I0(s[40]),
        .I1(s[41]),
        .O(tri_l1_b6_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b6_i_3
       (.I0(tri_l1_b0_i_5_n_0),
        .I1(tri_l1_b5_i_2_n_0),
        .O(tri_l1_b6_i_3_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b6_i_4
       (.I0(s[46]),
        .I1(s[47]),
        .I2(s[45]),
        .I3(s[44]),
        .O(tri_l1_b6_i_4_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b7
       (.I0(I28_out),
        .I1(I210_out),
        .I2(I211_out),
        .O(x_nl1_7));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b7_i_1
       (.I0(tri_l1_b0_i_7_n_0),
        .I1(tri_l1_b0_i_6_n_0),
        .I2(tri_l1_b5_i_2_n_0),
        .I3(tri_l1_b0_i_5_n_0),
        .I4(s[22]),
        .I5(s[23]),
        .O(I211_out));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b8
       (.I0(I210_out),
        .I1(I211_out),
        .I2(I213_out),
        .O(x_nl1_8));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b8_i_1
       (.I0(s[21]),
        .I1(s[43]),
        .I2(tri_l1_b6_i_3_n_0),
        .I3(tri_l1_b0_i_6_n_0),
        .I4(tri_l1_b6_i_4_n_0),
        .I5(tri_l1_b8_i_2_n_0),
        .O(I213_out));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b8_i_2
       (.I0(s[41]),
        .I1(s[40]),
        .I2(s[22]),
        .I3(s[23]),
        .O(tri_l1_b8_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l1_b9
       (.I0(I211_out),
        .I1(I213_out),
        .I2(I214_out),
        .O(x_nl1_9));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b9_i_1
       (.I0(tri_l1_b0_i_7_n_0),
        .I1(tri_l1_b0_i_6_n_0),
        .I2(tri_l1_b5_i_2_n_0),
        .I3(tri_l1_b0_i_5_n_0),
        .I4(tri_l1_b9_i_2_n_0),
        .O(I214_out));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b9_i_2
       (.I0(s[20]),
        .I1(s[21]),
        .I2(s[22]),
        .I3(s[23]),
        .O(tri_l1_b9_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b10
       (.I0(x_nl1_10),
        .I1(x_nl1_9),
        .I2(x_nl1_8),
        .O(tri_l2_b10_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b11
       (.I0(x_nl1_11),
        .I1(x_nl1_10),
        .I2(x_nl1_9),
        .O(tri_l2_b11_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b12
       (.I0(x_nl1_12),
        .I1(x_nl1_11),
        .I2(x_nl1_10),
        .O(tri_l2_b12_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b13
       (.I0(x_nl1_13),
        .I1(x_nl1_12),
        .I2(x_nl1_11),
        .O(tri_l2_b13_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b14
       (.I0(x_nl1_14),
        .I1(x_nl1_13),
        .I2(x_nl1_12),
        .O(tri_l2_b14_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b15
       (.I0(x_nl1_15),
        .I1(x_nl1_14),
        .I2(x_nl1_13),
        .O(tri_l2_b15_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b16
       (.I0(x_nl1_16),
        .I1(x_nl1_15),
        .I2(x_nl1_14),
        .O(tri_l2_b16_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b17
       (.I0(x_nl1_17),
        .I1(x_nl1_16),
        .I2(x_nl1_15),
        .O(tri_l2_b17_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b18
       (.I0(x_nl1_18),
        .I1(x_nl1_17),
        .I2(x_nl1_16),
        .O(tri_l2_b18_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b19
       (.I0(x_nl1_19),
        .I1(x_nl1_18),
        .I2(x_nl1_17),
        .O(tri_l2_b19_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b2
       (.I0(x_nl1_2),
        .I1(x_nl1_1),
        .I2(x_nl1_0),
        .O(tri_l2_b2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b20
       (.I0(x_nl1_20),
        .I1(x_nl1_19),
        .I2(x_nl1_18),
        .O(tri_l2_b20_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b21
       (.I0(x_nl1_21),
        .I1(x_nl1_20),
        .I2(x_nl1_19),
        .O(tri_l2_b21_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b22
       (.I0(x_nl1_22),
        .I1(x_nl1_21),
        .I2(x_nl1_20),
        .O(tri_l2_b22_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b23
       (.I0(x_nl1_23),
        .I1(x_nl1_22),
        .I2(x_nl1_21),
        .O(tri_l2_b23_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b24
       (.I0(x_nl1_24),
        .I1(x_nl1_23),
        .I2(x_nl1_22),
        .O(tri_l2_b24_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b25
       (.I0(x_nl1_25),
        .I1(x_nl1_24),
        .I2(x_nl1_23),
        .O(tri_l2_b25_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b26
       (.I0(x_nl1_26),
        .I1(x_nl1_25),
        .I2(x_nl1_24),
        .O(tri_l2_b26_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b27
       (.I0(x_nl1_27),
        .I1(x_nl1_26),
        .I2(x_nl1_25),
        .O(tri_l2_b27_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b28
       (.I0(x_nl1_28),
        .I1(x_nl1_27),
        .I2(x_nl1_26),
        .O(tri_l2_b28_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b29
       (.I0(x_nl1_29),
        .I1(x_nl1_28),
        .I2(x_nl1_27),
        .O(tri_l2_b29_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b3
       (.I0(x_nl1_3),
        .I1(x_nl1_2),
        .I2(x_nl1_1),
        .O(tri_l2_b3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b30
       (.I0(x_nl1_30),
        .I1(x_nl1_29),
        .I2(x_nl1_28),
        .O(tri_l2_b30_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b31
       (.I0(x_nl1_31),
        .I1(x_nl1_30),
        .I2(x_nl1_29),
        .O(tri_l2_b31_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b32
       (.I0(x_nl1_32),
        .I1(x_nl1_31),
        .I2(x_nl1_30),
        .O(tri_l2_b32_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b33
       (.I0(x_nl1_33),
        .I1(x_nl1_32),
        .I2(x_nl1_31),
        .O(tri_l2_b33_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b34
       (.I0(x_nl1_34),
        .I1(x_nl1_33),
        .I2(x_nl1_32),
        .O(tri_l2_b34_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b35
       (.I0(x_nl1_35),
        .I1(x_nl1_34),
        .I2(x_nl1_33),
        .O(tri_l2_b35_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b36
       (.I0(x_nl1_36),
        .I1(x_nl1_35),
        .I2(x_nl1_34),
        .O(tri_l2_b36_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b37
       (.I0(x_nl1_37),
        .I1(x_nl1_36),
        .I2(x_nl1_35),
        .O(tri_l2_b37_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b38
       (.I0(x_nl1_38),
        .I1(x_nl1_37),
        .I2(x_nl1_36),
        .O(tri_l2_b38_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b39
       (.I0(x_nl1_39),
        .I1(x_nl1_38),
        .I2(x_nl1_37),
        .O(tri_l2_b39_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b4
       (.I0(x_nl1_4),
        .I1(x_nl1_3),
        .I2(x_nl1_2),
        .O(tri_l2_b4_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b40
       (.I0(x_nl1_40),
        .I1(x_nl1_39),
        .I2(x_nl1_38),
        .O(tri_l2_b40_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b41
       (.I0(x_nl1_41),
        .I1(x_nl1_40),
        .I2(x_nl1_39),
        .O(tri_l2_b41_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b42
       (.I0(x_nl1_42),
        .I1(x_nl1_41),
        .I2(x_nl1_40),
        .O(tri_l2_b42_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b43
       (.I0(x_nl1_43),
        .I1(x_nl1_42),
        .I2(x_nl1_41),
        .O(tri_l2_b43_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b44
       (.I0(x_nl1_44),
        .I1(x_nl1_43),
        .I2(x_nl1_42),
        .O(tri_l2_b44_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b45
       (.I0(x_nl1_45),
        .I1(x_nl1_44),
        .I2(x_nl1_43),
        .O(tri_l2_b45_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b46
       (.I0(x_nl1_46),
        .I1(x_nl1_45),
        .I2(x_nl1_44),
        .O(tri_l2_b46_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b47
       (.I0(x_nl1_47),
        .I1(x_nl1_46),
        .I2(x_nl1_45),
        .O(tri_l2_b47_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b48
       (.I0(x_nl1_48),
        .I1(x_nl1_47),
        .I2(x_nl1_46),
        .O(tri_l2_b48_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b49
       (.I0(x_nl1_49),
        .I1(x_nl1_48),
        .I2(x_nl1_47),
        .O(tri_l2_b49_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b5
       (.I0(x_nl1_5),
        .I1(x_nl1_4),
        .I2(x_nl1_3),
        .O(tri_l2_b5_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b50
       (.I0(x_nl1_50),
        .I1(x_nl1_49),
        .I2(x_nl1_48),
        .O(tri_l2_b50_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b51
       (.I0(x_nl1_51),
        .I1(x_nl1_50),
        .I2(x_nl1_49),
        .O(tri_l2_b51_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b52
       (.I0(x_nl1_52),
        .I1(x_nl1_51),
        .I2(x_nl1_50),
        .O(tri_l2_b52_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b53
       (.I0(x_nl1_53),
        .I1(x_nl1_52),
        .I2(x_nl1_51),
        .O(tri_l2_b53_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b54
       (.I0(x_nl1_54),
        .I1(x_nl1_53),
        .I2(x_nl1_52),
        .O(tri_l2_b54_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b55
       (.I0(x_nl1_55),
        .I1(x_nl1_54),
        .I2(x_nl1_53),
        .O(tri_l2_b55_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b56
       (.I0(x_nl1_56),
        .I1(x_nl1_55),
        .I2(x_nl1_54),
        .O(tri_l2_b56_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b57
       (.I0(x_nl1_57),
        .I1(x_nl1_56),
        .I2(x_nl1_55),
        .O(tri_l2_b57_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b58
       (.I0(x_nl1_58),
        .I1(x_nl1_57),
        .I2(x_nl1_56),
        .O(tri_l2_b58_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b59
       (.I0(x_nl1_59),
        .I1(x_nl1_58),
        .I2(x_nl1_57),
        .O(tri_l2_b59_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b6
       (.I0(x_nl1_6),
        .I1(x_nl1_5),
        .I2(x_nl1_4),
        .O(tri_l2_b6_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b60
       (.I0(x_nl1_60),
        .I1(x_nl1_59),
        .I2(x_nl1_58),
        .O(tri_l2_b60_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b61
       (.I0(x_nl1_61),
        .I1(x_nl1_60),
        .I2(x_nl1_59),
        .O(tri_l2_b61_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b62
       (.I0(I281_out),
        .I1(x_nl1_61),
        .I2(x_nl1_60),
        .O(tri_l2_b62_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b63
       (.I0(I282_out),
        .I1(I281_out),
        .I2(x_nl1_61),
        .O(O));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b7
       (.I0(x_nl1_7),
        .I1(x_nl1_6),
        .I2(x_nl1_5),
        .O(tri_l2_b7_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b8
       (.I0(x_nl1_8),
        .I1(x_nl1_7),
        .I2(x_nl1_6),
        .O(tri_l2_b8_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    tri_l2_b9
       (.I0(x_nl1_9),
        .I1(x_nl1_8),
        .I2(x_nl1_7),
        .O(tri_l2_b9_n_0));
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[0]_i_1 
       (.I0(a[0]),
        .I1(x_nl1_0),
        .I2(load),
        .O(p_1_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[10]_i_1 
       (.I0(a[10]),
        .I1(tri_l2_b10_n_0),
        .I2(load),
        .O(p_1_in[10]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[11]_i_1 
       (.I0(a[11]),
        .I1(tri_l2_b11_n_0),
        .I2(load),
        .O(p_1_in[11]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[12]_i_1 
       (.I0(a[12]),
        .I1(tri_l2_b12_n_0),
        .I2(load),
        .O(p_1_in[12]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[13]_i_1 
       (.I0(a[13]),
        .I1(tri_l2_b13_n_0),
        .I2(load),
        .O(p_1_in[13]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[14]_i_1 
       (.I0(a[14]),
        .I1(tri_l2_b14_n_0),
        .I2(load),
        .O(p_1_in[14]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[15]_i_1 
       (.I0(a[15]),
        .I1(tri_l2_b15_n_0),
        .I2(load),
        .O(p_1_in[15]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[16]_i_1 
       (.I0(a[16]),
        .I1(tri_l2_b16_n_0),
        .I2(load),
        .O(p_1_in[16]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[17]_i_1 
       (.I0(a[17]),
        .I1(tri_l2_b17_n_0),
        .I2(load),
        .O(p_1_in[17]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[18]_i_1 
       (.I0(a[18]),
        .I1(tri_l2_b18_n_0),
        .I2(load),
        .O(p_1_in[18]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[19]_i_1 
       (.I0(a[19]),
        .I1(tri_l2_b19_n_0),
        .I2(load),
        .O(p_1_in[19]));
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[1]_i_1 
       (.I0(a[1]),
        .I1(x_nl1_1),
        .I2(load),
        .O(p_1_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[20]_i_1 
       (.I0(a[20]),
        .I1(tri_l2_b20_n_0),
        .I2(load),
        .O(p_1_in[20]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[21]_i_1 
       (.I0(a[21]),
        .I1(tri_l2_b21_n_0),
        .I2(load),
        .O(p_1_in[21]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[22]_i_1 
       (.I0(a[22]),
        .I1(tri_l2_b22_n_0),
        .I2(load),
        .O(p_1_in[22]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[23]_i_1 
       (.I0(a[23]),
        .I1(tri_l2_b23_n_0),
        .I2(load),
        .O(p_1_in[23]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[24]_i_1 
       (.I0(a[24]),
        .I1(tri_l2_b24_n_0),
        .I2(load),
        .O(p_1_in[24]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[25]_i_1 
       (.I0(a[25]),
        .I1(tri_l2_b25_n_0),
        .I2(load),
        .O(p_1_in[25]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[26]_i_1 
       (.I0(a[26]),
        .I1(tri_l2_b26_n_0),
        .I2(load),
        .O(p_1_in[26]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[27]_i_1 
       (.I0(a[27]),
        .I1(tri_l2_b27_n_0),
        .I2(load),
        .O(p_1_in[27]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[28]_i_1 
       (.I0(a[28]),
        .I1(tri_l2_b28_n_0),
        .I2(load),
        .O(p_1_in[28]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[29]_i_1 
       (.I0(a[29]),
        .I1(tri_l2_b29_n_0),
        .I2(load),
        .O(p_1_in[29]));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[2]_i_1 
       (.I0(a[2]),
        .I1(tri_l2_b2_n_0),
        .I2(load),
        .O(p_1_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[30]_i_1 
       (.I0(a[30]),
        .I1(tri_l2_b30_n_0),
        .I2(load),
        .O(p_1_in[30]));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[31]_i_1 
       (.I0(a[31]),
        .I1(tri_l2_b31_n_0),
        .I2(load),
        .O(p_1_in[31]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[32]_i_1 
       (.I0(a[32]),
        .I1(tri_l2_b32_n_0),
        .I2(load),
        .O(p_1_in[32]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[33]_i_1 
       (.I0(a[33]),
        .I1(tri_l2_b33_n_0),
        .I2(load),
        .O(p_1_in[33]));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[34]_i_1 
       (.I0(a[34]),
        .I1(tri_l2_b34_n_0),
        .I2(load),
        .O(p_1_in[34]));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[35]_i_1 
       (.I0(a[35]),
        .I1(tri_l2_b35_n_0),
        .I2(load),
        .O(p_1_in[35]));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[36]_i_1 
       (.I0(a[36]),
        .I1(tri_l2_b36_n_0),
        .I2(load),
        .O(p_1_in[36]));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[37]_i_1 
       (.I0(a[37]),
        .I1(tri_l2_b37_n_0),
        .I2(load),
        .O(p_1_in[37]));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[38]_i_1 
       (.I0(a[38]),
        .I1(tri_l2_b38_n_0),
        .I2(load),
        .O(p_1_in[38]));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[39]_i_1 
       (.I0(a[39]),
        .I1(tri_l2_b39_n_0),
        .I2(load),
        .O(p_1_in[39]));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[3]_i_1 
       (.I0(a[3]),
        .I1(tri_l2_b3_n_0),
        .I2(load),
        .O(p_1_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[40]_i_1 
       (.I0(a[40]),
        .I1(tri_l2_b40_n_0),
        .I2(load),
        .O(p_1_in[40]));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[41]_i_1 
       (.I0(a[41]),
        .I1(tri_l2_b41_n_0),
        .I2(load),
        .O(p_1_in[41]));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[42]_i_1 
       (.I0(a[42]),
        .I1(tri_l2_b42_n_0),
        .I2(load),
        .O(p_1_in[42]));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[43]_i_1 
       (.I0(a[43]),
        .I1(tri_l2_b43_n_0),
        .I2(load),
        .O(p_1_in[43]));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[44]_i_1 
       (.I0(a[44]),
        .I1(tri_l2_b44_n_0),
        .I2(load),
        .O(p_1_in[44]));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[45]_i_1 
       (.I0(a[45]),
        .I1(tri_l2_b45_n_0),
        .I2(load),
        .O(p_1_in[45]));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[46]_i_1 
       (.I0(a[46]),
        .I1(tri_l2_b46_n_0),
        .I2(load),
        .O(p_1_in[46]));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[47]_i_1 
       (.I0(a[47]),
        .I1(tri_l2_b47_n_0),
        .I2(load),
        .O(p_1_in[47]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[48]_i_1 
       (.I0(a[48]),
        .I1(tri_l2_b48_n_0),
        .I2(load),
        .O(p_1_in[48]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[49]_i_1 
       (.I0(a[49]),
        .I1(tri_l2_b49_n_0),
        .I2(load),
        .O(p_1_in[49]));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[4]_i_1 
       (.I0(a[4]),
        .I1(tri_l2_b4_n_0),
        .I2(load),
        .O(p_1_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[50]_i_1 
       (.I0(a[50]),
        .I1(tri_l2_b50_n_0),
        .I2(load),
        .O(p_1_in[50]));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[51]_i_1 
       (.I0(a[51]),
        .I1(tri_l2_b51_n_0),
        .I2(load),
        .O(p_1_in[51]));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[52]_i_1 
       (.I0(a[52]),
        .I1(tri_l2_b52_n_0),
        .I2(load),
        .O(p_1_in[52]));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[53]_i_1 
       (.I0(a[53]),
        .I1(tri_l2_b53_n_0),
        .I2(load),
        .O(p_1_in[53]));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[54]_i_1 
       (.I0(a[54]),
        .I1(tri_l2_b54_n_0),
        .I2(load),
        .O(p_1_in[54]));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[55]_i_1 
       (.I0(a[55]),
        .I1(tri_l2_b55_n_0),
        .I2(load),
        .O(p_1_in[55]));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[56]_i_1 
       (.I0(a[56]),
        .I1(tri_l2_b56_n_0),
        .I2(load),
        .O(p_1_in[56]));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[57]_i_1 
       (.I0(a[57]),
        .I1(tri_l2_b57_n_0),
        .I2(load),
        .O(p_1_in[57]));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[58]_i_1 
       (.I0(a[58]),
        .I1(tri_l2_b58_n_0),
        .I2(load),
        .O(p_1_in[58]));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[59]_i_1 
       (.I0(a[59]),
        .I1(tri_l2_b59_n_0),
        .I2(load),
        .O(p_1_in[59]));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[5]_i_1 
       (.I0(a[5]),
        .I1(tri_l2_b5_n_0),
        .I2(load),
        .O(p_1_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[60]_i_1 
       (.I0(a[60]),
        .I1(tri_l2_b60_n_0),
        .I2(load),
        .O(p_1_in[60]));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[61]_i_1 
       (.I0(a[61]),
        .I1(tri_l2_b61_n_0),
        .I2(load),
        .O(p_1_in[61]));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[62]_i_1 
       (.I0(a[62]),
        .I1(tri_l2_b62_n_0),
        .I2(load),
        .O(p_1_in[62]));
  LUT2 #(
    .INIT(4'hE)) 
    \x_reg[63]_i_1 
       (.I0(en),
        .I1(load),
        .O(\x_reg[63]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[63]_i_2 
       (.I0(a[63]),
        .I1(O),
        .I2(load),
        .O(p_1_in[63]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[6]_i_1 
       (.I0(a[6]),
        .I1(tri_l2_b6_n_0),
        .I2(load),
        .O(p_1_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[7]_i_1 
       (.I0(a[7]),
        .I1(tri_l2_b7_n_0),
        .I2(load),
        .O(p_1_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[8]_i_1 
       (.I0(a[8]),
        .I1(tri_l2_b8_n_0),
        .I2(load),
        .O(p_1_in[8]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[9]_i_1 
       (.I0(a[9]),
        .I1(tri_l2_b9_n_0),
        .I2(load),
        .O(p_1_in[9]));
  FDSE #(
    .INIT(1'b0)) 
    \x_reg_reg[0] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[0]),
        .Q(s[0]),
        .S(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[10] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[10]),
        .Q(s[10]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[11] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[11]),
        .Q(s[11]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[12] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[12]),
        .Q(s[12]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[13] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[13]),
        .Q(s[13]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[14] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[14]),
        .Q(s[14]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[15] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[15]),
        .Q(s[15]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[16] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[16]),
        .Q(s[16]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[17] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[17]),
        .Q(s[17]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[18] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[18]),
        .Q(s[18]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[19] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[19]),
        .Q(s[19]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[1] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[1]),
        .Q(s[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[20] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[20]),
        .Q(s[20]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[21] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[21]),
        .Q(s[21]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[22] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[22]),
        .Q(s[22]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[23] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[23]),
        .Q(s[23]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[24] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[24]),
        .Q(s[24]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[25] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[25]),
        .Q(s[25]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[26] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[26]),
        .Q(s[26]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[27] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[27]),
        .Q(s[27]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[28] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[28]),
        .Q(s[28]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[29] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[29]),
        .Q(s[29]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[2] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[2]),
        .Q(s[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[30] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[30]),
        .Q(s[30]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[31] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[31]),
        .Q(s[31]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[32] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[32]),
        .Q(s[32]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[33] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[33]),
        .Q(s[33]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[34] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[34]),
        .Q(s[34]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[35] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[35]),
        .Q(s[35]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[36] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[36]),
        .Q(s[36]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[37] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[37]),
        .Q(s[37]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[38] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[38]),
        .Q(s[38]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[39] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[39]),
        .Q(s[39]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[3] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[3]),
        .Q(s[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[40] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[40]),
        .Q(s[40]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[41] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[41]),
        .Q(s[41]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[42] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[42]),
        .Q(s[42]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[43] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[43]),
        .Q(s[43]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[44] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[44]),
        .Q(s[44]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[45] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[45]),
        .Q(s[45]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[46] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[46]),
        .Q(s[46]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[47] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[47]),
        .Q(s[47]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[48] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[48]),
        .Q(s[48]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[49] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[49]),
        .Q(s[49]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[4] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[4]),
        .Q(s[4]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[50] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[50]),
        .Q(s[50]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[51] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[51]),
        .Q(s[51]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[52] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[52]),
        .Q(s[52]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[53] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[53]),
        .Q(s[53]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[54] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[54]),
        .Q(s[54]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[55] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[55]),
        .Q(s[55]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[56] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[56]),
        .Q(s[56]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[57] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[57]),
        .Q(s[57]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[58] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[58]),
        .Q(s[58]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[59] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[59]),
        .Q(s[59]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[5] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[5]),
        .Q(s[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[60] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[60]),
        .Q(s[60]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[61] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[61]),
        .Q(s[61]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[62] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[62]),
        .Q(s[62]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[63] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[63]),
        .Q(s[63]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[6] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[6]),
        .Q(s[6]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[7] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[7]),
        .Q(s[7]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[8] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[8]),
        .Q(s[8]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[9] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[9]),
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
