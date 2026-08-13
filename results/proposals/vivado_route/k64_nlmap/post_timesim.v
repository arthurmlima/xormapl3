// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Thu Aug 13 14:10:14 2026
// Host        : arthur-Precision-5820-Tower-X-Series running 64-bit Ubuntu 22.04.5 LTS
// Command     : write_verilog -force -mode timesim -rename_top xormap_post -sdf_anno true -sdf_file
//               /home/arthur/xormapverilog/results/proposals/vivado_route/k64_nlmap/post_timesim.sdf
//               /home/arthur/xormapverilog/results/proposals/vivado_route/k64_nlmap/post_timesim.v
// Design      : Ben_xormap_64_nlmap
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7z007sclg225-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* ECO_CHECKSUM = "9d9080c9" *) 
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
  wire I411_out;
  wire I412_out;
  wire I414_out;
  wire I415_out;
  wire I417_out;
  wire I418_out;
  wire I420_out;
  wire I421_out;
  wire I423_out;
  wire I425_out;
  wire I427_out;
  wire I429_out;
  wire I431_out;
  wire I433_out;
  wire I435_out;
  wire I437_out;
  wire I439_out;
  wire I43_out;
  wire I441_out;
  wire I443_out;
  wire I445_out;
  wire I447_out;
  wire I448_out;
  wire I449_out;
  wire I450_out;
  wire I451_out;
  wire I452_out;
  wire I453_out;
  wire I454_out;
  wire I455_out;
  wire I456_out;
  wire I457_out;
  wire I458_out;
  wire I459_out;
  wire I45_out;
  wire I460_out;
  wire I461_out;
  wire I462_out;
  wire I463_out;
  wire I464_out;
  wire I465_out;
  wire I466_out;
  wire I467_out;
  wire I468_out;
  wire I469_out;
  wire I46_out;
  wire I470_out;
  wire I471_out;
  wire I472_out;
  wire I473_out;
  wire I474_out;
  wire I475_out;
  wire I476_out;
  wire I477_out;
  wire I478_out;
  wire I479_out;
  wire I480_out;
  wire I48_out;
  wire I49_out;
  wire O;
  wire [63:0]a;
  wire clk;
  wire en;
  wire load;
  wire [63:0]p_1_in;
  wire rst;
  wire [63:0]s;
  wire tri_l1_b0_i_10_n_0;
  wire tri_l1_b0_i_11_n_0;
  wire tri_l1_b0_i_12_n_0;
  wire tri_l1_b0_i_6_n_0;
  wire tri_l1_b0_i_7_n_0;
  wire tri_l1_b0_i_8_n_0;
  wire tri_l1_b0_i_9_n_0;
  wire tri_l1_b10_i_2_n_0;
  wire tri_l1_b11_i_2_n_0;
  wire tri_l1_b12_i_2_n_0;
  wire tri_l1_b12_i_3_n_0;
  wire tri_l1_b14_i_2_n_0;
  wire tri_l1_b16_i_2_n_0;
  wire tri_l1_b16_i_3_n_0;
  wire tri_l1_b16_i_4_n_0;
  wire tri_l1_b17_i_2_n_0;
  wire tri_l1_b18_i_2_n_0;
  wire tri_l1_b20_i_2_n_0;
  wire tri_l1_b20_i_3_n_0;
  wire tri_l1_b20_i_4_n_0;
  wire tri_l1_b21_i_2_n_0;
  wire tri_l1_b22_i_2_n_0;
  wire tri_l1_b24_i_2_n_0;
  wire tri_l1_b24_i_3_n_0;
  wire tri_l1_b26_i_2_n_0;
  wire tri_l1_b27_i_2_n_0;
  wire tri_l1_b28_i_2_n_0;
  wire tri_l1_b28_i_3_n_0;
  wire tri_l1_b28_i_4_n_0;
  wire tri_l1_b29_i_2_n_0;
  wire tri_l1_b2_i_2_n_0;
  wire tri_l1_b30_i_2_n_0;
  wire tri_l1_b33_i_2_n_0;
  wire tri_l1_b34_i_2_n_0;
  wire tri_l1_b35_i_2_n_0;
  wire tri_l1_b36_i_2_n_0;
  wire tri_l1_b36_i_3_n_0;
  wire tri_l1_b38_i_2_n_0;
  wire tri_l1_b3_i_2_n_0;
  wire tri_l1_b40_i_2_n_0;
  wire tri_l1_b44_i_2_n_0;
  wire tri_l1_b44_i_3_n_0;
  wire tri_l1_b45_i_2_n_0;
  wire tri_l1_b46_i_2_n_0;
  wire tri_l1_b47_i_2_n_0;
  wire tri_l1_b4_i_2_n_0;
  wire tri_l1_b4_i_3_n_0;
  wire tri_l1_b4_i_4_n_0;
  wire tri_l1_b50_i_2_n_0;
  wire tri_l1_b52_i_2_n_0;
  wire tri_l1_b6_i_2_n_0;
  wire tri_l1_b7_i_2_n_0;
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
  wire x_nl1_7;
  wire x_nl1_8;
  wire x_nl1_9;
  wire \x_reg[63]_i_1_n_0 ;

initial begin
 $sdf_annotate("/home/arthur/xormapverilog/results/proposals/vivado_route/k64_nlmap/post_timesim.sdf",,,,"tool_control");
