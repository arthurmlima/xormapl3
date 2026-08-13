// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Thu Aug 13 14:11:10 2026
// Host        : arthur-Precision-5820-Tower-X-Series running 64-bit Ubuntu 22.04.5 LTS
// Command     : write_verilog -force -mode timesim -rename_top xormap_post -sdf_anno true -sdf_file
//               /home/arthur/xormapverilog/results/proposals/vivado_route/k64_chi/post_timesim.sdf
//               /home/arthur/xormapverilog/results/proposals/vivado_route/k64_chi/post_timesim.v
// Design      : Ben_xormap_64_chi
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7z007sclg225-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* ECO_CHECKSUM = "8740a4d9" *) 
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
  wire en;
  wire load;
  wire [63:0]p_1_in;
  wire rst;
  wire [63:0]s;
  wire \x_reg[10]_i_2_n_0 ;
  wire \x_reg[11]_i_2_n_0 ;
  wire \x_reg[12]_i_2_n_0 ;
  wire \x_reg[13]_i_2_n_0 ;
  wire \x_reg[14]_i_2_n_0 ;
  wire \x_reg[15]_i_2_n_0 ;
  wire \x_reg[16]_i_2_n_0 ;
  wire \x_reg[16]_i_3_n_0 ;
  wire \x_reg[18]_i_2_n_0 ;
  wire \x_reg[18]_i_3_n_0 ;
  wire \x_reg[18]_i_4_n_0 ;
  wire \x_reg[18]_i_5_n_0 ;
  wire \x_reg[18]_i_6_n_0 ;
  wire \x_reg[19]_i_2_n_0 ;
  wire \x_reg[1]_i_2_n_0 ;
  wire \x_reg[20]_i_2_n_0 ;
  wire \x_reg[20]_i_3_n_0 ;
  wire \x_reg[21]_i_2_n_0 ;
  wire \x_reg[22]_i_2_n_0 ;
  wire \x_reg[22]_i_3_n_0 ;
  wire \x_reg[23]_i_2_n_0 ;
  wire \x_reg[24]_i_2_n_0 ;
  wire \x_reg[24]_i_3_n_0 ;
  wire \x_reg[25]_i_2_n_0 ;
  wire \x_reg[26]_i_2_n_0 ;
  wire \x_reg[26]_i_3_n_0 ;
  wire \x_reg[26]_i_4_n_0 ;
  wire \x_reg[27]_i_2_n_0 ;
  wire \x_reg[28]_i_2_n_0 ;
  wire \x_reg[28]_i_3_n_0 ;
  wire \x_reg[28]_i_4_n_0 ;
  wire \x_reg[28]_i_5_n_0 ;
  wire \x_reg[28]_i_6_n_0 ;
  wire \x_reg[29]_i_2_n_0 ;
  wire \x_reg[29]_i_3_n_0 ;
  wire \x_reg[29]_i_4_n_0 ;
  wire \x_reg[29]_i_5_n_0 ;
  wire \x_reg[29]_i_6_n_0 ;
  wire \x_reg[29]_i_7_n_0 ;
  wire \x_reg[2]_i_2_n_0 ;
  wire \x_reg[30]_i_2_n_0 ;
  wire \x_reg[30]_i_3_n_0 ;
  wire \x_reg[30]_i_4_n_0 ;
  wire \x_reg[30]_i_5_n_0 ;
  wire \x_reg[31]_i_2_n_0 ;
  wire \x_reg[31]_i_3_n_0 ;
  wire \x_reg[32]_i_10_n_0 ;
  wire \x_reg[32]_i_11_n_0 ;
  wire \x_reg[32]_i_12_n_0 ;
  wire \x_reg[32]_i_2_n_0 ;
  wire \x_reg[32]_i_3_n_0 ;
  wire \x_reg[32]_i_4_n_0 ;
  wire \x_reg[32]_i_5_n_0 ;
  wire \x_reg[32]_i_6_n_0 ;
  wire \x_reg[32]_i_7_n_0 ;
  wire \x_reg[32]_i_8_n_0 ;
  wire \x_reg[32]_i_9_n_0 ;
  wire \x_reg[34]_i_2_n_0 ;
  wire \x_reg[35]_i_2_n_0 ;
  wire \x_reg[35]_i_3_n_0 ;
  wire \x_reg[36]_i_2_n_0 ;
  wire \x_reg[36]_i_3_n_0 ;
  wire \x_reg[37]_i_2_n_0 ;
  wire \x_reg[38]_i_2_n_0 ;
  wire \x_reg[38]_i_3_n_0 ;
  wire \x_reg[38]_i_4_n_0 ;
  wire \x_reg[39]_i_2_n_0 ;
  wire \x_reg[3]_i_2_n_0 ;
  wire \x_reg[40]_i_2_n_0 ;
  wire \x_reg[40]_i_3_n_0 ;
  wire \x_reg[41]_i_2_n_0 ;
  wire \x_reg[42]_i_2_n_0 ;
  wire \x_reg[42]_i_3_n_0 ;
  wire \x_reg[42]_i_4_n_0 ;
  wire \x_reg[43]_i_2_n_0 ;
  wire \x_reg[44]_i_2_n_0 ;
  wire \x_reg[44]_i_3_n_0 ;
  wire \x_reg[45]_i_2_n_0 ;
  wire \x_reg[46]_i_2_n_0 ;
  wire \x_reg[46]_i_3_n_0 ;
  wire \x_reg[46]_i_4_n_0 ;
  wire \x_reg[46]_i_5_n_0 ;
  wire \x_reg[48]_i_2_n_0 ;
  wire \x_reg[49]_i_2_n_0 ;
  wire \x_reg[49]_i_3_n_0 ;
  wire \x_reg[4]_i_2_n_0 ;
  wire \x_reg[4]_i_3_n_0 ;
  wire \x_reg[50]_i_2_n_0 ;
  wire \x_reg[50]_i_3_n_0 ;
  wire \x_reg[50]_i_4_n_0 ;
  wire \x_reg[50]_i_5_n_0 ;
  wire \x_reg[50]_i_6_n_0 ;
  wire \x_reg[51]_i_2_n_0 ;
  wire \x_reg[51]_i_3_n_0 ;
  wire \x_reg[51]_i_4_n_0 ;
  wire \x_reg[51]_i_5_n_0 ;
  wire \x_reg[51]_i_6_n_0 ;
  wire \x_reg[52]_i_2_n_0 ;
  wire \x_reg[52]_i_3_n_0 ;
  wire \x_reg[53]_i_2_n_0 ;
  wire \x_reg[54]_i_2_n_0 ;
  wire \x_reg[54]_i_3_n_0 ;
  wire \x_reg[54]_i_4_n_0 ;
  wire \x_reg[54]_i_5_n_0 ;
  wire \x_reg[55]_i_2_n_0 ;
  wire \x_reg[55]_i_3_n_0 ;
  wire \x_reg[56]_i_2_n_0 ;
  wire \x_reg[56]_i_3_n_0 ;
  wire \x_reg[57]_i_2_n_0 ;
  wire \x_reg[58]_i_2_n_0 ;
  wire \x_reg[58]_i_3_n_0 ;
  wire \x_reg[58]_i_4_n_0 ;
  wire \x_reg[58]_i_5_n_0 ;
  wire \x_reg[59]_i_2_n_0 ;
  wire \x_reg[5]_i_2_n_0 ;
  wire \x_reg[5]_i_3_n_0 ;
  wire \x_reg[60]_i_2_n_0 ;
  wire \x_reg[60]_i_3_n_0 ;
  wire \x_reg[60]_i_4_n_0 ;
  wire \x_reg[62]_i_2_n_0 ;
  wire \x_reg[62]_i_3_n_0 ;
  wire \x_reg[62]_i_4_n_0 ;
  wire \x_reg[63]_i_10_n_0 ;
  wire \x_reg[63]_i_1_n_0 ;
  wire \x_reg[63]_i_3_n_0 ;
  wire \x_reg[63]_i_4_n_0 ;
  wire \x_reg[63]_i_5_n_0 ;
  wire \x_reg[63]_i_6_n_0 ;
  wire \x_reg[63]_i_7_n_0 ;
  wire \x_reg[63]_i_8_n_0 ;
  wire \x_reg[63]_i_9_n_0 ;
  wire \x_reg[6]_i_2_n_0 ;
  wire \x_reg[6]_i_3_n_0 ;
  wire \x_reg[7]_i_2_n_0 ;
  wire \x_reg[7]_i_3_n_0 ;
  wire \x_reg[8]_i_2_n_0 ;
  wire \x_reg[9]_i_2_n_0 ;

initial begin
 $sdf_annotate("/home/arthur/xormapverilog/results/proposals/vivado_route/k64_chi/post_timesim.sdf",,,,"tool_control");
end
  LUT6 #(
    .INIT(64'hB8B88BB8B88BB8B8)) 
    \x_reg[0]_i_1 
       (.I0(a[0]),
        .I1(load),
        .I2(\x_reg[2]_i_2_n_0 ),
        .I3(\x_reg[63]_i_5_n_0 ),
        .I4(\x_reg[32]_i_2_n_0 ),
        .I5(\x_reg[32]_i_3_n_0 ),
        .O(p_1_in[0]));
  LUT5 #(
    .INIT(32'h8B8BB88B)) 
    \x_reg[10]_i_1 
       (.I0(a[10]),
        .I1(load),
        .I2(\x_reg[12]_i_2_n_0 ),
        .I3(\x_reg[11]_i_2_n_0 ),
        .I4(\x_reg[10]_i_2_n_0 ),
        .O(p_1_in[10]));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[10]_i_2 
       (.I0(\x_reg[63]_i_7_n_0 ),
        .I1(s[44]),
        .I2(s[47]),
        .I3(\x_reg[32]_i_8_n_0 ),
        .I4(s[45]),
        .I5(s[46]),
        .O(\x_reg[10]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h8B8BB88B)) 
    \x_reg[11]_i_1 
       (.I0(a[11]),
        .I1(load),
        .I2(\x_reg[13]_i_2_n_0 ),
        .I3(\x_reg[12]_i_2_n_0 ),
        .I4(\x_reg[11]_i_2_n_0 ),
        .O(p_1_in[11]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[11]_i_2 
       (.I0(s[22]),
        .I1(\x_reg[31]_i_3_n_0 ),
        .I2(s[63]),
        .I3(\x_reg[54]_i_4_n_0 ),
        .I4(\x_reg[29]_i_7_n_0 ),
        .I5(\x_reg[63]_i_7_n_0 ),
        .O(\x_reg[11]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h8B8BB88B)) 
    \x_reg[12]_i_1 
       (.I0(a[12]),
        .I1(load),
        .I2(\x_reg[14]_i_2_n_0 ),
        .I3(\x_reg[13]_i_2_n_0 ),
        .I4(\x_reg[12]_i_2_n_0 ),
        .O(p_1_in[12]));
  LUT5 #(
    .INIT(32'h69969669)) 
    \x_reg[12]_i_2 
       (.I0(\x_reg[32]_i_5_n_0 ),
        .I1(s[63]),
        .I2(s[41]),
        .I3(\x_reg[63]_i_7_n_0 ),
        .I4(\x_reg[56]_i_3_n_0 ),
        .O(\x_reg[12]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h8BB88B8B)) 
    \x_reg[13]_i_1 
       (.I0(a[13]),
        .I1(load),
        .I2(\x_reg[15]_i_2_n_0 ),
        .I3(\x_reg[13]_i_2_n_0 ),
        .I4(\x_reg[14]_i_2_n_0 ),
        .O(p_1_in[13]));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[13]_i_2 
       (.I0(s[22]),
        .I1(s[21]),
        .I2(s[20]),
        .I3(\x_reg[31]_i_3_n_0 ),
        .I4(\x_reg[32]_i_8_n_0 ),
        .I5(\x_reg[63]_i_7_n_0 ),
        .O(\x_reg[13]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h8B8BB88B)) 
    \x_reg[14]_i_1 
       (.I0(a[14]),
        .I1(load),
        .I2(\x_reg[16]_i_2_n_0 ),
        .I3(\x_reg[15]_i_2_n_0 ),
        .I4(\x_reg[14]_i_2_n_0 ),
        .O(p_1_in[14]));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[14]_i_2 
       (.I0(\x_reg[63]_i_7_n_0 ),
        .I1(\x_reg[63]_i_6_n_0 ),
        .I2(s[63]),
        .I3(\x_reg[32]_i_5_n_0 ),
        .I4(\x_reg[55]_i_3_n_0 ),
        .I5(s[42]),
        .O(\x_reg[14]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h8BB88B8B)) 
    \x_reg[15]_i_1 
       (.I0(a[15]),
        .I1(load),
        .I2(\x_reg[29]_i_4_n_0 ),
        .I3(\x_reg[15]_i_2_n_0 ),
        .I4(\x_reg[16]_i_2_n_0 ),
        .O(p_1_in[15]));
  LUT5 #(
    .INIT(32'h69969669)) 
    \x_reg[15]_i_2 
       (.I0(\x_reg[32]_i_8_n_0 ),
        .I1(\x_reg[31]_i_3_n_0 ),
        .I2(\x_reg[63]_i_7_n_0 ),
        .I3(\x_reg[63]_i_6_n_0 ),
        .I4(s[18]),
        .O(\x_reg[15]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB88BB8B8)) 
    \x_reg[16]_i_1 
       (.I0(a[16]),
        .I1(load),
        .I2(\x_reg[18]_i_3_n_0 ),
        .I3(\x_reg[16]_i_2_n_0 ),
        .I4(\x_reg[29]_i_4_n_0 ),
        .O(p_1_in[16]));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[16]_i_2 
       (.I0(\x_reg[16]_i_3_n_0 ),
        .I1(s[63]),
        .I2(\x_reg[32]_i_5_n_0 ),
        .I3(s[39]),
        .I4(\x_reg[58]_i_3_n_0 ),
        .I5(\x_reg[18]_i_6_n_0 ),
        .O(\x_reg[16]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h69969669)) 
    \x_reg[16]_i_3 
       (.I0(\x_reg[63]_i_7_n_0 ),
        .I1(s[20]),
        .I2(s[19]),
        .I3(s[22]),
        .I4(s[21]),
        .O(\x_reg[16]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8BB8B88B8BB88BB8)) 
    \x_reg[17]_i_1 
       (.I0(a[17]),
        .I1(load),
        .I2(s[15]),
        .I3(s[14]),
        .I4(\x_reg[29]_i_4_n_0 ),
        .I5(\x_reg[18]_i_3_n_0 ),
        .O(p_1_in[17]));
  LUT6 #(
    .INIT(64'h8BB8B8B8B88B8B8B)) 
    \x_reg[18]_i_1 
       (.I0(a[18]),
        .I1(load),
        .I2(\x_reg[18]_i_2_n_0 ),
        .I3(\x_reg[18]_i_3_n_0 ),
        .I4(\x_reg[18]_i_4_n_0 ),
        .I5(\x_reg[18]_i_5_n_0 ),
        .O(p_1_in[18]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[18]_i_2 
       (.I0(\x_reg[60]_i_4_n_0 ),
        .I1(s[37]),
        .I2(\x_reg[32]_i_7_n_0 ),
        .I3(s[63]),
        .I4(\x_reg[32]_i_5_n_0 ),
        .I5(\x_reg[63]_i_10_n_0 ),
        .O(\x_reg[18]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[18]_i_3 
       (.I0(s[63]),
        .I1(\x_reg[32]_i_5_n_0 ),
        .I2(\x_reg[63]_i_10_n_0 ),
        .I3(\x_reg[18]_i_6_n_0 ),
        .I4(s[15]),
        .I5(s[40]),
        .O(\x_reg[18]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[18]_i_4 
       (.I0(s[15]),
        .I1(s[14]),
        .I2(\x_reg[31]_i_3_n_0 ),
        .I3(\x_reg[32]_i_8_n_0 ),
        .I4(\x_reg[63]_i_10_n_0 ),
        .O(\x_reg[18]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h69)) 
    \x_reg[18]_i_5 
       (.I0(s[13]),
        .I1(s[15]),
        .I2(s[14]),
        .O(\x_reg[18]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[18]_i_6 
       (.I0(\x_reg[58]_i_4_n_0 ),
        .I1(s[42]),
        .I2(s[41]),
        .O(\x_reg[18]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hB8B88BB88B8B8BB8)) 
    \x_reg[19]_i_1 
       (.I0(a[19]),
        .I1(load),
        .I2(\x_reg[21]_i_2_n_0 ),
        .I3(\x_reg[29]_i_4_n_0 ),
        .I4(\x_reg[20]_i_2_n_0 ),
        .I5(\x_reg[19]_i_2_n_0 ),
        .O(p_1_in[19]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[19]_i_2 
       (.I0(s[14]),
        .I1(s[15]),
        .O(\x_reg[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8B8B8B8BB88B8BB8)) 
    \x_reg[1]_i_1 
       (.I0(a[1]),
        .I1(load),
        .I2(\x_reg[1]_i_2_n_0 ),
        .I3(\x_reg[63]_i_5_n_0 ),
        .I4(\x_reg[32]_i_2_n_0 ),
        .I5(\x_reg[2]_i_2_n_0 ),
        .O(p_1_in[1]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[1]_i_2 
       (.I0(s[30]),
        .I1(\x_reg[29]_i_7_n_0 ),
        .I2(\x_reg[54]_i_4_n_0 ),
        .I3(s[63]),
        .I4(\x_reg[31]_i_3_n_0 ),
        .O(\x_reg[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8B8B8B8BB88B8BB8)) 
    \x_reg[20]_i_1 
       (.I0(a[20]),
        .I1(load),
        .I2(\x_reg[22]_i_2_n_0 ),
        .I3(\x_reg[21]_i_2_n_0 ),
        .I4(\x_reg[29]_i_4_n_0 ),
        .I5(\x_reg[20]_i_2_n_0 ),
        .O(p_1_in[20]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[20]_i_2 
       (.I0(\x_reg[18]_i_5_n_0 ),
        .I1(\x_reg[63]_i_10_n_0 ),
        .I2(\x_reg[32]_i_5_n_0 ),
        .I3(s[63]),
        .I4(\x_reg[32]_i_7_n_0 ),
        .I5(\x_reg[20]_i_3_n_0 ),
        .O(\x_reg[20]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[20]_i_3 
       (.I0(s[37]),
        .I1(s[35]),
        .I2(s[36]),
        .I3(\x_reg[28]_i_5_n_0 ),
        .I4(s[34]),
        .I5(s[33]),
        .O(\x_reg[20]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8B8B8BB8B8B88BB8)) 
    \x_reg[21]_i_1 
       (.I0(a[21]),
        .I1(load),
        .I2(\x_reg[23]_i_2_n_0 ),
        .I3(\x_reg[29]_i_4_n_0 ),
        .I4(\x_reg[22]_i_2_n_0 ),
        .I5(\x_reg[21]_i_2_n_0 ),
        .O(p_1_in[21]));
  LUT4 #(
    .INIT(16'h9669)) 
    \x_reg[21]_i_2 
       (.I0(s[12]),
        .I1(s[14]),
        .I2(s[15]),
        .I3(s[13]),
        .O(\x_reg[21]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB88BB8B8B8B8B88B)) 
    \x_reg[22]_i_1 
       (.I0(a[22]),
        .I1(load),
        .I2(\x_reg[24]_i_2_n_0 ),
        .I3(\x_reg[22]_i_2_n_0 ),
        .I4(\x_reg[23]_i_2_n_0 ),
        .I5(\x_reg[29]_i_4_n_0 ),
        .O(p_1_in[22]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[22]_i_2 
       (.I0(\x_reg[32]_i_7_n_0 ),
        .I1(s[63]),
        .I2(\x_reg[32]_i_5_n_0 ),
        .I3(\x_reg[63]_i_10_n_0 ),
        .I4(\x_reg[22]_i_3_n_0 ),
        .I5(\x_reg[60]_i_4_n_0 ),
        .O(\x_reg[22]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[22]_i_3 
       (.I0(s[38]),
        .I1(s[12]),
        .I2(s[14]),
        .I3(s[15]),
        .I4(s[13]),
        .I5(s[11]),
        .O(\x_reg[22]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hB8B88B8BB88BB88B)) 
    \x_reg[23]_i_1 
       (.I0(a[23]),
        .I1(load),
        .I2(\x_reg[25]_i_2_n_0 ),
        .I3(\x_reg[23]_i_2_n_0 ),
        .I4(\x_reg[29]_i_4_n_0 ),
        .I5(\x_reg[24]_i_2_n_0 ),
        .O(p_1_in[23]));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[23]_i_2 
       (.I0(s[10]),
        .I1(s[12]),
        .I2(s[14]),
        .I3(s[15]),
        .I4(s[13]),
        .I5(s[11]),
        .O(\x_reg[23]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB8B88BB88BB8B8B8)) 
    \x_reg[24]_i_1 
       (.I0(a[24]),
        .I1(load),
        .I2(\x_reg[26]_i_2_n_0 ),
        .I3(\x_reg[24]_i_2_n_0 ),
        .I4(\x_reg[25]_i_2_n_0 ),
        .I5(\x_reg[29]_i_4_n_0 ),
        .O(p_1_in[24]));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[24]_i_2 
       (.I0(\x_reg[26]_i_3_n_0 ),
        .I1(\x_reg[32]_i_7_n_0 ),
        .I2(s[63]),
        .I3(\x_reg[32]_i_5_n_0 ),
        .I4(\x_reg[63]_i_10_n_0 ),
        .I5(\x_reg[24]_i_3_n_0 ),
        .O(\x_reg[24]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h69969669)) 
    \x_reg[24]_i_3 
       (.I0(s[35]),
        .I1(s[10]),
        .I2(\x_reg[21]_i_2_n_0 ),
        .I3(s[11]),
        .I4(s[9]),
        .O(\x_reg[24]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8B8BB8B8B88BB88B)) 
    \x_reg[25]_i_1 
       (.I0(a[25]),
        .I1(load),
        .I2(\x_reg[27]_i_2_n_0 ),
        .I3(\x_reg[25]_i_2_n_0 ),
        .I4(\x_reg[29]_i_4_n_0 ),
        .I5(\x_reg[26]_i_2_n_0 ),
        .O(p_1_in[25]));
  LUT5 #(
    .INIT(32'h69969669)) 
    \x_reg[25]_i_2 
       (.I0(s[8]),
        .I1(s[10]),
        .I2(\x_reg[21]_i_2_n_0 ),
        .I3(s[11]),
        .I4(s[9]),
        .O(\x_reg[25]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB88B8B8B8B8BB88B)) 
    \x_reg[26]_i_1 
       (.I0(a[26]),
        .I1(load),
        .I2(\x_reg[28]_i_4_n_0 ),
        .I3(\x_reg[26]_i_2_n_0 ),
        .I4(\x_reg[27]_i_2_n_0 ),
        .I5(\x_reg[29]_i_4_n_0 ),
        .O(p_1_in[26]));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[26]_i_2 
       (.I0(\x_reg[26]_i_3_n_0 ),
        .I1(\x_reg[32]_i_7_n_0 ),
        .I2(s[63]),
        .I3(\x_reg[32]_i_5_n_0 ),
        .I4(\x_reg[63]_i_10_n_0 ),
        .I5(\x_reg[26]_i_4_n_0 ),
        .O(\x_reg[26]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[26]_i_3 
       (.I0(s[33]),
        .I1(s[34]),
        .I2(s[32]),
        .I3(s[31]),
        .I4(s[38]),
        .I5(s[37]),
        .O(\x_reg[26]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h69969669)) 
    \x_reg[26]_i_4 
       (.I0(s[36]),
        .I1(s[8]),
        .I2(\x_reg[23]_i_2_n_0 ),
        .I3(s[9]),
        .I4(s[7]),
        .O(\x_reg[26]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h8B8BB88B8BB8B8B8)) 
    \x_reg[27]_i_1 
       (.I0(a[27]),
        .I1(load),
        .I2(\x_reg[29]_i_3_n_0 ),
        .I3(\x_reg[28]_i_4_n_0 ),
        .I4(\x_reg[27]_i_2_n_0 ),
        .I5(\x_reg[29]_i_4_n_0 ),
        .O(p_1_in[27]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[27]_i_2 
       (.I0(s[6]),
        .I1(s[8]),
        .I2(\x_reg[23]_i_2_n_0 ),
        .I3(s[9]),
        .I4(s[7]),
        .O(\x_reg[27]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB8B88BB88B8BB88B)) 
    \x_reg[28]_i_1 
       (.I0(a[28]),
        .I1(load),
        .I2(\x_reg[28]_i_2_n_0 ),
        .I3(\x_reg[28]_i_3_n_0 ),
        .I4(\x_reg[28]_i_4_n_0 ),
        .I5(\x_reg[28]_i_5_n_0 ),
        .O(p_1_in[28]));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[28]_i_2 
       (.I0(\x_reg[63]_i_9_n_0 ),
        .I1(\x_reg[32]_i_9_n_0 ),
        .I2(s[63]),
        .I3(\x_reg[32]_i_5_n_0 ),
        .I4(\x_reg[63]_i_10_n_0 ),
        .I5(s[34]),
        .O(\x_reg[28]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[28]_i_3 
       (.I0(\x_reg[30]_i_5_n_0 ),
        .I1(s[4]),
        .I2(\x_reg[31]_i_3_n_0 ),
        .I3(\x_reg[32]_i_8_n_0 ),
        .I4(\x_reg[63]_i_10_n_0 ),
        .O(\x_reg[28]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[28]_i_4 
       (.I0(\x_reg[63]_i_10_n_0 ),
        .I1(\x_reg[32]_i_5_n_0 ),
        .I2(s[63]),
        .I3(\x_reg[32]_i_6_n_0 ),
        .I4(\x_reg[32]_i_7_n_0 ),
        .I5(\x_reg[28]_i_6_n_0 ),
        .O(\x_reg[28]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[28]_i_5 
       (.I0(s[32]),
        .I1(s[31]),
        .O(\x_reg[28]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[28]_i_6 
       (.I0(s[6]),
        .I1(\x_reg[29]_i_6_n_0 ),
        .I2(s[5]),
        .I3(s[32]),
        .I4(s[31]),
        .I5(s[33]),
        .O(\x_reg[28]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hB88BB88BB8B88B8B)) 
    \x_reg[29]_i_1 
       (.I0(a[29]),
        .I1(load),
        .I2(\x_reg[29]_i_2_n_0 ),
        .I3(\x_reg[29]_i_3_n_0 ),
        .I4(\x_reg[29]_i_4_n_0 ),
        .I5(\x_reg[29]_i_5_n_0 ),
        .O(p_1_in[29]));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[29]_i_2 
       (.I0(s[2]),
        .I1(s[4]),
        .I2(s[6]),
        .I3(\x_reg[29]_i_6_n_0 ),
        .I4(s[5]),
        .I5(s[3]),
        .O(\x_reg[29]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[29]_i_3 
       (.I0(s[4]),
        .I1(s[6]),
        .I2(\x_reg[29]_i_6_n_0 ),
        .I3(s[5]),
        .O(\x_reg[29]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h69969669)) 
    \x_reg[29]_i_4 
       (.I0(\x_reg[63]_i_10_n_0 ),
        .I1(\x_reg[29]_i_7_n_0 ),
        .I2(\x_reg[54]_i_4_n_0 ),
        .I3(s[63]),
        .I4(\x_reg[31]_i_3_n_0 ),
        .O(\x_reg[29]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[29]_i_5 
       (.I0(\x_reg[63]_i_10_n_0 ),
        .I1(\x_reg[32]_i_5_n_0 ),
        .I2(s[63]),
        .I3(\x_reg[32]_i_6_n_0 ),
        .I4(\x_reg[32]_i_7_n_0 ),
        .I5(\x_reg[30]_i_4_n_0 ),
        .O(\x_reg[29]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[29]_i_6 
       (.I0(s[7]),
        .I1(s[9]),
        .I2(s[11]),
        .I3(\x_reg[21]_i_2_n_0 ),
        .I4(s[10]),
        .I5(s[8]),
        .O(\x_reg[29]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[29]_i_7 
       (.I0(s[62]),
        .I1(s[60]),
        .I2(\x_reg[35]_i_3_n_0 ),
        .I3(s[59]),
        .I4(s[61]),
        .O(\x_reg[29]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h8B8BB88BB88B8B8B)) 
    \x_reg[2]_i_1 
       (.I0(a[2]),
        .I1(load),
        .I2(\x_reg[3]_i_2_n_0 ),
        .I3(\x_reg[2]_i_2_n_0 ),
        .I4(s[30]),
        .I5(\x_reg[32]_i_3_n_0 ),
        .O(p_1_in[2]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[2]_i_2 
       (.I0(s[43]),
        .I1(s[44]),
        .I2(s[45]),
        .I3(s[46]),
        .I4(\x_reg[32]_i_8_n_0 ),
        .O(\x_reg[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB88BB88B8B8BB8B8)) 
    \x_reg[30]_i_1 
       (.I0(a[30]),
        .I1(load),
        .I2(\x_reg[30]_i_2_n_0 ),
        .I3(\x_reg[30]_i_3_n_0 ),
        .I4(\x_reg[30]_i_4_n_0 ),
        .I5(\x_reg[31]_i_2_n_0 ),
        .O(p_1_in[30]));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[30]_i_2 
       (.I0(s[2]),
        .I1(\x_reg[63]_i_9_n_0 ),
        .I2(s[1]),
        .I3(s[33]),
        .I4(s[34]),
        .I5(s[31]),
        .O(\x_reg[30]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h69969669)) 
    \x_reg[30]_i_3 
       (.I0(\x_reg[32]_i_7_n_0 ),
        .I1(\x_reg[32]_i_6_n_0 ),
        .I2(s[63]),
        .I3(\x_reg[32]_i_5_n_0 ),
        .I4(\x_reg[63]_i_10_n_0 ),
        .O(\x_reg[30]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[30]_i_4 
       (.I0(s[4]),
        .I1(\x_reg[30]_i_5_n_0 ),
        .I2(s[3]),
        .I3(s[32]),
        .I4(s[31]),
        .I5(s[34]),
        .O(\x_reg[30]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[30]_i_5 
       (.I0(s[5]),
        .I1(s[7]),
        .I2(s[9]),
        .I3(\x_reg[23]_i_2_n_0 ),
        .I4(s[8]),
        .I5(s[6]),
        .O(\x_reg[30]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8BB8B88BB88BB88B)) 
    \x_reg[31]_i_1 
       (.I0(a[31]),
        .I1(load),
        .I2(\x_reg[32]_i_3_n_0 ),
        .I3(\x_reg[63]_i_5_n_0 ),
        .I4(\x_reg[31]_i_2_n_0 ),
        .I5(\x_reg[32]_i_4_n_0 ),
        .O(p_1_in[31]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[31]_i_2 
       (.I0(\x_reg[63]_i_9_n_0 ),
        .I1(s[2]),
        .I2(\x_reg[31]_i_3_n_0 ),
        .I3(\x_reg[32]_i_8_n_0 ),
        .I4(\x_reg[63]_i_10_n_0 ),
        .O(\x_reg[31]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[31]_i_3 
       (.I0(s[47]),
        .I1(s[43]),
        .I2(s[44]),
        .I3(s[45]),
        .I4(s[46]),
        .O(\x_reg[31]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hB8B8B88B8B8BB88B)) 
    \x_reg[32]_i_1 
       (.I0(a[32]),
        .I1(load),
        .I2(\x_reg[32]_i_2_n_0 ),
        .I3(\x_reg[32]_i_3_n_0 ),
        .I4(\x_reg[32]_i_4_n_0 ),
        .I5(\x_reg[63]_i_5_n_0 ),
        .O(p_1_in[32]));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[32]_i_10 
       (.I0(s[31]),
        .I1(s[34]),
        .I2(s[33]),
        .O(\x_reg[32]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[32]_i_11 
       (.I0(s[1]),
        .I1(s[3]),
        .I2(\x_reg[30]_i_5_n_0 ),
        .I3(s[4]),
        .I4(s[2]),
        .O(\x_reg[32]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[32]_i_12 
       (.I0(s[63]),
        .I1(\x_reg[32]_i_7_n_0 ),
        .I2(\x_reg[32]_i_6_n_0 ),
        .I3(\x_reg[28]_i_5_n_0 ),
        .I4(s[34]),
        .I5(s[33]),
        .O(\x_reg[32]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[32]_i_2 
       (.I0(\x_reg[32]_i_5_n_0 ),
        .I1(\x_reg[32]_i_6_n_0 ),
        .I2(s[33]),
        .I3(s[34]),
        .I4(s[32]),
        .I5(\x_reg[32]_i_7_n_0 ),
        .O(\x_reg[32]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[32]_i_3 
       (.I0(s[46]),
        .I1(s[45]),
        .I2(s[44]),
        .I3(s[43]),
        .I4(s[47]),
        .I5(\x_reg[32]_i_8_n_0 ),
        .O(\x_reg[32]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[32]_i_4 
       (.I0(\x_reg[63]_i_10_n_0 ),
        .I1(\x_reg[32]_i_5_n_0 ),
        .I2(s[63]),
        .I3(\x_reg[32]_i_9_n_0 ),
        .I4(\x_reg[32]_i_10_n_0 ),
        .I5(\x_reg[32]_i_11_n_0 ),
        .O(\x_reg[32]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[32]_i_5 
       (.I0(\x_reg[31]_i_3_n_0 ),
        .I1(s[61]),
        .I2(s[59]),
        .I3(\x_reg[35]_i_3_n_0 ),
        .I4(s[60]),
        .I5(s[62]),
        .O(\x_reg[32]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[32]_i_6 
       (.I0(s[36]),
        .I1(s[35]),
        .I2(s[38]),
        .I3(s[37]),
        .O(\x_reg[32]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[32]_i_7 
       (.I0(s[40]),
        .I1(s[39]),
        .I2(s[42]),
        .I3(s[41]),
        .O(\x_reg[32]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[32]_i_8 
       (.I0(s[61]),
        .I1(s[59]),
        .I2(\x_reg[35]_i_3_n_0 ),
        .I3(s[60]),
        .I4(s[62]),
        .I5(\x_reg[32]_i_12_n_0 ),
        .O(\x_reg[32]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h69969669)) 
    \x_reg[32]_i_9 
       (.I0(s[37]),
        .I1(s[38]),
        .I2(s[35]),
        .I3(s[36]),
        .I4(\x_reg[32]_i_7_n_0 ),
        .O(\x_reg[32]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h8BB8B88BB8B8B8B8)) 
    \x_reg[33]_i_1 
       (.I0(a[33]),
        .I1(load),
        .I2(\x_reg[34]_i_2_n_0 ),
        .I3(s[31]),
        .I4(\x_reg[63]_i_5_n_0 ),
        .I5(\x_reg[63]_i_4_n_0 ),
        .O(p_1_in[33]));
  LUT6 #(
    .INIT(64'hB8B8B88BB88BB8B8)) 
    \x_reg[34]_i_1 
       (.I0(a[34]),
        .I1(load),
        .I2(\x_reg[36]_i_2_n_0 ),
        .I3(\x_reg[34]_i_2_n_0 ),
        .I4(s[31]),
        .I5(\x_reg[63]_i_5_n_0 ),
        .O(p_1_in[34]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[34]_i_2 
       (.I0(\x_reg[49]_i_3_n_0 ),
        .I1(\x_reg[63]_i_8_n_0 ),
        .I2(\x_reg[63]_i_10_n_0 ),
        .I3(s[60]),
        .I4(\x_reg[37]_i_2_n_0 ),
        .I5(s[61]),
        .O(\x_reg[34]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB88B8B8BB8B88BB8)) 
    \x_reg[35]_i_1 
       (.I0(a[35]),
        .I1(load),
        .I2(\x_reg[37]_i_2_n_0 ),
        .I3(\x_reg[36]_i_2_n_0 ),
        .I4(\x_reg[49]_i_2_n_0 ),
        .I5(\x_reg[35]_i_2_n_0 ),
        .O(p_1_in[35]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[35]_i_2 
       (.I0(s[61]),
        .I1(s[59]),
        .I2(\x_reg[35]_i_3_n_0 ),
        .I3(s[60]),
        .O(\x_reg[35]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[35]_i_3 
       (.I0(s[58]),
        .I1(s[56]),
        .I2(s[54]),
        .I3(\x_reg[43]_i_2_n_0 ),
        .I4(s[55]),
        .I5(s[57]),
        .O(\x_reg[35]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hB88B8BB8B8B8B8B8)) 
    \x_reg[36]_i_1 
       (.I0(a[36]),
        .I1(load),
        .I2(\x_reg[38]_i_2_n_0 ),
        .I3(\x_reg[49]_i_2_n_0 ),
        .I4(\x_reg[37]_i_2_n_0 ),
        .I5(\x_reg[36]_i_2_n_0 ),
        .O(p_1_in[36]));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[36]_i_2 
       (.I0(\x_reg[42]_i_3_n_0 ),
        .I1(\x_reg[49]_i_3_n_0 ),
        .I2(\x_reg[63]_i_8_n_0 ),
        .I3(\x_reg[50]_i_4_n_0 ),
        .I4(\x_reg[38]_i_3_n_0 ),
        .I5(\x_reg[36]_i_3_n_0 ),
        .O(\x_reg[36]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[36]_i_3 
       (.I0(s[29]),
        .I1(s[59]),
        .I2(\x_reg[35]_i_3_n_0 ),
        .I3(s[60]),
        .O(\x_reg[36]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hB88B8B8BB8B88BB8)) 
    \x_reg[37]_i_1 
       (.I0(a[37]),
        .I1(load),
        .I2(\x_reg[39]_i_2_n_0 ),
        .I3(\x_reg[38]_i_2_n_0 ),
        .I4(\x_reg[49]_i_2_n_0 ),
        .I5(\x_reg[37]_i_2_n_0 ),
        .O(p_1_in[37]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[37]_i_2 
       (.I0(s[59]),
        .I1(s[57]),
        .I2(s[55]),
        .I3(\x_reg[42]_i_4_n_0 ),
        .I4(s[56]),
        .I5(s[58]),
        .O(\x_reg[37]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB88B8BB8B8B8B8B8)) 
    \x_reg[38]_i_1 
       (.I0(a[38]),
        .I1(load),
        .I2(\x_reg[40]_i_2_n_0 ),
        .I3(\x_reg[49]_i_2_n_0 ),
        .I4(\x_reg[39]_i_2_n_0 ),
        .I5(\x_reg[38]_i_2_n_0 ),
        .O(p_1_in[38]));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[38]_i_2 
       (.I0(\x_reg[42]_i_3_n_0 ),
        .I1(\x_reg[49]_i_3_n_0 ),
        .I2(\x_reg[63]_i_8_n_0 ),
        .I3(\x_reg[50]_i_4_n_0 ),
        .I4(\x_reg[38]_i_3_n_0 ),
        .I5(\x_reg[38]_i_4_n_0 ),
        .O(\x_reg[38]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \x_reg[38]_i_3 
       (.I0(s[27]),
        .I1(s[28]),
        .O(\x_reg[38]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[38]_i_4 
       (.I0(s[30]),
        .I1(s[57]),
        .I2(s[55]),
        .I3(\x_reg[42]_i_4_n_0 ),
        .I4(s[56]),
        .I5(s[58]),
        .O(\x_reg[38]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hB88B8B8BB8B88BB8)) 
    \x_reg[39]_i_1 
       (.I0(a[39]),
        .I1(load),
        .I2(\x_reg[41]_i_2_n_0 ),
        .I3(\x_reg[40]_i_2_n_0 ),
        .I4(\x_reg[49]_i_2_n_0 ),
        .I5(\x_reg[39]_i_2_n_0 ),
        .O(p_1_in[39]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[39]_i_2 
       (.I0(s[57]),
        .I1(s[55]),
        .I2(\x_reg[43]_i_2_n_0 ),
        .I3(s[54]),
        .I4(s[56]),
        .O(\x_reg[39]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8BB88BB8B8B88B8B)) 
    \x_reg[3]_i_1 
       (.I0(a[3]),
        .I1(load),
        .I2(\x_reg[5]_i_2_n_0 ),
        .I3(s[30]),
        .I4(\x_reg[32]_i_3_n_0 ),
        .I5(\x_reg[3]_i_2_n_0 ),
        .O(p_1_in[3]));
  LUT5 #(
    .INIT(32'h69969669)) 
    \x_reg[3]_i_2 
       (.I0(\x_reg[32]_i_8_n_0 ),
        .I1(s[47]),
        .I2(\x_reg[51]_i_4_n_0 ),
        .I3(s[29]),
        .I4(s[30]),
        .O(\x_reg[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB88B8BB8B8B8B8B8)) 
    \x_reg[40]_i_1 
       (.I0(a[40]),
        .I1(load),
        .I2(\x_reg[42]_i_2_n_0 ),
        .I3(\x_reg[49]_i_2_n_0 ),
        .I4(\x_reg[41]_i_2_n_0 ),
        .I5(\x_reg[40]_i_2_n_0 ),
        .O(p_1_in[40]));
  LUT5 #(
    .INIT(32'h69969669)) 
    \x_reg[40]_i_2 
       (.I0(\x_reg[50]_i_4_n_0 ),
        .I1(\x_reg[63]_i_8_n_0 ),
        .I2(\x_reg[49]_i_3_n_0 ),
        .I3(\x_reg[42]_i_3_n_0 ),
        .I4(\x_reg[40]_i_3_n_0 ),
        .O(\x_reg[40]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[40]_i_3 
       (.I0(s[55]),
        .I1(\x_reg[42]_i_4_n_0 ),
        .I2(s[56]),
        .I3(s[29]),
        .I4(s[30]),
        .I5(s[27]),
        .O(\x_reg[40]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hB88B8B8BB8B88BB8)) 
    \x_reg[41]_i_1 
       (.I0(a[41]),
        .I1(load),
        .I2(\x_reg[43]_i_2_n_0 ),
        .I3(\x_reg[42]_i_2_n_0 ),
        .I4(\x_reg[49]_i_2_n_0 ),
        .I5(\x_reg[41]_i_2_n_0 ),
        .O(p_1_in[41]));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[41]_i_2 
       (.I0(s[55]),
        .I1(\x_reg[43]_i_2_n_0 ),
        .I2(s[54]),
        .O(\x_reg[41]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB88B8BB8B8B8B8B8)) 
    \x_reg[42]_i_1 
       (.I0(a[42]),
        .I1(load),
        .I2(\x_reg[44]_i_2_n_0 ),
        .I3(\x_reg[49]_i_2_n_0 ),
        .I4(\x_reg[43]_i_2_n_0 ),
        .I5(\x_reg[42]_i_2_n_0 ),
        .O(p_1_in[42]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[42]_i_2 
       (.I0(\x_reg[50]_i_4_n_0 ),
        .I1(\x_reg[63]_i_8_n_0 ),
        .I2(\x_reg[49]_i_3_n_0 ),
        .I3(\x_reg[42]_i_3_n_0 ),
        .I4(\x_reg[42]_i_4_n_0 ),
        .I5(\x_reg[5]_i_2_n_0 ),
        .O(\x_reg[42]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h9669)) 
    \x_reg[42]_i_3 
       (.I0(s[24]),
        .I1(s[23]),
        .I2(s[25]),
        .I3(s[26]),
        .O(\x_reg[42]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[42]_i_4 
       (.I0(s[54]),
        .I1(s[52]),
        .I2(s[50]),
        .I3(\x_reg[46]_i_2_n_0 ),
        .I4(s[51]),
        .I5(s[53]),
        .O(\x_reg[42]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hB88B8B8BB8B88BB8)) 
    \x_reg[43]_i_1 
       (.I0(a[43]),
        .I1(load),
        .I2(\x_reg[45]_i_2_n_0 ),
        .I3(\x_reg[44]_i_2_n_0 ),
        .I4(\x_reg[49]_i_2_n_0 ),
        .I5(\x_reg[43]_i_2_n_0 ),
        .O(p_1_in[43]));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[43]_i_2 
       (.I0(s[53]),
        .I1(s[51]),
        .I2(s[48]),
        .I3(s[49]),
        .I4(s[50]),
        .I5(s[52]),
        .O(\x_reg[43]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB88B8BB8B8B8B8B8)) 
    \x_reg[44]_i_1 
       (.I0(a[44]),
        .I1(load),
        .I2(\x_reg[46]_i_3_n_0 ),
        .I3(\x_reg[49]_i_2_n_0 ),
        .I4(\x_reg[45]_i_2_n_0 ),
        .I5(\x_reg[44]_i_2_n_0 ),
        .O(p_1_in[44]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[44]_i_2 
       (.I0(\x_reg[46]_i_4_n_0 ),
        .I1(\x_reg[50]_i_4_n_0 ),
        .I2(\x_reg[63]_i_8_n_0 ),
        .I3(\x_reg[49]_i_3_n_0 ),
        .I4(\x_reg[44]_i_3_n_0 ),
        .I5(s[25]),
        .O(\x_reg[44]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h69969669)) 
    \x_reg[44]_i_3 
       (.I0(s[52]),
        .I1(s[50]),
        .I2(s[49]),
        .I3(s[48]),
        .I4(s[51]),
        .O(\x_reg[44]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8BB8B8B88B8BB88B)) 
    \x_reg[45]_i_1 
       (.I0(a[45]),
        .I1(load),
        .I2(\x_reg[46]_i_2_n_0 ),
        .I3(\x_reg[46]_i_3_n_0 ),
        .I4(\x_reg[49]_i_2_n_0 ),
        .I5(\x_reg[45]_i_2_n_0 ),
        .O(p_1_in[45]));
  LUT4 #(
    .INIT(16'h9669)) 
    \x_reg[45]_i_2 
       (.I0(s[51]),
        .I1(s[48]),
        .I2(s[49]),
        .I3(s[50]),
        .O(\x_reg[45]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8BB8B88BB8B8B8B8)) 
    \x_reg[46]_i_1 
       (.I0(a[46]),
        .I1(load),
        .I2(\x_reg[48]_i_2_n_0 ),
        .I3(\x_reg[49]_i_2_n_0 ),
        .I4(\x_reg[46]_i_2_n_0 ),
        .I5(\x_reg[46]_i_3_n_0 ),
        .O(p_1_in[46]));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[46]_i_2 
       (.I0(s[48]),
        .I1(s[49]),
        .O(\x_reg[46]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[46]_i_3 
       (.I0(\x_reg[46]_i_4_n_0 ),
        .I1(\x_reg[50]_i_4_n_0 ),
        .I2(\x_reg[63]_i_8_n_0 ),
        .I3(\x_reg[49]_i_3_n_0 ),
        .I4(\x_reg[46]_i_5_n_0 ),
        .I5(s[26]),
        .O(\x_reg[46]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[46]_i_4 
       (.I0(s[24]),
        .I1(s[23]),
        .I2(s[28]),
        .I3(s[30]),
        .I4(s[29]),
        .I5(s[27]),
        .O(\x_reg[46]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[46]_i_5 
       (.I0(s[50]),
        .I1(s[49]),
        .I2(s[48]),
        .O(\x_reg[46]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB888B8BBB8BBB888)) 
    \x_reg[47]_i_1 
       (.I0(a[47]),
        .I1(load),
        .I2(\x_reg[49]_i_2_n_0 ),
        .I3(\x_reg[48]_i_2_n_0 ),
        .I4(s[48]),
        .I5(s[49]),
        .O(p_1_in[47]));
  LUT5 #(
    .INIT(32'h8B8BB88B)) 
    \x_reg[48]_i_1 
       (.I0(a[48]),
        .I1(load),
        .I2(\x_reg[50]_i_3_n_0 ),
        .I3(\x_reg[48]_i_2_n_0 ),
        .I4(\x_reg[49]_i_2_n_0 ),
        .O(p_1_in[48]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[48]_i_2 
       (.I0(\x_reg[49]_i_3_n_0 ),
        .I1(\x_reg[63]_i_8_n_0 ),
        .I2(\x_reg[50]_i_4_n_0 ),
        .I3(s[23]),
        .I4(s[48]),
        .I5(\x_reg[50]_i_6_n_0 ),
        .O(\x_reg[48]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB88B8B8B)) 
    \x_reg[49]_i_1 
       (.I0(a[49]),
        .I1(load),
        .I2(\x_reg[50]_i_2_n_0 ),
        .I3(\x_reg[49]_i_2_n_0 ),
        .I4(\x_reg[50]_i_3_n_0 ),
        .O(p_1_in[49]));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[49]_i_2 
       (.I0(\x_reg[63]_i_10_n_0 ),
        .I1(s[0]),
        .I2(s[2]),
        .I3(\x_reg[63]_i_9_n_0 ),
        .I4(s[1]),
        .I5(\x_reg[49]_i_3_n_0 ),
        .O(\x_reg[49]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[49]_i_3 
       (.I0(\x_reg[54]_i_4_n_0 ),
        .I1(s[46]),
        .I2(s[45]),
        .I3(s[44]),
        .I4(s[43]),
        .I5(s[47]),
        .O(\x_reg[49]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hB8B88BB88B8B8BB8)) 
    \x_reg[4]_i_1 
       (.I0(a[4]),
        .I1(load),
        .I2(\x_reg[6]_i_3_n_0 ),
        .I3(\x_reg[4]_i_2_n_0 ),
        .I4(\x_reg[4]_i_3_n_0 ),
        .I5(\x_reg[6]_i_2_n_0 ),
        .O(p_1_in[4]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[4]_i_2 
       (.I0(s[30]),
        .I1(s[29]),
        .I2(s[43]),
        .I3(s[44]),
        .I4(s[45]),
        .O(\x_reg[4]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[4]_i_3 
       (.I0(s[29]),
        .I1(s[30]),
        .I2(s[28]),
        .I3(\x_reg[32]_i_8_n_0 ),
        .I4(\x_reg[31]_i_3_n_0 ),
        .O(\x_reg[4]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h8B8BB88B)) 
    \x_reg[50]_i_1 
       (.I0(a[50]),
        .I1(load),
        .I2(\x_reg[51]_i_2_n_0 ),
        .I3(\x_reg[50]_i_2_n_0 ),
        .I4(\x_reg[50]_i_3_n_0 ),
        .O(p_1_in[50]));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[50]_i_2 
       (.I0(\x_reg[54]_i_4_n_0 ),
        .I1(\x_reg[63]_i_8_n_0 ),
        .I2(\x_reg[63]_i_10_n_0 ),
        .I3(s[43]),
        .I4(s[44]),
        .I5(s[45]),
        .O(\x_reg[50]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[50]_i_3 
       (.I0(\x_reg[50]_i_4_n_0 ),
        .I1(\x_reg[63]_i_8_n_0 ),
        .I2(\x_reg[54]_i_4_n_0 ),
        .I3(\x_reg[50]_i_5_n_0 ),
        .I4(s[24]),
        .I5(\x_reg[50]_i_6_n_0 ),
        .O(\x_reg[50]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[50]_i_4 
       (.I0(\x_reg[63]_i_6_n_0 ),
        .I1(s[17]),
        .I2(s[18]),
        .I3(s[16]),
        .O(\x_reg[50]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h9669)) 
    \x_reg[50]_i_5 
       (.I0(s[46]),
        .I1(s[45]),
        .I2(s[44]),
        .I3(s[43]),
        .O(\x_reg[50]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[50]_i_6 
       (.I0(s[25]),
        .I1(s[26]),
        .I2(s[28]),
        .I3(s[30]),
        .I4(s[29]),
        .I5(s[27]),
        .O(\x_reg[50]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8BB88B8BB8B8B88B)) 
    \x_reg[51]_i_1 
       (.I0(a[51]),
        .I1(load),
        .I2(s[43]),
        .I3(\x_reg[51]_i_2_n_0 ),
        .I4(\x_reg[51]_i_3_n_0 ),
        .I5(\x_reg[51]_i_4_n_0 ),
        .O(p_1_in[51]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[51]_i_2 
       (.I0(\x_reg[51]_i_5_n_0 ),
        .I1(\x_reg[63]_i_8_n_0 ),
        .I2(\x_reg[63]_i_7_n_0 ),
        .I3(\x_reg[54]_i_5_n_0 ),
        .I4(\x_reg[51]_i_6_n_0 ),
        .I5(s[21]),
        .O(\x_reg[51]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[51]_i_3 
       (.I0(\x_reg[63]_i_10_n_0 ),
        .I1(s[0]),
        .I2(s[2]),
        .I3(\x_reg[63]_i_9_n_0 ),
        .I4(s[1]),
        .I5(\x_reg[54]_i_4_n_0 ),
        .O(\x_reg[51]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[51]_i_4 
       (.I0(s[45]),
        .I1(s[44]),
        .I2(s[43]),
        .O(\x_reg[51]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h69)) 
    \x_reg[51]_i_5 
       (.I0(s[19]),
        .I1(s[20]),
        .I2(\x_reg[54]_i_4_n_0 ),
        .O(\x_reg[51]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[51]_i_6 
       (.I0(s[43]),
        .I1(s[44]),
        .O(\x_reg[51]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8BB88B8BB8B8B88B)) 
    \x_reg[52]_i_1 
       (.I0(a[52]),
        .I1(load),
        .I2(s[22]),
        .I3(\x_reg[53]_i_2_n_0 ),
        .I4(\x_reg[52]_i_2_n_0 ),
        .I5(\x_reg[52]_i_3_n_0 ),
        .O(p_1_in[52]));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[52]_i_2 
       (.I0(\x_reg[54]_i_5_n_0 ),
        .I1(\x_reg[63]_i_7_n_0 ),
        .I2(\x_reg[63]_i_8_n_0 ),
        .I3(\x_reg[54]_i_4_n_0 ),
        .I4(s[20]),
        .I5(s[19]),
        .O(\x_reg[52]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[52]_i_3 
       (.I0(s[21]),
        .I1(s[44]),
        .I2(s[43]),
        .O(\x_reg[52]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h8B8BB88B)) 
    \x_reg[53]_i_1 
       (.I0(a[53]),
        .I1(load),
        .I2(\x_reg[55]_i_2_n_0 ),
        .I3(\x_reg[54]_i_2_n_0 ),
        .I4(\x_reg[53]_i_2_n_0 ),
        .O(p_1_in[53]));
  LUT4 #(
    .INIT(16'h9669)) 
    \x_reg[53]_i_2 
       (.I0(s[43]),
        .I1(\x_reg[54]_i_4_n_0 ),
        .I2(\x_reg[63]_i_8_n_0 ),
        .I3(\x_reg[63]_i_10_n_0 ),
        .O(\x_reg[53]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB88BB8B8)) 
    \x_reg[54]_i_1 
       (.I0(a[54]),
        .I1(load),
        .I2(\x_reg[56]_i_2_n_0 ),
        .I3(\x_reg[54]_i_2_n_0 ),
        .I4(\x_reg[55]_i_2_n_0 ),
        .O(p_1_in[54]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[54]_i_2 
       (.I0(s[22]),
        .I1(\x_reg[54]_i_3_n_0 ),
        .I2(\x_reg[54]_i_4_n_0 ),
        .I3(\x_reg[63]_i_8_n_0 ),
        .I4(\x_reg[63]_i_7_n_0 ),
        .I5(\x_reg[54]_i_5_n_0 ),
        .O(\x_reg[54]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \x_reg[54]_i_3 
       (.I0(s[20]),
        .I1(s[19]),
        .O(\x_reg[54]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[54]_i_4 
       (.I0(\x_reg[62]_i_4_n_0 ),
        .I1(s[37]),
        .I2(s[38]),
        .I3(s[35]),
        .I4(s[36]),
        .I5(\x_reg[32]_i_7_n_0 ),
        .O(\x_reg[54]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h69)) 
    \x_reg[54]_i_5 
       (.I0(s[16]),
        .I1(s[18]),
        .I2(s[17]),
        .O(\x_reg[54]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB8B8B88B8B8B8BB8)) 
    \x_reg[55]_i_1 
       (.I0(a[55]),
        .I1(load),
        .I2(\x_reg[57]_i_2_n_0 ),
        .I3(\x_reg[56]_i_2_n_0 ),
        .I4(\x_reg[55]_i_2_n_0 ),
        .I5(s[39]),
        .O(p_1_in[55]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[55]_i_2 
       (.I0(\x_reg[63]_i_10_n_0 ),
        .I1(\x_reg[63]_i_8_n_0 ),
        .I2(s[41]),
        .I3(s[63]),
        .I4(\x_reg[55]_i_3_n_0 ),
        .O(\x_reg[55]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h69)) 
    \x_reg[55]_i_3 
       (.I0(\x_reg[58]_i_4_n_0 ),
        .I1(s[40]),
        .I2(s[39]),
        .O(\x_reg[55]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8B8BB88BB88B8B8B)) 
    \x_reg[56]_i_1 
       (.I0(a[56]),
        .I1(load),
        .I2(\x_reg[58]_i_2_n_0 ),
        .I3(\x_reg[56]_i_2_n_0 ),
        .I4(s[39]),
        .I5(\x_reg[57]_i_2_n_0 ),
        .O(p_1_in[56]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[56]_i_2 
       (.I0(s[16]),
        .I1(\x_reg[58]_i_3_n_0 ),
        .I2(\x_reg[63]_i_7_n_0 ),
        .I3(\x_reg[63]_i_8_n_0 ),
        .I4(\x_reg[56]_i_3_n_0 ),
        .I5(s[19]),
        .O(\x_reg[56]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h69969669)) 
    \x_reg[56]_i_3 
       (.I0(s[21]),
        .I1(s[22]),
        .I2(s[39]),
        .I3(s[40]),
        .I4(\x_reg[58]_i_4_n_0 ),
        .O(\x_reg[56]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hB88B8BB88B8B8B8B)) 
    \x_reg[57]_i_1 
       (.I0(a[57]),
        .I1(load),
        .I2(\x_reg[59]_i_2_n_0 ),
        .I3(s[39]),
        .I4(\x_reg[57]_i_2_n_0 ),
        .I5(\x_reg[58]_i_2_n_0 ),
        .O(p_1_in[57]));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[57]_i_2 
       (.I0(\x_reg[63]_i_10_n_0 ),
        .I1(s[0]),
        .I2(s[2]),
        .I3(\x_reg[63]_i_9_n_0 ),
        .I4(s[1]),
        .I5(\x_reg[58]_i_4_n_0 ),
        .O(\x_reg[57]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB88BB8B8)) 
    \x_reg[58]_i_1 
       (.I0(a[58]),
        .I1(load),
        .I2(\x_reg[60]_i_3_n_0 ),
        .I3(\x_reg[58]_i_2_n_0 ),
        .I4(\x_reg[59]_i_2_n_0 ),
        .O(p_1_in[58]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[58]_i_2 
       (.I0(s[16]),
        .I1(\x_reg[58]_i_3_n_0 ),
        .I2(\x_reg[63]_i_7_n_0 ),
        .I3(\x_reg[63]_i_8_n_0 ),
        .I4(\x_reg[58]_i_4_n_0 ),
        .I5(\x_reg[58]_i_5_n_0 ),
        .O(\x_reg[58]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[58]_i_3 
       (.I0(s[17]),
        .I1(s[18]),
        .O(\x_reg[58]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h69969669)) 
    \x_reg[58]_i_4 
       (.I0(\x_reg[62]_i_4_n_0 ),
        .I1(s[37]),
        .I2(s[38]),
        .I3(s[35]),
        .I4(s[36]),
        .O(\x_reg[58]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[58]_i_5 
       (.I0(s[20]),
        .I1(s[21]),
        .I2(s[22]),
        .O(\x_reg[58]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hB8B8B88B)) 
    \x_reg[59]_i_1 
       (.I0(a[59]),
        .I1(load),
        .I2(\x_reg[60]_i_2_n_0 ),
        .I3(\x_reg[60]_i_3_n_0 ),
        .I4(\x_reg[59]_i_2_n_0 ),
        .O(p_1_in[59]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[59]_i_2 
       (.I0(\x_reg[63]_i_10_n_0 ),
        .I1(\x_reg[63]_i_8_n_0 ),
        .I2(\x_reg[62]_i_4_n_0 ),
        .I3(s[36]),
        .I4(s[35]),
        .I5(s[37]),
        .O(\x_reg[59]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB88B8BB88B8B8B8B)) 
    \x_reg[5]_i_1 
       (.I0(a[5]),
        .I1(load),
        .I2(\x_reg[7]_i_2_n_0 ),
        .I3(\x_reg[5]_i_2_n_0 ),
        .I4(\x_reg[32]_i_3_n_0 ),
        .I5(\x_reg[5]_i_3_n_0 ),
        .O(p_1_in[5]));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[5]_i_2 
       (.I0(s[28]),
        .I1(s[30]),
        .I2(s[29]),
        .O(\x_reg[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[5]_i_3 
       (.I0(\x_reg[32]_i_8_n_0 ),
        .I1(s[47]),
        .I2(s[46]),
        .I3(s[44]),
        .I4(s[43]),
        .I5(\x_reg[7]_i_3_n_0 ),
        .O(\x_reg[5]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hB88BB8B8)) 
    \x_reg[60]_i_1 
       (.I0(a[60]),
        .I1(load),
        .I2(\x_reg[62]_i_2_n_0 ),
        .I3(\x_reg[60]_i_2_n_0 ),
        .I4(\x_reg[60]_i_3_n_0 ),
        .O(p_1_in[60]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[60]_i_2 
       (.I0(s[33]),
        .I1(\x_reg[28]_i_5_n_0 ),
        .I2(\x_reg[63]_i_8_n_0 ),
        .I3(\x_reg[63]_i_10_n_0 ),
        .I4(s[35]),
        .I5(s[34]),
        .O(\x_reg[60]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[60]_i_3 
       (.I0(\x_reg[63]_i_8_n_0 ),
        .I1(\x_reg[63]_i_7_n_0 ),
        .I2(\x_reg[63]_i_6_n_0 ),
        .I3(s[16]),
        .I4(\x_reg[60]_i_4_n_0 ),
        .I5(s[17]),
        .O(\x_reg[60]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[60]_i_4 
       (.I0(s[33]),
        .I1(s[34]),
        .I2(s[32]),
        .I3(s[31]),
        .I4(s[36]),
        .I5(s[35]),
        .O(\x_reg[60]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h8B888BBB8BBB8B88)) 
    \x_reg[61]_i_1 
       (.I0(a[61]),
        .I1(load),
        .I2(\x_reg[62]_i_3_n_0 ),
        .I3(\x_reg[62]_i_2_n_0 ),
        .I4(s[34]),
        .I5(s[35]),
        .O(p_1_in[61]));
  LUT5 #(
    .INIT(32'h8BB8B8B8)) 
    \x_reg[62]_i_1 
       (.I0(a[62]),
        .I1(load),
        .I2(\x_reg[63]_i_4_n_0 ),
        .I3(\x_reg[62]_i_2_n_0 ),
        .I4(\x_reg[62]_i_3_n_0 ),
        .O(p_1_in[62]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[62]_i_2 
       (.I0(\x_reg[63]_i_8_n_0 ),
        .I1(\x_reg[63]_i_7_n_0 ),
        .I2(\x_reg[63]_i_6_n_0 ),
        .I3(s[16]),
        .I4(\x_reg[62]_i_4_n_0 ),
        .I5(s[18]),
        .O(\x_reg[62]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h69969669)) 
    \x_reg[62]_i_3 
       (.I0(\x_reg[63]_i_10_n_0 ),
        .I1(\x_reg[63]_i_8_n_0 ),
        .I2(s[32]),
        .I3(s[31]),
        .I4(s[33]),
        .O(\x_reg[62]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h9669)) 
    \x_reg[62]_i_4 
       (.I0(s[31]),
        .I1(s[32]),
        .I2(s[34]),
        .I3(s[33]),
        .O(\x_reg[62]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \x_reg[63]_i_1 
       (.I0(load),
        .I1(en),
        .O(\x_reg[63]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h69969669)) 
    \x_reg[63]_i_10 
       (.I0(\x_reg[63]_i_7_n_0 ),
        .I1(s[16]),
        .I2(s[18]),
        .I3(s[17]),
        .I4(\x_reg[63]_i_6_n_0 ),
        .O(\x_reg[63]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h88B8BBB8BB8B888B)) 
    \x_reg[63]_i_2 
       (.I0(a[63]),
        .I1(load),
        .I2(\x_reg[63]_i_3_n_0 ),
        .I3(\x_reg[63]_i_4_n_0 ),
        .I4(\x_reg[63]_i_5_n_0 ),
        .I5(s[31]),
        .O(p_1_in[63]));
  LUT3 #(
    .INIT(8'h69)) 
    \x_reg[63]_i_3 
       (.I0(s[33]),
        .I1(s[31]),
        .I2(s[32]),
        .O(\x_reg[63]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[63]_i_4 
       (.I0(\x_reg[63]_i_6_n_0 ),
        .I1(\x_reg[63]_i_7_n_0 ),
        .I2(\x_reg[63]_i_8_n_0 ),
        .I3(\x_reg[28]_i_5_n_0 ),
        .I4(s[17]),
        .I5(s[18]),
        .O(\x_reg[63]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[63]_i_5 
       (.I0(s[1]),
        .I1(\x_reg[63]_i_9_n_0 ),
        .I2(s[2]),
        .I3(s[0]),
        .I4(\x_reg[63]_i_10_n_0 ),
        .O(\x_reg[63]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[63]_i_6 
       (.I0(s[21]),
        .I1(s[22]),
        .I2(s[19]),
        .I3(s[20]),
        .O(\x_reg[63]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[63]_i_7 
       (.I0(s[24]),
        .I1(s[23]),
        .I2(\x_reg[50]_i_6_n_0 ),
        .O(\x_reg[63]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[63]_i_8 
       (.I0(s[0]),
        .I1(s[2]),
        .I2(s[4]),
        .I3(\x_reg[30]_i_5_n_0 ),
        .I4(s[3]),
        .I5(s[1]),
        .O(\x_reg[63]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[63]_i_9 
       (.I0(s[3]),
        .I1(s[5]),
        .I2(\x_reg[29]_i_6_n_0 ),
        .I3(s[6]),
        .I4(s[4]),
        .O(\x_reg[63]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hB88B8B8B8B8BB88B)) 
    \x_reg[6]_i_1 
       (.I0(a[6]),
        .I1(load),
        .I2(\x_reg[8]_i_2_n_0 ),
        .I3(\x_reg[7]_i_2_n_0 ),
        .I4(\x_reg[6]_i_2_n_0 ),
        .I5(\x_reg[6]_i_3_n_0 ),
        .O(p_1_in[6]));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[6]_i_2 
       (.I0(s[47]),
        .I1(s[63]),
        .I2(\x_reg[54]_i_4_n_0 ),
        .I3(\x_reg[29]_i_7_n_0 ),
        .O(\x_reg[6]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[6]_i_3 
       (.I0(\x_reg[7]_i_3_n_0 ),
        .I1(s[43]),
        .I2(s[44]),
        .I3(s[46]),
        .O(\x_reg[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8BB8B88B8BB88BB8)) 
    \x_reg[7]_i_1 
       (.I0(a[7]),
        .I1(load),
        .I2(\x_reg[32]_i_3_n_0 ),
        .I3(\x_reg[9]_i_2_n_0 ),
        .I4(\x_reg[7]_i_2_n_0 ),
        .I5(\x_reg[8]_i_2_n_0 ),
        .O(p_1_in[7]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[7]_i_2 
       (.I0(\x_reg[29]_i_7_n_0 ),
        .I1(\x_reg[54]_i_4_n_0 ),
        .I2(s[63]),
        .I3(\x_reg[31]_i_3_n_0 ),
        .I4(\x_reg[7]_i_3_n_0 ),
        .I5(s[26]),
        .O(\x_reg[7]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[7]_i_3 
       (.I0(s[27]),
        .I1(s[29]),
        .I2(s[30]),
        .I3(s[28]),
        .O(\x_reg[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8B8B8B8BB88B8BB8)) 
    \x_reg[8]_i_1 
       (.I0(a[8]),
        .I1(load),
        .I2(\x_reg[10]_i_2_n_0 ),
        .I3(\x_reg[9]_i_2_n_0 ),
        .I4(\x_reg[32]_i_3_n_0 ),
        .I5(\x_reg[8]_i_2_n_0 ),
        .O(p_1_in[8]));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \x_reg[8]_i_2 
       (.I0(s[47]),
        .I1(\x_reg[32]_i_8_n_0 ),
        .I2(s[45]),
        .I3(s[46]),
        .I4(\x_reg[50]_i_6_n_0 ),
        .I5(s[43]),
        .O(\x_reg[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8BB8B88B8B8B8B8B)) 
    \x_reg[9]_i_1 
       (.I0(a[9]),
        .I1(load),
        .I2(\x_reg[11]_i_2_n_0 ),
        .I3(\x_reg[9]_i_2_n_0 ),
        .I4(\x_reg[32]_i_3_n_0 ),
        .I5(\x_reg[10]_i_2_n_0 ),
        .O(p_1_in[9]));
  LUT2 #(
    .INIT(4'h9)) 
    \x_reg[9]_i_2 
       (.I0(s[24]),
        .I1(\x_reg[50]_i_6_n_0 ),
        .O(\x_reg[9]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[0] 
       (.C(clk),
        .CE(\x_reg[63]_i_1_n_0 ),
        .D(p_1_in[0]),
        .Q(s[0]),
        .R(rst));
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