end
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b0
       (.I0(I0),
        .I1(I1),
        .I2(I2),
        .I3(I3),
        .I4(I4),
        .O(x_nl1_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b0_i_1
       (.I0(s[31]),
        .I1(s[46]),
        .I2(tri_l1_b0_i_6_n_0),
        .I3(tri_l1_b0_i_7_n_0),
        .I4(tri_l1_b0_i_8_n_0),
        .O(I0));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b0_i_10
       (.I0(s[31]),
        .I1(s[30]),
        .O(tri_l1_b0_i_10_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b0_i_11
       (.I0(tri_l1_b0_i_7_n_0),
        .I1(s[31]),
        .I2(s[30]),
        .I3(s[29]),
        .I4(s[28]),
        .O(tri_l1_b0_i_11_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b0_i_12
       (.I0(s[46]),
        .I1(s[47]),
        .I2(s[40]),
        .I3(s[41]),
        .I4(s[42]),
        .I5(s[43]),
        .O(tri_l1_b0_i_12_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b0_i_2
       (.I0(s[31]),
        .I1(s[30]),
        .I2(tri_l1_b0_i_7_n_0),
        .I3(tri_l1_b0_i_9_n_0),
        .I4(tri_l1_b0_i_8_n_0),
        .O(I1));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b0_i_3
       (.I0(tri_l1_b0_i_8_n_0),
        .I1(tri_l1_b0_i_6_n_0),
        .I2(s[29]),
        .I3(s[47]),
        .I4(tri_l1_b0_i_7_n_0),
        .I5(tri_l1_b0_i_10_n_0),
        .O(I2));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b0_i_4
       (.I0(tri_l1_b0_i_9_n_0),
        .I1(tri_l1_b0_i_8_n_0),
        .I2(tri_l1_b0_i_11_n_0),
        .O(I3));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b0_i_5
       (.I0(tri_l1_b0_i_8_n_0),
        .I1(tri_l1_b0_i_11_n_0),
        .I2(s[44]),
        .I3(s[27]),
        .I4(tri_l1_b0_i_12_n_0),
        .O(I4));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b0_i_6
       (.I0(s[40]),
        .I1(s[41]),
        .I2(s[42]),
        .I3(s[43]),
        .I4(s[45]),
        .I5(s[44]),
        .O(tri_l1_b0_i_6_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b0_i_7
       (.I0(s[37]),
        .I1(s[36]),
        .I2(s[38]),
        .I3(s[39]),
        .I4(tri_l1_b20_i_2_n_0),
        .I5(tri_l1_b24_i_2_n_0),
        .O(tri_l1_b0_i_7_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b0_i_8
       (.I0(s[62]),
        .I1(s[60]),
        .I2(tri_l1_b29_i_2_n_0),
        .I3(s[59]),
        .I4(s[61]),
        .I5(s[63]),
        .O(tri_l1_b0_i_8_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b0_i_9
       (.I0(s[44]),
        .I1(s[45]),
        .I2(s[47]),
        .I3(s[46]),
        .I4(tri_l1_b47_i_2_n_0),
        .O(tri_l1_b0_i_9_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b1
       (.I0(I1),
        .I1(I2),
        .I2(I3),
        .I3(I4),
        .I4(I43_out),
        .O(x_nl1_1));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b10
       (.I0(I411_out),
        .I1(I412_out),
        .I2(I414_out),
        .I3(I415_out),
        .I4(I417_out),
        .O(x_nl1_10));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b10_i_1
       (.I0(s[41]),
        .I1(s[17]),
        .I2(tri_l1_b4_i_3_n_0),
        .I3(tri_l1_b0_i_8_n_0),
        .I4(tri_l1_b4_i_4_n_0),
        .I5(tri_l1_b10_i_2_n_0),
        .O(I417_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b10_i_2
       (.I0(s[18]),
        .I1(s[19]),
        .I2(tri_l1_b7_i_2_n_0),
        .I3(s[43]),
        .I4(s[42]),
        .O(tri_l1_b10_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b11
       (.I0(I412_out),
        .I1(I414_out),
        .I2(I415_out),
        .I3(I417_out),
        .I4(I418_out),
        .O(x_nl1_11));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b11_i_1
       (.I0(tri_l1_b11_i_2_n_0),
        .I1(tri_l1_b0_i_8_n_0),
        .O(I418_out));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b11_i_2
       (.I0(tri_l1_b3_i_2_n_0),
        .I1(tri_l1_b0_i_7_n_0),
        .I2(tri_l1_b12_i_2_n_0),
        .O(tri_l1_b11_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b12
       (.I0(I414_out),
        .I1(I415_out),
        .I2(I417_out),
        .I3(I418_out),
        .I4(I420_out),
        .O(x_nl1_12));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b12_i_1
       (.I0(s[38]),
        .I1(s[15]),
        .I2(tri_l1_b0_i_8_n_0),
        .I3(tri_l1_b12_i_2_n_0),
        .I4(tri_l1_b12_i_3_n_0),
        .O(I420_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b12_i_2
       (.I0(s[43]),
        .I1(s[42]),
        .I2(tri_l1_b4_i_2_n_0),
        .I3(tri_l1_b4_i_4_n_0),
        .I4(tri_l1_b7_i_2_n_0),
        .I5(tri_l1_b44_i_2_n_0),
        .O(tri_l1_b12_i_2_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b12_i_3
       (.I0(s[35]),
        .I1(s[34]),
        .I2(tri_l1_b20_i_2_n_0),
        .I3(tri_l1_b3_i_2_n_0),
        .I4(s[36]),
        .I5(s[37]),
        .O(tri_l1_b12_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b13
       (.I0(I415_out),
        .I1(I417_out),
        .I2(I418_out),
        .I3(I420_out),
        .I4(I421_out),
        .O(x_nl1_13));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b13_i_1
       (.I0(tri_l1_b0_i_8_n_0),
        .I1(tri_l1_b11_i_2_n_0),
        .I2(s[15]),
        .I3(s[14]),
        .O(I421_out));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b14
       (.I0(I417_out),
        .I1(I418_out),
        .I2(I420_out),
        .I3(I421_out),
        .I4(I423_out),
        .O(x_nl1_14));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b14_i_1
       (.I0(s[39]),
        .I1(tri_l1_b14_i_2_n_0),
        .I2(tri_l1_b0_i_8_n_0),
        .I3(tri_l1_b12_i_2_n_0),
        .I4(tri_l1_b12_i_3_n_0),
        .O(I423_out));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b14_i_2
       (.I0(s[15]),
        .I1(s[14]),
        .I2(s[13]),
        .O(tri_l1_b14_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b15
       (.I0(I418_out),
        .I1(I420_out),
        .I2(I421_out),
        .I3(I423_out),
        .I4(I425_out),
        .O(x_nl1_15));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b15_i_1
       (.I0(tri_l1_b0_i_8_n_0),
        .I1(tri_l1_b11_i_2_n_0),
        .I2(s[12]),
        .I3(s[15]),
        .I4(s[14]),
        .I5(s[13]),
        .O(I425_out));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b16
       (.I0(I420_out),
        .I1(I421_out),
        .I2(I423_out),
        .I3(I425_out),
        .I4(I427_out),
        .O(x_nl1_16));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b16_i_1
       (.I0(tri_l1_b16_i_2_n_0),
        .I1(s[36]),
        .I2(tri_l1_b0_i_8_n_0),
        .I3(tri_l1_b12_i_2_n_0),
        .I4(tri_l1_b16_i_3_n_0),
        .I5(tri_l1_b16_i_4_n_0),
        .O(I427_out));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b16_i_2
       (.I0(s[38]),
        .I1(s[39]),
        .O(tri_l1_b16_i_2_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b16_i_3
       (.I0(s[12]),
        .I1(s[15]),
        .I2(s[14]),
        .I3(s[13]),
        .I4(s[11]),
        .O(tri_l1_b16_i_3_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b16_i_4
       (.I0(tri_l1_b3_i_2_n_0),
        .I1(s[33]),
        .I2(s[32]),
        .I3(s[34]),
        .I4(s[35]),
        .O(tri_l1_b16_i_4_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b17
       (.I0(I421_out),
        .I1(I423_out),
        .I2(I425_out),
        .I3(I427_out),
        .I4(I429_out),
        .O(x_nl1_17));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b17_i_1
       (.I0(tri_l1_b0_i_8_n_0),
        .I1(tri_l1_b11_i_2_n_0),
        .I2(tri_l1_b17_i_2_n_0),
        .O(I429_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b17_i_2
       (.I0(s[11]),
        .I1(s[13]),
        .I2(s[14]),
        .I3(s[15]),
        .I4(s[12]),
        .I5(s[10]),
        .O(tri_l1_b17_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b18
       (.I0(I423_out),
        .I1(I425_out),
        .I2(I427_out),
        .I3(I429_out),
        .I4(I431_out),
        .O(x_nl1_18));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b18_i_1
       (.I0(tri_l1_b16_i_2_n_0),
        .I1(s[37]),
        .I2(tri_l1_b0_i_8_n_0),
        .I3(tri_l1_b12_i_2_n_0),
        .I4(tri_l1_b18_i_2_n_0),
        .I5(tri_l1_b16_i_4_n_0),
        .O(I431_out));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b18_i_2
       (.I0(tri_l1_b17_i_2_n_0),
        .I1(s[9]),
        .O(tri_l1_b18_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b19
       (.I0(I425_out),
        .I1(I427_out),
        .I2(I429_out),
        .I3(I431_out),
        .I4(I433_out),
        .O(x_nl1_19));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b19_i_1
       (.I0(tri_l1_b0_i_8_n_0),
        .I1(tri_l1_b11_i_2_n_0),
        .I2(s[8]),
        .I3(tri_l1_b17_i_2_n_0),
        .I4(s[9]),
        .O(I433_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b1_i_1
       (.I0(tri_l1_b0_i_9_n_0),
        .I1(tri_l1_b0_i_8_n_0),
        .I2(s[26]),
        .I3(s[27]),
        .I4(tri_l1_b0_i_11_n_0),
        .O(I43_out));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b2
       (.I0(I2),
        .I1(I3),
        .I2(I4),
        .I3(I43_out),
        .I4(I45_out),
        .O(x_nl1_2));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b20
       (.I0(I427_out),
        .I1(I429_out),
        .I2(I431_out),
        .I3(I433_out),
        .I4(I435_out),
        .O(x_nl1_20));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b20_i_1
       (.I0(s[34]),
        .I1(tri_l1_b20_i_2_n_0),
        .I2(tri_l1_b20_i_3_n_0),
        .I3(tri_l1_b20_i_4_n_0),
        .I4(tri_l1_b12_i_2_n_0),
        .I5(tri_l1_b0_i_8_n_0),
        .O(I435_out));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b20_i_2
       (.I0(s[33]),
        .I1(s[32]),
        .O(tri_l1_b20_i_2_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b20_i_3
       (.I0(s[8]),
        .I1(tri_l1_b17_i_2_n_0),
        .I2(s[9]),
        .I3(s[7]),
        .O(tri_l1_b20_i_3_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b20_i_4
       (.I0(tri_l1_b3_i_2_n_0),
        .I1(s[37]),
        .I2(s[36]),
        .I3(s[38]),
        .I4(s[39]),
        .O(tri_l1_b20_i_4_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b21
       (.I0(I429_out),
        .I1(I431_out),
        .I2(I433_out),
        .I3(I435_out),
        .I4(I437_out),
        .O(x_nl1_21));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b21_i_1
       (.I0(tri_l1_b0_i_8_n_0),
        .I1(tri_l1_b11_i_2_n_0),
        .I2(tri_l1_b21_i_2_n_0),
        .O(I437_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b21_i_2
       (.I0(s[7]),
        .I1(s[9]),
        .I2(tri_l1_b17_i_2_n_0),
        .I3(s[8]),
        .I4(s[6]),
        .O(tri_l1_b21_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b22
       (.I0(I431_out),
        .I1(I433_out),
        .I2(I435_out),
        .I3(I437_out),
        .I4(I439_out),
        .O(x_nl1_22));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b22_i_1
       (.I0(s[35]),
        .I1(tri_l1_b20_i_2_n_0),
        .I2(tri_l1_b22_i_2_n_0),
        .I3(tri_l1_b20_i_4_n_0),
        .I4(tri_l1_b12_i_2_n_0),
        .I5(tri_l1_b0_i_8_n_0),
        .O(I439_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b22_i_2
       (.I0(s[6]),
        .I1(s[8]),
        .I2(tri_l1_b17_i_2_n_0),
        .I3(s[9]),
        .I4(s[7]),
        .I5(s[5]),
        .O(tri_l1_b22_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b23
       (.I0(I433_out),
        .I1(I435_out),
        .I2(I437_out),
        .I3(I439_out),
        .I4(I441_out),
        .O(x_nl1_23));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b23_i_1
       (.I0(tri_l1_b0_i_8_n_0),
        .I1(tri_l1_b11_i_2_n_0),
        .I2(s[4]),
        .I3(tri_l1_b22_i_2_n_0),
        .O(I441_out));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b24
       (.I0(I435_out),
        .I1(I437_out),
        .I2(I439_out),
        .I3(I441_out),
        .I4(I443_out),
        .O(x_nl1_24));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b24_i_1
       (.I0(s[32]),
        .I1(tri_l1_b24_i_2_n_0),
        .I2(tri_l1_b24_i_3_n_0),
        .I3(tri_l1_b20_i_4_n_0),
        .I4(tri_l1_b12_i_2_n_0),
        .I5(tri_l1_b0_i_8_n_0),
        .O(I443_out));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b24_i_2
       (.I0(s[34]),
        .I1(s[35]),
        .O(tri_l1_b24_i_2_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b24_i_3
       (.I0(s[4]),
        .I1(tri_l1_b22_i_2_n_0),
        .I2(s[3]),
        .O(tri_l1_b24_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b25
       (.I0(I437_out),
        .I1(I439_out),
        .I2(I441_out),
        .I3(I443_out),
        .I4(I445_out),
        .O(x_nl1_25));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b25_i_1
       (.I0(tri_l1_b0_i_8_n_0),
        .I1(tri_l1_b11_i_2_n_0),
        .I2(s[2]),
        .I3(s[4]),
        .I4(tri_l1_b22_i_2_n_0),
        .I5(s[3]),
        .O(I445_out));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b26
       (.I0(I439_out),
        .I1(I441_out),
        .I2(I443_out),
        .I3(I445_out),
        .I4(I447_out),
        .O(x_nl1_26));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b26_i_1
       (.I0(s[33]),
        .I1(tri_l1_b24_i_2_n_0),
        .I2(tri_l1_b26_i_2_n_0),
        .I3(tri_l1_b20_i_4_n_0),
        .I4(tri_l1_b12_i_2_n_0),
        .I5(tri_l1_b0_i_8_n_0),
        .O(I447_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b26_i_2
       (.I0(s[2]),
        .I1(s[4]),
        .I2(tri_l1_b22_i_2_n_0),
        .I3(s[3]),
        .I4(s[1]),
        .O(tri_l1_b26_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b27
       (.I0(I441_out),
        .I1(I443_out),
        .I2(I445_out),
        .I3(I447_out),
        .I4(I448_out),
        .O(x_nl1_27));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b27_i_1
       (.I0(tri_l1_b0_i_8_n_0),
        .I1(tri_l1_b11_i_2_n_0),
        .I2(tri_l1_b27_i_2_n_0),
        .O(I448_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b27_i_2
       (.I0(s[1]),
        .I1(s[3]),
        .I2(tri_l1_b22_i_2_n_0),
        .I3(s[4]),
        .I4(s[2]),
        .I5(s[0]),
        .O(tri_l1_b27_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b28
       (.I0(I443_out),
        .I1(I445_out),
        .I2(I447_out),
        .I3(I448_out),
        .I4(I449_out),
        .O(x_nl1_28));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b28_i_1
       (.I0(s[30]),
        .I1(tri_l1_b28_i_2_n_0),
        .I2(tri_l1_b28_i_3_n_0),
        .I3(tri_l1_b28_i_4_n_0),
        .I4(tri_l1_b12_i_2_n_0),
        .I5(tri_l1_b27_i_2_n_0),
        .O(I449_out));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b28_i_2
       (.I0(s[29]),
        .I1(s[28]),
        .O(tri_l1_b28_i_2_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b28_i_3
       (.I0(s[61]),
        .I1(s[59]),
        .I2(tri_l1_b29_i_2_n_0),
        .I3(s[60]),
        .I4(s[62]),
        .O(tri_l1_b28_i_3_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b28_i_4
       (.I0(tri_l1_b0_i_7_n_0),
        .I1(s[26]),
        .I2(s[27]),
        .I3(s[25]),
        .I4(s[24]),
        .O(tri_l1_b28_i_4_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b29
       (.I0(I445_out),
        .I1(I447_out),
        .I2(I448_out),
        .I3(I449_out),
        .I4(I450_out),
        .O(x_nl1_29));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b29_i_1
       (.I0(tri_l1_b27_i_2_n_0),
        .I1(tri_l1_b11_i_2_n_0),
        .I2(s[61]),
        .I3(s[59]),
        .I4(tri_l1_b29_i_2_n_0),
        .I5(s[60]),
        .O(I450_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b29_i_2
       (.I0(s[57]),
        .I1(s[55]),
        .I2(tri_l1_b35_i_2_n_0),
        .I3(s[54]),
        .I4(s[56]),
        .I5(s[58]),
        .O(tri_l1_b29_i_2_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b2_i_1
       (.I0(tri_l1_b0_i_8_n_0),
        .I1(tri_l1_b2_i_2_n_0),
        .I2(s[25]),
        .I3(s[45]),
        .I4(tri_l1_b0_i_12_n_0),
        .O(I45_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b2_i_2
       (.I0(s[28]),
        .I1(s[29]),
        .I2(tri_l1_b0_i_10_n_0),
        .I3(tri_l1_b0_i_7_n_0),
        .I4(s[27]),
        .I5(s[26]),
        .O(tri_l1_b2_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b3
       (.I0(I3),
        .I1(I4),
        .I2(I43_out),
        .I3(I45_out),
        .I4(I46_out),
        .O(x_nl1_3));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b30
       (.I0(I447_out),
        .I1(I448_out),
        .I2(I449_out),
        .I3(I450_out),
        .I4(I451_out),
        .O(x_nl1_30));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b30_i_1
       (.I0(s[31]),
        .I1(tri_l1_b28_i_2_n_0),
        .I2(tri_l1_b30_i_2_n_0),
        .I3(tri_l1_b28_i_4_n_0),
        .I4(tri_l1_b12_i_2_n_0),
        .I5(tri_l1_b27_i_2_n_0),
        .O(I451_out));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b30_i_2
       (.I0(s[59]),
        .I1(tri_l1_b29_i_2_n_0),
        .I2(s[60]),
        .O(tri_l1_b30_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b31
       (.I0(I448_out),
        .I1(I449_out),
        .I2(I450_out),
        .I3(I451_out),
        .I4(I452_out),
        .O(x_nl1_31));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b31_i_1
       (.I0(tri_l1_b27_i_2_n_0),
        .I1(tri_l1_b11_i_2_n_0),
        .I2(s[59]),
        .I3(tri_l1_b29_i_2_n_0),
        .O(I452_out));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b32
       (.I0(I449_out),
        .I1(I450_out),
        .I2(I451_out),
        .I3(I452_out),
        .I4(I453_out),
        .O(x_nl1_32));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b32_i_1
       (.I0(s[28]),
        .I1(tri_l1_b0_i_10_n_0),
        .I2(tri_l1_b29_i_2_n_0),
        .I3(tri_l1_b28_i_4_n_0),
        .I4(tri_l1_b12_i_2_n_0),
        .I5(tri_l1_b27_i_2_n_0),
        .O(I453_out));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b33
       (.I0(I450_out),
        .I1(I451_out),
        .I2(I452_out),
        .I3(I453_out),
        .I4(I454_out),
        .O(x_nl1_33));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b33_i_1
       (.I0(tri_l1_b27_i_2_n_0),
        .I1(tri_l1_b11_i_2_n_0),
        .I2(tri_l1_b33_i_2_n_0),
        .O(I454_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b33_i_2
       (.I0(s[56]),
        .I1(s[54]),
        .I2(tri_l1_b35_i_2_n_0),
        .I3(s[55]),
        .I4(s[57]),
        .O(tri_l1_b33_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b34
       (.I0(I451_out),
        .I1(I452_out),
        .I2(I453_out),
        .I3(I454_out),
        .I4(I455_out),
        .O(x_nl1_34));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b34_i_1
       (.I0(s[29]),
        .I1(tri_l1_b0_i_10_n_0),
        .I2(tri_l1_b34_i_2_n_0),
        .I3(tri_l1_b28_i_4_n_0),
        .I4(tri_l1_b12_i_2_n_0),
        .I5(tri_l1_b27_i_2_n_0),
        .O(I455_out));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b34_i_2
       (.I0(s[55]),
        .I1(tri_l1_b35_i_2_n_0),
        .I2(s[54]),
        .I3(s[56]),
        .O(tri_l1_b34_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b35
       (.I0(I452_out),
        .I1(I453_out),
        .I2(I454_out),
        .I3(I455_out),
        .I4(I456_out),
        .O(x_nl1_35));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b35_i_1
       (.I0(tri_l1_b27_i_2_n_0),
        .I1(tri_l1_b11_i_2_n_0),
        .I2(s[55]),
        .I3(tri_l1_b35_i_2_n_0),
        .I4(s[54]),
        .O(I456_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b35_i_2
       (.I0(s[52]),
        .I1(s[50]),
        .I2(s[48]),
        .I3(s[49]),
        .I4(s[51]),
        .I5(s[53]),
        .O(tri_l1_b35_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b36
       (.I0(I453_out),
        .I1(I454_out),
        .I2(I455_out),
        .I3(I456_out),
        .I4(I457_out),
        .O(x_nl1_36));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b36_i_1
       (.I0(tri_l1_b36_i_2_n_0),
        .I1(s[26]),
        .I2(tri_l1_b27_i_2_n_0),
        .I3(tri_l1_b12_i_2_n_0),
        .I4(tri_l1_b36_i_3_n_0),
        .I5(tri_l1_b0_i_11_n_0),
        .O(I457_out));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b36_i_2
       (.I0(s[25]),
        .I1(s[24]),
        .O(tri_l1_b36_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b36_i_3
       (.I0(tri_l1_b35_i_2_n_0),
        .I1(s[54]),
        .O(tri_l1_b36_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b37
       (.I0(I454_out),
        .I1(I455_out),
        .I2(I456_out),
        .I3(I457_out),
        .I4(I458_out),
        .O(x_nl1_37));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b37_i_1
       (.I0(tri_l1_b27_i_2_n_0),
        .I1(tri_l1_b11_i_2_n_0),
        .I2(tri_l1_b35_i_2_n_0),
        .O(I458_out));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b38
       (.I0(I455_out),
        .I1(I456_out),
        .I2(I457_out),
        .I3(I458_out),
        .I4(I459_out),
        .O(x_nl1_38));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b38_i_1
       (.I0(tri_l1_b36_i_2_n_0),
        .I1(s[27]),
        .I2(tri_l1_b27_i_2_n_0),
        .I3(tri_l1_b12_i_2_n_0),
        .I4(tri_l1_b38_i_2_n_0),
        .I5(tri_l1_b0_i_11_n_0),
        .O(I459_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b38_i_2
       (.I0(s[51]),
        .I1(s[49]),
        .I2(s[48]),
        .I3(s[50]),
        .I4(s[52]),
        .O(tri_l1_b38_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b39
       (.I0(I456_out),
        .I1(I457_out),
        .I2(I458_out),
        .I3(I459_out),
        .I4(I460_out),
        .O(x_nl1_39));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b39_i_1
       (.I0(tri_l1_b27_i_2_n_0),
        .I1(tri_l1_b11_i_2_n_0),
        .I2(s[51]),
        .I3(s[49]),
        .I4(s[48]),
        .I5(s[50]),
        .O(I460_out));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b3_i_1
       (.I0(tri_l1_b0_i_7_n_0),
        .I1(tri_l1_b3_i_2_n_0),
        .I2(tri_l1_b0_i_8_n_0),
        .I3(tri_l1_b0_i_9_n_0),
        .O(I46_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b3_i_2
       (.I0(s[26]),
        .I1(s[27]),
        .I2(s[25]),
        .I3(s[24]),
        .I4(tri_l1_b0_i_10_n_0),
        .I5(tri_l1_b28_i_2_n_0),
        .O(tri_l1_b3_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b4
       (.I0(I4),
        .I1(I43_out),
        .I2(I45_out),
        .I3(I46_out),
        .I4(I48_out),
        .O(x_nl1_4));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b40
       (.I0(I457_out),
        .I1(I458_out),
        .I2(I459_out),
        .I3(I460_out),
        .I4(I461_out),
        .O(x_nl1_40));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b40_i_1
       (.I0(s[24]),
        .I1(tri_l1_b40_i_2_n_0),
        .I2(tri_l1_b27_i_2_n_0),
        .I3(tri_l1_b12_i_2_n_0),
        .I4(tri_l1_b2_i_2_n_0),
        .O(I461_out));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b40_i_2
       (.I0(s[49]),
        .I1(s[48]),
        .I2(s[50]),
        .O(tri_l1_b40_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b41
       (.I0(I458_out),
        .I1(I459_out),
        .I2(I460_out),
        .I3(I461_out),
        .I4(I462_out),
        .O(x_nl1_41));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b41_i_1
       (.I0(tri_l1_b27_i_2_n_0),
        .I1(tri_l1_b11_i_2_n_0),
        .I2(s[49]),
        .I3(s[48]),
        .O(I462_out));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b42
       (.I0(I459_out),
        .I1(I460_out),
        .I2(I461_out),
        .I3(I462_out),
        .I4(I463_out),
        .O(x_nl1_42));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b42_i_1
       (.I0(s[48]),
        .I1(s[25]),
        .I2(tri_l1_b27_i_2_n_0),
        .I3(tri_l1_b12_i_2_n_0),
        .I4(tri_l1_b2_i_2_n_0),
        .O(I463_out));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b43
       (.I0(I460_out),
        .I1(I461_out),
        .I2(I462_out),
        .I3(I463_out),
        .I4(I464_out),
        .O(x_nl1_43));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b43_i_1
       (.I0(tri_l1_b11_i_2_n_0),
        .I1(tri_l1_b27_i_2_n_0),
        .O(I464_out));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b44
       (.I0(I461_out),
        .I1(I462_out),
        .I2(I463_out),
        .I3(I464_out),
        .I4(I465_out),
        .O(x_nl1_44));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b44_i_1
       (.I0(s[22]),
        .I1(s[46]),
        .I2(tri_l1_b4_i_3_n_0),
        .I3(tri_l1_b27_i_2_n_0),
        .I4(tri_l1_b44_i_2_n_0),
        .I5(tri_l1_b44_i_3_n_0),
        .O(I465_out));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b44_i_2
       (.I0(s[17]),
        .I1(s[16]),
        .I2(s[19]),
        .I3(s[18]),
        .O(tri_l1_b44_i_2_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b44_i_3
       (.I0(s[44]),
        .I1(s[45]),
        .I2(tri_l1_b47_i_2_n_0),
        .I3(s[20]),
        .I4(s[21]),
        .O(tri_l1_b44_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b45
       (.I0(I462_out),
        .I1(I463_out),
        .I2(I464_out),
        .I3(I465_out),
        .I4(I466_out),
        .O(x_nl1_45));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b45_i_1
       (.I0(tri_l1_b45_i_2_n_0),
        .I1(tri_l1_b27_i_2_n_0),
        .I2(tri_l1_b3_i_2_n_0),
        .I3(tri_l1_b0_i_7_n_0),
        .I4(tri_l1_b0_i_6_n_0),
        .O(I466_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b45_i_2
       (.I0(s[18]),
        .I1(s[19]),
        .I2(s[16]),
        .I3(s[17]),
        .I4(tri_l1_b7_i_2_n_0),
        .O(tri_l1_b45_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b46
       (.I0(I463_out),
        .I1(I464_out),
        .I2(I465_out),
        .I3(I466_out),
        .I4(I467_out),
        .O(x_nl1_46));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b46_i_1
       (.I0(s[23]),
        .I1(s[44]),
        .I2(tri_l1_b4_i_3_n_0),
        .I3(tri_l1_b27_i_2_n_0),
        .I4(tri_l1_b44_i_2_n_0),
        .I5(tri_l1_b46_i_2_n_0),
        .O(I467_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b46_i_2
       (.I0(s[40]),
        .I1(s[41]),
        .I2(s[42]),
        .I3(s[43]),
        .I4(s[20]),
        .I5(s[21]),
        .O(tri_l1_b46_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b47
       (.I0(I464_out),
        .I1(I465_out),
        .I2(I466_out),
        .I3(I467_out),
        .I4(I468_out),
        .O(x_nl1_47));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b47_i_1
       (.I0(tri_l1_b45_i_2_n_0),
        .I1(tri_l1_b27_i_2_n_0),
        .I2(tri_l1_b3_i_2_n_0),
        .I3(tri_l1_b0_i_7_n_0),
        .I4(tri_l1_b47_i_2_n_0),
        .O(I468_out));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b47_i_2
       (.I0(s[43]),
        .I1(s[42]),
        .I2(s[41]),
        .I3(s[40]),
        .O(tri_l1_b47_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b48
       (.I0(I465_out),
        .I1(I466_out),
        .I2(I467_out),
        .I3(I468_out),
        .I4(I469_out),
        .O(x_nl1_48));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b48_i_1
       (.I0(s[20]),
        .I1(s[42]),
        .I2(tri_l1_b4_i_3_n_0),
        .I3(tri_l1_b27_i_2_n_0),
        .I4(tri_l1_b44_i_2_n_0),
        .I5(tri_l1_b6_i_2_n_0),
        .O(I469_out));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b49
       (.I0(I466_out),
        .I1(I467_out),
        .I2(I468_out),
        .I3(I469_out),
        .I4(I470_out),
        .O(x_nl1_49));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b49_i_1
       (.I0(s[63]),
        .I1(s[40]),
        .I2(s[41]),
        .I3(tri_l1_b45_i_2_n_0),
        .I4(tri_l1_b27_i_2_n_0),
        .I5(tri_l1_b4_i_3_n_0),
        .O(I470_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b4_i_1
       (.I0(s[42]),
        .I1(s[23]),
        .I2(tri_l1_b4_i_2_n_0),
        .I3(tri_l1_b4_i_3_n_0),
        .I4(tri_l1_b0_i_8_n_0),
        .I5(tri_l1_b4_i_4_n_0),
        .O(I48_out));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b4_i_2
       (.I0(s[40]),
        .I1(s[41]),
        .O(tri_l1_b4_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b4_i_3
       (.I0(tri_l1_b0_i_7_n_0),
        .I1(tri_l1_b3_i_2_n_0),
        .O(tri_l1_b4_i_3_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b4_i_4
       (.I0(s[46]),
        .I1(s[47]),
        .I2(s[45]),
        .I3(s[44]),
        .O(tri_l1_b4_i_4_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b5
       (.I0(I43_out),
        .I1(I45_out),
        .I2(I46_out),
        .I3(I48_out),
        .I4(I49_out),
        .O(x_nl1_5));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b50
       (.I0(I467_out),
        .I1(I468_out),
        .I2(I469_out),
        .I3(I470_out),
        .I4(I471_out),
        .O(x_nl1_50));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b50_i_1
       (.I0(s[40]),
        .I1(s[21]),
        .I2(tri_l1_b50_i_2_n_0),
        .I3(tri_l1_b4_i_3_n_0),
        .I4(tri_l1_b27_i_2_n_0),
        .I5(tri_l1_b44_i_2_n_0),
        .O(I471_out));
  LUT2 #(
    .INIT(4'h6)) 
    tri_l1_b50_i_2
       (.I0(s[23]),
        .I1(s[22]),
        .O(tri_l1_b50_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b51
       (.I0(I468_out),
        .I1(I469_out),
        .I2(I470_out),
        .I3(I471_out),
        .I4(I472_out),
        .O(x_nl1_51));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b51_i_1
       (.I0(tri_l1_b0_i_7_n_0),
        .I1(tri_l1_b3_i_2_n_0),
        .I2(tri_l1_b27_i_2_n_0),
        .I3(tri_l1_b45_i_2_n_0),
        .O(I472_out));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b52
       (.I0(I469_out),
        .I1(I470_out),
        .I2(I471_out),
        .I3(I472_out),
        .I4(I473_out),
        .O(x_nl1_52));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b52_i_1
       (.I0(tri_l1_b27_i_2_n_0),
        .I1(tri_l1_b12_i_3_n_0),
        .I2(s[38]),
        .I3(s[18]),
        .I4(tri_l1_b52_i_2_n_0),
        .O(I473_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b52_i_2
       (.I0(s[17]),
        .I1(s[16]),
        .I2(s[23]),
        .I3(s[22]),
        .I4(s[21]),
        .I5(s[20]),
        .O(tri_l1_b52_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b53
       (.I0(I470_out),
        .I1(I471_out),
        .I2(I472_out),
        .I3(I473_out),
        .I4(I474_out),
        .O(x_nl1_53));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b53_i_1
       (.I0(tri_l1_b45_i_2_n_0),
        .I1(tri_l1_b27_i_2_n_0),
        .I2(s[37]),
        .I3(s[36]),
        .I4(tri_l1_b16_i_4_n_0),
        .O(I474_out));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b54
       (.I0(I471_out),
        .I1(I472_out),
        .I2(I473_out),
        .I3(I474_out),
        .I4(I475_out),
        .O(x_nl1_54));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b54_i_1
       (.I0(tri_l1_b27_i_2_n_0),
        .I1(tri_l1_b16_i_4_n_0),
        .I2(s[36]),
        .I3(s[19]),
        .I4(tri_l1_b52_i_2_n_0),
        .O(I475_out));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b55
       (.I0(I472_out),
        .I1(I473_out),
        .I2(I474_out),
        .I3(I475_out),
        .I4(I476_out),
        .O(x_nl1_55));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b55_i_1
       (.I0(tri_l1_b45_i_2_n_0),
        .I1(tri_l1_b27_i_2_n_0),
        .I2(tri_l1_b16_i_4_n_0),
        .O(I476_out));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b56
       (.I0(I473_out),
        .I1(I474_out),
        .I2(I475_out),
        .I3(I476_out),
        .I4(I477_out),
        .O(x_nl1_56));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b56_i_1
       (.I0(tri_l1_b27_i_2_n_0),
        .I1(tri_l1_b9_i_2_n_0),
        .I2(s[34]),
        .I3(s[16]),
        .I4(tri_l1_b3_i_2_n_0),
        .I5(tri_l1_b20_i_2_n_0),
        .O(I477_out));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b57
       (.I0(I474_out),
        .I1(I475_out),
        .I2(I476_out),
        .I3(I477_out),
        .I4(I478_out),
        .O(x_nl1_57));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b57_i_1
       (.I0(s[33]),
        .I1(s[32]),
        .I2(tri_l1_b3_i_2_n_0),
        .I3(tri_l1_b45_i_2_n_0),
        .I4(tri_l1_b27_i_2_n_0),
        .O(I478_out));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b58
       (.I0(I475_out),
        .I1(I476_out),
        .I2(I477_out),
        .I3(I478_out),
        .I4(I479_out),
        .O(x_nl1_58));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b58_i_1
       (.I0(s[32]),
        .I1(s[17]),
        .I2(tri_l1_b9_i_2_n_0),
        .I3(tri_l1_b3_i_2_n_0),
        .I4(tri_l1_b27_i_2_n_0),
        .O(I479_out));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b59
       (.I0(I476_out),
        .I1(I477_out),
        .I2(I478_out),
        .I3(I479_out),
        .I4(I480_out),
        .O(x_nl1_59));
  LUT3 #(
    .INIT(8'h96)) 
    tri_l1_b59_i_1
       (.I0(tri_l1_b45_i_2_n_0),
        .I1(tri_l1_b27_i_2_n_0),
        .I2(tri_l1_b3_i_2_n_0),
        .O(I480_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b5_i_1
       (.I0(tri_l1_b0_i_9_n_0),
        .I1(tri_l1_b0_i_8_n_0),
        .I2(tri_l1_b3_i_2_n_0),
        .I3(tri_l1_b0_i_7_n_0),
        .I4(s[22]),
        .I5(s[23]),
        .O(I49_out));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b6
       (.I0(I45_out),
        .I1(I46_out),
        .I2(I48_out),
        .I3(I49_out),
        .I4(I411_out),
        .O(x_nl1_6));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b6_i_1
       (.I0(s[21]),
        .I1(s[43]),
        .I2(tri_l1_b4_i_3_n_0),
        .I3(tri_l1_b0_i_8_n_0),
        .I4(tri_l1_b4_i_4_n_0),
        .I5(tri_l1_b6_i_2_n_0),
        .O(I411_out));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b6_i_2
       (.I0(s[41]),
        .I1(s[40]),
        .I2(s[22]),
        .I3(s[23]),
        .O(tri_l1_b6_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b7
       (.I0(I46_out),
        .I1(I48_out),
        .I2(I49_out),
        .I3(I411_out),
        .I4(I412_out),
        .O(x_nl1_7));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b7_i_1
       (.I0(tri_l1_b0_i_9_n_0),
        .I1(tri_l1_b0_i_8_n_0),
        .I2(tri_l1_b3_i_2_n_0),
        .I3(tri_l1_b0_i_7_n_0),
        .I4(tri_l1_b7_i_2_n_0),
        .O(I412_out));
  LUT4 #(
    .INIT(16'h6996)) 
    tri_l1_b7_i_2
       (.I0(s[20]),
        .I1(s[21]),
        .I2(s[22]),
        .I3(s[23]),
        .O(tri_l1_b7_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b8
       (.I0(I48_out),
        .I1(I49_out),
        .I2(I411_out),
        .I3(I412_out),
        .I4(I414_out),
        .O(x_nl1_8));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b8_i_1
       (.I0(s[19]),
        .I1(s[40]),
        .I2(tri_l1_b4_i_3_n_0),
        .I3(tri_l1_b0_i_8_n_0),
        .I4(tri_l1_b4_i_4_n_0),
        .I5(tri_l1_b8_i_2_n_0),
        .O(I414_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b8_i_2
       (.I0(s[23]),
        .I1(s[22]),
        .I2(s[21]),
        .I3(s[20]),
        .I4(s[43]),
        .I5(s[42]),
        .O(tri_l1_b8_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l1_b9
       (.I0(I49_out),
        .I1(I411_out),
        .I2(I412_out),
        .I3(I414_out),
        .I4(I415_out),
        .O(x_nl1_9));
  LUT5 #(
    .INIT(32'h96696996)) 
    tri_l1_b9_i_1
       (.I0(tri_l1_b0_i_9_n_0),
        .I1(tri_l1_b0_i_8_n_0),
        .I2(tri_l1_b3_i_2_n_0),
        .I3(tri_l1_b0_i_7_n_0),
        .I4(tri_l1_b9_i_2_n_0),
        .O(I415_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    tri_l1_b9_i_2
       (.I0(s[23]),
        .I1(s[22]),
        .I2(s[21]),
        .I3(s[20]),
        .I4(s[19]),
        .I5(s[18]),
        .O(tri_l1_b9_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b10
       (.I0(x_nl1_10),
        .I1(x_nl1_9),
        .I2(x_nl1_8),
        .I3(x_nl1_7),
        .I4(x_nl1_6),
        .O(tri_l2_b10_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b11
       (.I0(x_nl1_11),
        .I1(x_nl1_10),
        .I2(x_nl1_9),
        .I3(x_nl1_8),
        .I4(x_nl1_7),
        .O(tri_l2_b11_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b12
       (.I0(x_nl1_12),
        .I1(x_nl1_11),
        .I2(x_nl1_10),
        .I3(x_nl1_9),
        .I4(x_nl1_8),
        .O(tri_l2_b12_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b13
       (.I0(x_nl1_13),
        .I1(x_nl1_12),
        .I2(x_nl1_11),
        .I3(x_nl1_10),
        .I4(x_nl1_9),
        .O(tri_l2_b13_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b14
       (.I0(x_nl1_14),
        .I1(x_nl1_13),
        .I2(x_nl1_12),
        .I3(x_nl1_11),
        .I4(x_nl1_10),
        .O(tri_l2_b14_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b15
       (.I0(x_nl1_15),
        .I1(x_nl1_14),
        .I2(x_nl1_13),
        .I3(x_nl1_12),
        .I4(x_nl1_11),
        .O(tri_l2_b15_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b16
       (.I0(x_nl1_16),
        .I1(x_nl1_15),
        .I2(x_nl1_14),
        .I3(x_nl1_13),
        .I4(x_nl1_12),
        .O(tri_l2_b16_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b17
       (.I0(x_nl1_17),
        .I1(x_nl1_16),
        .I2(x_nl1_15),
        .I3(x_nl1_14),
        .I4(x_nl1_13),
        .O(tri_l2_b17_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b18
       (.I0(x_nl1_18),
        .I1(x_nl1_17),
        .I2(x_nl1_16),
        .I3(x_nl1_15),
        .I4(x_nl1_14),
        .O(tri_l2_b18_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b19
       (.I0(x_nl1_19),
        .I1(x_nl1_18),
        .I2(x_nl1_17),
        .I3(x_nl1_16),
        .I4(x_nl1_15),
        .O(tri_l2_b19_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b20
       (.I0(x_nl1_20),
        .I1(x_nl1_19),
        .I2(x_nl1_18),
        .I3(x_nl1_17),
        .I4(x_nl1_16),
        .O(tri_l2_b20_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b21
       (.I0(x_nl1_21),
        .I1(x_nl1_20),
        .I2(x_nl1_19),
        .I3(x_nl1_18),
        .I4(x_nl1_17),
        .O(tri_l2_b21_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b22
       (.I0(x_nl1_22),
        .I1(x_nl1_21),
        .I2(x_nl1_20),
        .I3(x_nl1_19),
        .I4(x_nl1_18),
        .O(tri_l2_b22_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b23
       (.I0(x_nl1_23),
        .I1(x_nl1_22),
        .I2(x_nl1_21),
        .I3(x_nl1_20),
        .I4(x_nl1_19),
        .O(tri_l2_b23_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b24
       (.I0(x_nl1_24),
        .I1(x_nl1_23),
        .I2(x_nl1_22),
        .I3(x_nl1_21),
        .I4(x_nl1_20),
        .O(tri_l2_b24_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b25
       (.I0(x_nl1_25),
        .I1(x_nl1_24),
        .I2(x_nl1_23),
        .I3(x_nl1_22),
        .I4(x_nl1_21),
        .O(tri_l2_b25_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b26
       (.I0(x_nl1_26),
        .I1(x_nl1_25),
        .I2(x_nl1_24),
        .I3(x_nl1_23),
        .I4(x_nl1_22),
        .O(tri_l2_b26_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b27
       (.I0(x_nl1_27),
        .I1(x_nl1_26),
        .I2(x_nl1_25),
        .I3(x_nl1_24),
        .I4(x_nl1_23),
        .O(tri_l2_b27_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b28
       (.I0(x_nl1_28),
        .I1(x_nl1_27),
        .I2(x_nl1_26),
        .I3(x_nl1_25),
        .I4(x_nl1_24),
        .O(tri_l2_b28_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b29
       (.I0(x_nl1_29),
        .I1(x_nl1_28),
        .I2(x_nl1_27),
        .I3(x_nl1_26),
        .I4(x_nl1_25),
        .O(tri_l2_b29_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b30
       (.I0(x_nl1_30),
        .I1(x_nl1_29),
        .I2(x_nl1_28),
        .I3(x_nl1_27),
        .I4(x_nl1_26),
        .O(tri_l2_b30_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b31
       (.I0(x_nl1_31),
        .I1(x_nl1_30),
        .I2(x_nl1_29),
        .I3(x_nl1_28),
        .I4(x_nl1_27),
        .O(tri_l2_b31_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b32
       (.I0(x_nl1_32),
        .I1(x_nl1_31),
        .I2(x_nl1_30),
        .I3(x_nl1_29),
        .I4(x_nl1_28),
        .O(tri_l2_b32_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b33
       (.I0(x_nl1_33),
        .I1(x_nl1_32),
        .I2(x_nl1_31),
        .I3(x_nl1_30),
        .I4(x_nl1_29),
        .O(tri_l2_b33_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b34
       (.I0(x_nl1_34),
        .I1(x_nl1_33),
        .I2(x_nl1_32),
        .I3(x_nl1_31),
        .I4(x_nl1_30),
        .O(tri_l2_b34_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b35
       (.I0(x_nl1_35),
        .I1(x_nl1_34),
        .I2(x_nl1_33),
        .I3(x_nl1_32),
        .I4(x_nl1_31),
        .O(tri_l2_b35_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b36
       (.I0(x_nl1_36),
        .I1(x_nl1_35),
        .I2(x_nl1_34),
        .I3(x_nl1_33),
        .I4(x_nl1_32),
        .O(tri_l2_b36_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b37
       (.I0(x_nl1_37),
        .I1(x_nl1_36),
        .I2(x_nl1_35),
        .I3(x_nl1_34),
        .I4(x_nl1_33),
        .O(tri_l2_b37_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b38
       (.I0(x_nl1_38),
        .I1(x_nl1_37),
        .I2(x_nl1_36),
        .I3(x_nl1_35),
        .I4(x_nl1_34),
        .O(tri_l2_b38_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b39
       (.I0(x_nl1_39),
        .I1(x_nl1_38),
        .I2(x_nl1_37),
        .I3(x_nl1_36),
        .I4(x_nl1_35),
        .O(tri_l2_b39_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b4
       (.I0(x_nl1_4),
        .I1(x_nl1_3),
        .I2(x_nl1_2),
        .I3(x_nl1_1),
        .I4(x_nl1_0),
        .O(tri_l2_b4_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b40
       (.I0(x_nl1_40),
        .I1(x_nl1_39),
        .I2(x_nl1_38),
        .I3(x_nl1_37),
        .I4(x_nl1_36),
        .O(tri_l2_b40_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b41
       (.I0(x_nl1_41),
        .I1(x_nl1_40),
        .I2(x_nl1_39),
        .I3(x_nl1_38),
        .I4(x_nl1_37),
        .O(tri_l2_b41_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b42
       (.I0(x_nl1_42),
        .I1(x_nl1_41),
        .I2(x_nl1_40),
        .I3(x_nl1_39),
        .I4(x_nl1_38),
        .O(tri_l2_b42_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b43
       (.I0(x_nl1_43),
        .I1(x_nl1_42),
        .I2(x_nl1_41),
        .I3(x_nl1_40),
        .I4(x_nl1_39),
        .O(tri_l2_b43_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b44
       (.I0(x_nl1_44),
        .I1(x_nl1_43),
        .I2(x_nl1_42),
        .I3(x_nl1_41),
        .I4(x_nl1_40),
        .O(tri_l2_b44_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b45
       (.I0(x_nl1_45),
        .I1(x_nl1_44),
        .I2(x_nl1_43),
        .I3(x_nl1_42),
        .I4(x_nl1_41),
        .O(tri_l2_b45_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b46
       (.I0(x_nl1_46),
        .I1(x_nl1_45),
        .I2(x_nl1_44),
        .I3(x_nl1_43),
        .I4(x_nl1_42),
        .O(tri_l2_b46_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b47
       (.I0(x_nl1_47),
        .I1(x_nl1_46),
        .I2(x_nl1_45),
        .I3(x_nl1_44),
        .I4(x_nl1_43),
        .O(tri_l2_b47_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b48
       (.I0(x_nl1_48),
        .I1(x_nl1_47),
        .I2(x_nl1_46),
        .I3(x_nl1_45),
        .I4(x_nl1_44),
        .O(tri_l2_b48_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b49
       (.I0(x_nl1_49),
        .I1(x_nl1_48),
        .I2(x_nl1_47),
        .I3(x_nl1_46),
        .I4(x_nl1_45),
        .O(tri_l2_b49_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b5
       (.I0(x_nl1_5),
        .I1(x_nl1_4),
        .I2(x_nl1_3),
        .I3(x_nl1_2),
        .I4(x_nl1_1),
        .O(tri_l2_b5_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b50
       (.I0(x_nl1_50),
        .I1(x_nl1_49),
        .I2(x_nl1_48),
        .I3(x_nl1_47),
        .I4(x_nl1_46),
        .O(tri_l2_b50_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b51
       (.I0(x_nl1_51),
        .I1(x_nl1_50),
        .I2(x_nl1_49),
        .I3(x_nl1_48),
        .I4(x_nl1_47),
        .O(tri_l2_b51_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b52
       (.I0(x_nl1_52),
        .I1(x_nl1_51),
        .I2(x_nl1_50),
        .I3(x_nl1_49),
        .I4(x_nl1_48),
        .O(tri_l2_b52_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b53
       (.I0(x_nl1_53),
        .I1(x_nl1_52),
        .I2(x_nl1_51),
        .I3(x_nl1_50),
        .I4(x_nl1_49),
        .O(tri_l2_b53_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b54
       (.I0(x_nl1_54),
        .I1(x_nl1_53),
        .I2(x_nl1_52),
        .I3(x_nl1_51),
        .I4(x_nl1_50),
        .O(tri_l2_b54_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b55
       (.I0(x_nl1_55),
        .I1(x_nl1_54),
        .I2(x_nl1_53),
        .I3(x_nl1_52),
        .I4(x_nl1_51),
        .O(tri_l2_b55_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b56
       (.I0(x_nl1_56),
        .I1(x_nl1_55),
        .I2(x_nl1_54),
        .I3(x_nl1_53),
        .I4(x_nl1_52),
        .O(tri_l2_b56_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b57
       (.I0(x_nl1_57),
        .I1(x_nl1_56),
        .I2(x_nl1_55),
        .I3(x_nl1_54),
        .I4(x_nl1_53),
        .O(tri_l2_b57_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b58
       (.I0(x_nl1_58),
        .I1(x_nl1_57),
        .I2(x_nl1_56),
        .I3(x_nl1_55),
        .I4(x_nl1_54),
        .O(tri_l2_b58_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b59
       (.I0(x_nl1_59),
        .I1(x_nl1_58),
        .I2(x_nl1_57),
        .I3(x_nl1_56),
        .I4(x_nl1_55),
        .O(tri_l2_b59_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b6
       (.I0(x_nl1_6),
        .I1(x_nl1_5),
        .I2(x_nl1_4),
        .I3(x_nl1_3),
        .I4(x_nl1_2),
        .O(tri_l2_b6_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b60
       (.I0(I477_out),
        .I1(x_nl1_59),
        .I2(x_nl1_58),
        .I3(x_nl1_57),
        .I4(x_nl1_56),
        .O(tri_l2_b60_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b61
       (.I0(I478_out),
        .I1(I477_out),
        .I2(x_nl1_59),
        .I3(x_nl1_58),
        .I4(x_nl1_57),
        .O(tri_l2_b61_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b62
       (.I0(I479_out),
        .I1(I478_out),
        .I2(I477_out),
        .I3(x_nl1_59),
        .I4(x_nl1_58),
        .O(tri_l2_b62_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b63
       (.I0(I480_out),
        .I1(I479_out),
        .I2(I478_out),
        .I3(I477_out),
        .I4(x_nl1_59),
        .O(O));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b7
       (.I0(x_nl1_7),
        .I1(x_nl1_6),
        .I2(x_nl1_5),
        .I3(x_nl1_4),
        .I4(x_nl1_3),
        .O(tri_l2_b7_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b8
       (.I0(x_nl1_8),
        .I1(x_nl1_7),
        .I2(x_nl1_6),
        .I3(x_nl1_5),
        .I4(x_nl1_4),
        .O(tri_l2_b8_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    tri_l2_b9
       (.I0(x_nl1_9),
        .I1(x_nl1_8),
        .I2(x_nl1_7),
        .I3(x_nl1_6),
        .I4(x_nl1_5),
        .O(tri_l2_b9_n_0));
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[0]_i_1 
       (.I0(a[0]),
        .I1(x_nl1_0),
        .I2(load),
        .O(p_1_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[10]_i_1 
       (.I0(a[10]),
        .I1(tri_l2_b10_n_0),
        .I2(load),
        .O(p_1_in[10]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[11]_i_1 
       (.I0(a[11]),
        .I1(tri_l2_b11_n_0),
        .I2(load),
        .O(p_1_in[11]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[12]_i_1 
       (.I0(a[12]),
        .I1(tri_l2_b12_n_0),
        .I2(load),
        .O(p_1_in[12]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[13]_i_1 
       (.I0(a[13]),
        .I1(tri_l2_b13_n_0),
        .I2(load),
        .O(p_1_in[13]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[14]_i_1 
       (.I0(a[14]),
        .I1(tri_l2_b14_n_0),
        .I2(load),
        .O(p_1_in[14]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[15]_i_1 
       (.I0(a[15]),
        .I1(tri_l2_b15_n_0),
        .I2(load),
        .O(p_1_in[15]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[16]_i_1 
       (.I0(a[16]),
        .I1(tri_l2_b16_n_0),
        .I2(load),
        .O(p_1_in[16]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[17]_i_1 
       (.I0(a[17]),
        .I1(tri_l2_b17_n_0),
        .I2(load),
        .O(p_1_in[17]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[18]_i_1 
       (.I0(a[18]),
        .I1(tri_l2_b18_n_0),
        .I2(load),
        .O(p_1_in[18]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[19]_i_1 
       (.I0(a[19]),
        .I1(tri_l2_b19_n_0),
        .I2(load),
        .O(p_1_in[19]));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[1]_i_1 
       (.I0(a[1]),
        .I1(x_nl1_1),
        .I2(load),
        .O(p_1_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[20]_i_1 
       (.I0(a[20]),
        .I1(tri_l2_b20_n_0),
        .I2(load),
        .O(p_1_in[20]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[21]_i_1 
       (.I0(a[21]),
        .I1(tri_l2_b21_n_0),
        .I2(load),
        .O(p_1_in[21]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[22]_i_1 
       (.I0(a[22]),
        .I1(tri_l2_b22_n_0),
        .I2(load),
        .O(p_1_in[22]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[23]_i_1 
       (.I0(a[23]),
        .I1(tri_l2_b23_n_0),
        .I2(load),
        .O(p_1_in[23]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[24]_i_1 
       (.I0(a[24]),
        .I1(tri_l2_b24_n_0),
        .I2(load),
        .O(p_1_in[24]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[25]_i_1 
       (.I0(a[25]),
        .I1(tri_l2_b25_n_0),
        .I2(load),
        .O(p_1_in[25]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[26]_i_1 
       (.I0(a[26]),
        .I1(tri_l2_b26_n_0),
        .I2(load),
        .O(p_1_in[26]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[27]_i_1 
       (.I0(a[27]),
        .I1(tri_l2_b27_n_0),
        .I2(load),
        .O(p_1_in[27]));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[28]_i_1 
       (.I0(a[28]),
        .I1(tri_l2_b28_n_0),
        .I2(load),
        .O(p_1_in[28]));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[29]_i_1 
       (.I0(a[29]),
        .I1(tri_l2_b29_n_0),
        .I2(load),
        .O(p_1_in[29]));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[2]_i_1 
       (.I0(a[2]),
        .I1(x_nl1_2),
        .I2(load),
        .O(p_1_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[30]_i_1 
       (.I0(a[30]),
        .I1(tri_l2_b30_n_0),
        .I2(load),
        .O(p_1_in[30]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[31]_i_1 
       (.I0(a[31]),
        .I1(tri_l2_b31_n_0),
        .I2(load),
        .O(p_1_in[31]));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[32]_i_1 
       (.I0(a[32]),
        .I1(tri_l2_b32_n_0),
        .I2(load),
        .O(p_1_in[32]));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[33]_i_1 
       (.I0(a[33]),
        .I1(tri_l2_b33_n_0),
        .I2(load),
        .O(p_1_in[33]));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[34]_i_1 
       (.I0(a[34]),
        .I1(tri_l2_b34_n_0),
        .I2(load),
        .O(p_1_in[34]));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[35]_i_1 
       (.I0(a[35]),
        .I1(tri_l2_b35_n_0),
        .I2(load),
        .O(p_1_in[35]));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[36]_i_1 
       (.I0(a[36]),
        .I1(tri_l2_b36_n_0),
        .I2(load),
        .O(p_1_in[36]));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[37]_i_1 
       (.I0(a[37]),
        .I1(tri_l2_b37_n_0),
        .I2(load),
        .O(p_1_in[37]));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[38]_i_1 
       (.I0(a[38]),
        .I1(tri_l2_b38_n_0),
        .I2(load),
        .O(p_1_in[38]));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[39]_i_1 
       (.I0(a[39]),
        .I1(tri_l2_b39_n_0),
        .I2(load),
        .O(p_1_in[39]));
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[3]_i_1 
       (.I0(a[3]),
        .I1(x_nl1_3),
        .I2(load),
        .O(p_1_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[40]_i_1 
       (.I0(a[40]),
        .I1(tri_l2_b40_n_0),
        .I2(load),
        .O(p_1_in[40]));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[41]_i_1 
       (.I0(a[41]),
        .I1(tri_l2_b41_n_0),
        .I2(load),
        .O(p_1_in[41]));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[42]_i_1 
       (.I0(a[42]),
        .I1(tri_l2_b42_n_0),
        .I2(load),
        .O(p_1_in[42]));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[43]_i_1 
       (.I0(a[43]),
        .I1(tri_l2_b43_n_0),
        .I2(load),
        .O(p_1_in[43]));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[44]_i_1 
       (.I0(a[44]),
        .I1(tri_l2_b44_n_0),
        .I2(load),
        .O(p_1_in[44]));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[45]_i_1 
       (.I0(a[45]),
        .I1(tri_l2_b45_n_0),
        .I2(load),
        .O(p_1_in[45]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[46]_i_1 
       (.I0(a[46]),
        .I1(tri_l2_b46_n_0),
        .I2(load),
        .O(p_1_in[46]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[47]_i_1 
       (.I0(a[47]),
        .I1(tri_l2_b47_n_0),
        .I2(load),
        .O(p_1_in[47]));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[48]_i_1 
       (.I0(a[48]),
        .I1(tri_l2_b48_n_0),
        .I2(load),
        .O(p_1_in[48]));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[49]_i_1 
       (.I0(a[49]),
        .I1(tri_l2_b49_n_0),
        .I2(load),
        .O(p_1_in[49]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[4]_i_1 
       (.I0(a[4]),
        .I1(tri_l2_b4_n_0),
        .I2(load),
        .O(p_1_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[50]_i_1 
       (.I0(a[50]),
        .I1(tri_l2_b50_n_0),
        .I2(load),
        .O(p_1_in[50]));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[51]_i_1 
       (.I0(a[51]),
        .I1(tri_l2_b51_n_0),
        .I2(load),
        .O(p_1_in[51]));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[52]_i_1 
       (.I0(a[52]),
        .I1(tri_l2_b52_n_0),
        .I2(load),
        .O(p_1_in[52]));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[53]_i_1 
       (.I0(a[53]),
        .I1(tri_l2_b53_n_0),
        .I2(load),
        .O(p_1_in[53]));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[54]_i_1 
       (.I0(a[54]),
        .I1(tri_l2_b54_n_0),
        .I2(load),
        .O(p_1_in[54]));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[55]_i_1 
       (.I0(a[55]),
        .I1(tri_l2_b55_n_0),
        .I2(load),
        .O(p_1_in[55]));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[56]_i_1 
       (.I0(a[56]),
        .I1(tri_l2_b56_n_0),
        .I2(load),
        .O(p_1_in[56]));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[57]_i_1 
       (.I0(a[57]),
        .I1(tri_l2_b57_n_0),
        .I2(load),
        .O(p_1_in[57]));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[58]_i_1 
       (.I0(a[58]),
        .I1(tri_l2_b58_n_0),
        .I2(load),
        .O(p_1_in[58]));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[59]_i_1 
       (.I0(a[59]),
        .I1(tri_l2_b59_n_0),
        .I2(load),
        .O(p_1_in[59]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[5]_i_1 
       (.I0(a[5]),
        .I1(tri_l2_b5_n_0),
        .I2(load),
        .O(p_1_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[60]_i_1 
       (.I0(a[60]),
        .I1(tri_l2_b60_n_0),
        .I2(load),
        .O(p_1_in[60]));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[61]_i_1 
       (.I0(a[61]),
        .I1(tri_l2_b61_n_0),
        .I2(load),
        .O(p_1_in[61]));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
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
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[63]_i_2 
       (.I0(a[63]),
        .I1(O),
        .I2(load),
        .O(p_1_in[63]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[6]_i_1 
       (.I0(a[6]),
        .I1(tri_l2_b6_n_0),
        .I2(load),
        .O(p_1_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[7]_i_1 
       (.I0(a[7]),
        .I1(tri_l2_b7_n_0),
        .I2(load),
        .O(p_1_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[8]_i_1 
       (.I0(a[8]),
        .I1(tri_l2_b8_n_0),
        .I2(load),
        .O(p_1_in[8]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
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
