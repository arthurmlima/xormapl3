// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Wed Aug 12 19:53:57 2026
// Host        : arthur-Precision-5820-Tower-X-Series running 64-bit Ubuntu 22.04.5 LTS
// Command     : write_verilog -force -mode timesim -rename_top xormap_post -sdf_anno true -sdf_file
//               /home/arthur/xormapverilog/results/vivado/k96_chi3/post_timesim.sdf
//               /home/arthur/xormapverilog/results/vivado/k96_chi3/post_timesim.v
// Design      : Ben_xormap_96_chi3
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7z007sclg225-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* ECO_CHECKSUM = "270b72d" *) 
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
  input [95:0]a;
  output [95:0]s;

  wire [95:0]a;
  wire clk;
  wire en;
  wire load;
  wire rst;
  wire [95:0]s;
  wire x_post11_out;
  wire x_ranked_15;
  wire x_ranked_23;
  wire x_ranked_46;
  wire x_ranked_47;
  wire x_ranked_48;
  wire x_ranked_61;
  wire x_ranked_8;
  wire x_ranked_83;
  wire x_ranked_95;
  wire \x_reg[0]_i_1_n_0 ;
  wire \x_reg[0]_i_2_n_0 ;
  wire \x_reg[0]_i_3_n_0 ;
  wire \x_reg[0]_i_4_n_0 ;
  wire \x_reg[0]_i_5_n_0 ;
  wire \x_reg[0]_i_6_n_0 ;
  wire \x_reg[10]_i_1_n_0 ;
  wire \x_reg[10]_i_2_n_0 ;
  wire \x_reg[10]_i_3_n_0 ;
  wire \x_reg[10]_i_4_n_0 ;
  wire \x_reg[11]_i_1_n_0 ;
  wire \x_reg[12]_i_1_n_0 ;
  wire \x_reg[12]_i_2_n_0 ;
  wire \x_reg[13]_i_1_n_0 ;
  wire \x_reg[13]_i_2_n_0 ;
  wire \x_reg[14]_i_1_n_0 ;
  wire \x_reg[14]_i_2_n_0 ;
  wire \x_reg[15]_i_1_n_0 ;
  wire \x_reg[16]_i_1_n_0 ;
  wire \x_reg[16]_i_2_n_0 ;
  wire \x_reg[16]_i_3_n_0 ;
  wire \x_reg[17]_i_1_n_0 ;
  wire \x_reg[18]_i_1_n_0 ;
  wire \x_reg[18]_i_2_n_0 ;
  wire \x_reg[18]_i_3_n_0 ;
  wire \x_reg[19]_i_1_n_0 ;
  wire \x_reg[1]_i_1_n_0 ;
  wire \x_reg[20]_i_1_n_0 ;
  wire \x_reg[20]_i_2_n_0 ;
  wire \x_reg[21]_i_1_n_0 ;
  wire \x_reg[21]_i_3_n_0 ;
  wire \x_reg[22]_i_1_n_0 ;
  wire \x_reg[22]_i_2_n_0 ;
  wire \x_reg[22]_i_3_n_0 ;
  wire \x_reg[23]_i_1_n_0 ;
  wire \x_reg[24]_i_1_n_0 ;
  wire \x_reg[25]_i_1_n_0 ;
  wire \x_reg[26]_i_1_n_0 ;
  wire \x_reg[26]_i_2_n_0 ;
  wire \x_reg[26]_i_3_n_0 ;
  wire \x_reg[27]_i_1_n_0 ;
  wire \x_reg[27]_i_2_n_0 ;
  wire \x_reg[28]_i_1_n_0 ;
  wire \x_reg[28]_i_2_n_0 ;
  wire \x_reg[28]_i_3_n_0 ;
  wire \x_reg[28]_i_4_n_0 ;
  wire \x_reg[29]_i_1_n_0 ;
  wire \x_reg[2]_i_1_n_0 ;
  wire \x_reg[2]_i_2_n_0 ;
  wire \x_reg[30]_i_1_n_0 ;
  wire \x_reg[30]_i_2_n_0 ;
  wire \x_reg[31]_i_1_n_0 ;
  wire \x_reg[31]_i_2_n_0 ;
  wire \x_reg[32]_i_1_n_0 ;
  wire \x_reg[32]_i_2_n_0 ;
  wire \x_reg[33]_i_1_n_0 ;
  wire \x_reg[33]_i_2_n_0 ;
  wire \x_reg[34]_i_1_n_0 ;
  wire \x_reg[34]_i_2_n_0 ;
  wire \x_reg[35]_i_1_n_0 ;
  wire \x_reg[35]_i_2_n_0 ;
  wire \x_reg[36]_i_1_n_0 ;
  wire \x_reg[36]_i_2_n_0 ;
  wire \x_reg[36]_i_3_n_0 ;
  wire \x_reg[37]_i_1_n_0 ;
  wire \x_reg[37]_i_2_n_0 ;
  wire \x_reg[38]_i_1_n_0 ;
  wire \x_reg[38]_i_2_n_0 ;
  wire \x_reg[38]_i_3_n_0 ;
  wire \x_reg[39]_i_1_n_0 ;
  wire \x_reg[39]_i_2_n_0 ;
  wire \x_reg[3]_i_1_n_0 ;
  wire \x_reg[3]_i_2_n_0 ;
  wire \x_reg[40]_i_1_n_0 ;
  wire \x_reg[40]_i_2_n_0 ;
  wire \x_reg[40]_i_3_n_0 ;
  wire \x_reg[41]_i_1_n_0 ;
  wire \x_reg[41]_i_2_n_0 ;
  wire \x_reg[42]_i_1_n_0 ;
  wire \x_reg[42]_i_2_n_0 ;
  wire \x_reg[43]_i_1_n_0 ;
  wire \x_reg[43]_i_2_n_0 ;
  wire \x_reg[44]_i_1_n_0 ;
  wire \x_reg[44]_i_2_n_0 ;
  wire \x_reg[44]_i_3_n_0 ;
  wire \x_reg[44]_i_4_n_0 ;
  wire \x_reg[44]_i_5_n_0 ;
  wire \x_reg[44]_i_6_n_0 ;
  wire \x_reg[45]_i_1_n_0 ;
  wire \x_reg[45]_i_3_n_0 ;
  wire \x_reg[46]_i_1_n_0 ;
  wire \x_reg[46]_i_4_n_0 ;
  wire \x_reg[47]_i_1_n_0 ;
  wire \x_reg[47]_i_3_n_0 ;
  wire \x_reg[47]_i_4_n_0 ;
  wire \x_reg[47]_i_5_n_0 ;
  wire \x_reg[48]_i_1_n_0 ;
  wire \x_reg[48]_i_2_n_0 ;
  wire \x_reg[48]_i_3_n_0 ;
  wire \x_reg[48]_i_4_n_0 ;
  wire \x_reg[49]_i_1_n_0 ;
  wire \x_reg[4]_i_1_n_0 ;
  wire \x_reg[4]_i_2_n_0 ;
  wire \x_reg[50]_i_1_n_0 ;
  wire \x_reg[50]_i_2_n_0 ;
  wire \x_reg[50]_i_3_n_0 ;
  wire \x_reg[50]_i_4_n_0 ;
  wire \x_reg[50]_i_5_n_0 ;
  wire \x_reg[50]_i_6_n_0 ;
  wire \x_reg[51]_i_1_n_0 ;
  wire \x_reg[51]_i_2_n_0 ;
  wire \x_reg[52]_i_1_n_0 ;
  wire \x_reg[52]_i_2_n_0 ;
  wire \x_reg[53]_i_1_n_0 ;
  wire \x_reg[54]_i_1_n_0 ;
  wire \x_reg[54]_i_2_n_0 ;
  wire \x_reg[54]_i_3_n_0 ;
  wire \x_reg[54]_i_4_n_0 ;
  wire \x_reg[55]_i_1_n_0 ;
  wire \x_reg[55]_i_2_n_0 ;
  wire \x_reg[56]_i_1_n_0 ;
  wire \x_reg[56]_i_2_n_0 ;
  wire \x_reg[56]_i_3_n_0 ;
  wire \x_reg[56]_i_4_n_0 ;
  wire \x_reg[57]_i_1_n_0 ;
  wire \x_reg[57]_i_2_n_0 ;
  wire \x_reg[58]_i_1_n_0 ;
  wire \x_reg[58]_i_2_n_0 ;
  wire \x_reg[58]_i_3_n_0 ;
  wire \x_reg[58]_i_4_n_0 ;
  wire \x_reg[58]_i_5_n_0 ;
  wire \x_reg[58]_i_6_n_0 ;
  wire \x_reg[58]_i_7_n_0 ;
  wire \x_reg[59]_i_1_n_0 ;
  wire \x_reg[5]_i_1_n_0 ;
  wire \x_reg[5]_i_2_n_0 ;
  wire \x_reg[60]_i_1_n_0 ;
  wire \x_reg[60]_i_2_n_0 ;
  wire \x_reg[61]_i_1_n_0 ;
  wire \x_reg[62]_i_1_n_0 ;
  wire \x_reg[62]_i_2_n_0 ;
  wire \x_reg[62]_i_3_n_0 ;
  wire \x_reg[63]_i_1_n_0 ;
  wire \x_reg[64]_i_1_n_0 ;
  wire \x_reg[64]_i_2_n_0 ;
  wire \x_reg[65]_i_1_n_0 ;
  wire \x_reg[65]_i_2_n_0 ;
  wire \x_reg[66]_i_1_n_0 ;
  wire \x_reg[66]_i_2_n_0 ;
  wire \x_reg[66]_i_3_n_0 ;
  wire \x_reg[67]_i_1_n_0 ;
  wire \x_reg[68]_i_1_n_0 ;
  wire \x_reg[68]_i_2_n_0 ;
  wire \x_reg[69]_i_1_n_0 ;
  wire \x_reg[6]_i_1_n_0 ;
  wire \x_reg[6]_i_2_n_0 ;
  wire \x_reg[70]_i_1_n_0 ;
  wire \x_reg[70]_i_2_n_0 ;
  wire \x_reg[70]_i_3_n_0 ;
  wire \x_reg[70]_i_4_n_0 ;
  wire \x_reg[71]_i_1_n_0 ;
  wire \x_reg[71]_i_2_n_0 ;
  wire \x_reg[72]_i_1_n_0 ;
  wire \x_reg[72]_i_2_n_0 ;
  wire \x_reg[72]_i_3_n_0 ;
  wire \x_reg[72]_i_4_n_0 ;
  wire \x_reg[73]_i_1_n_0 ;
  wire \x_reg[74]_i_1_n_0 ;
  wire \x_reg[74]_i_2_n_0 ;
  wire \x_reg[74]_i_3_n_0 ;
  wire \x_reg[74]_i_4_n_0 ;
  wire \x_reg[75]_i_1_n_0 ;
  wire \x_reg[76]_i_1_n_0 ;
  wire \x_reg[76]_i_2_n_0 ;
  wire \x_reg[77]_i_1_n_0 ;
  wire \x_reg[77]_i_2_n_0 ;
  wire \x_reg[78]_i_1_n_0 ;
  wire \x_reg[78]_i_2_n_0 ;
  wire \x_reg[78]_i_3_n_0 ;
  wire \x_reg[79]_i_1_n_0 ;
  wire \x_reg[7]_i_1_n_0 ;
  wire \x_reg[80]_i_1_n_0 ;
  wire \x_reg[80]_i_2_n_0 ;
  wire \x_reg[80]_i_3_n_0 ;
  wire \x_reg[81]_i_1_n_0 ;
  wire \x_reg[82]_i_1_n_0 ;
  wire \x_reg[82]_i_2_n_0 ;
  wire \x_reg[82]_i_3_n_0 ;
  wire \x_reg[82]_i_4_n_0 ;
  wire \x_reg[83]_i_1_n_0 ;
  wire \x_reg[84]_i_1_n_0 ;
  wire \x_reg[84]_i_2_n_0 ;
  wire \x_reg[84]_i_3_n_0 ;
  wire \x_reg[85]_i_1_n_0 ;
  wire \x_reg[86]_i_1_n_0 ;
  wire \x_reg[86]_i_2_n_0 ;
  wire \x_reg[86]_i_3_n_0 ;
  wire \x_reg[87]_i_1_n_0 ;
  wire \x_reg[87]_i_2_n_0 ;
  wire \x_reg[88]_i_1_n_0 ;
  wire \x_reg[88]_i_2_n_0 ;
  wire \x_reg[88]_i_3_n_0 ;
  wire \x_reg[89]_i_1_n_0 ;
  wire \x_reg[8]_i_1_n_0 ;
  wire \x_reg[90]_i_1_n_0 ;
  wire \x_reg[90]_i_2_n_0 ;
  wire \x_reg[91]_i_1_n_0 ;
  wire \x_reg[91]_i_2_n_0 ;
  wire \x_reg[92]_i_1_n_0 ;
  wire \x_reg[92]_i_2_n_0 ;
  wire \x_reg[93]_i_1_n_0 ;
  wire \x_reg[94]_i_1_n_0 ;
  wire \x_reg[94]_i_2_n_0 ;
  wire \x_reg[94]_i_3_n_0 ;
  wire \x_reg[95]_i_1_n_0 ;
  wire \x_reg[95]_i_2_n_0 ;
  wire \x_reg[95]_i_4_n_0 ;
  wire \x_reg[95]_i_5_n_0 ;
  wire \x_reg[9]_i_1_n_0 ;

initial begin
 $sdf_annotate("/home/arthur/xormapverilog/results/vivado/k96_chi3/post_timesim.sdf",,,,"tool_control");
end
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[0]_i_1 
       (.I0(a[0]),
        .I1(\x_reg[0]_i_2_n_0 ),
        .I2(\x_reg[0]_i_3_n_0 ),
        .I3(\x_reg[0]_i_4_n_0 ),
        .I4(\x_reg[0]_i_5_n_0 ),
        .I5(load),
        .O(\x_reg[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[0]_i_2 
       (.I0(s[69]),
        .I1(s[70]),
        .I2(\x_reg[74]_i_3_n_0 ),
        .I3(\x_reg[16]_i_2_n_0 ),
        .I4(s[63]),
        .I5(s[64]),
        .O(\x_reg[0]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[0]_i_3 
       (.I0(s[80]),
        .I1(s[78]),
        .I2(s[79]),
        .I3(s[81]),
        .O(\x_reg[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[0]_i_4 
       (.I0(\x_reg[48]_i_4_n_0 ),
        .I1(s[95]),
        .I2(\x_reg[5]_i_2_n_0 ),
        .I3(s[72]),
        .I4(s[47]),
        .I5(\x_reg[0]_i_6_n_0 ),
        .O(\x_reg[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[0]_i_5 
       (.I0(s[86]),
        .I1(s[84]),
        .I2(s[82]),
        .I3(s[83]),
        .I4(s[85]),
        .I5(\x_reg[50]_i_4_n_0 ),
        .O(\x_reg[0]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[0]_i_6 
       (.I0(s[77]),
        .I1(s[75]),
        .I2(s[76]),
        .I3(s[73]),
        .I4(s[74]),
        .O(\x_reg[0]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[10]_i_1 
       (.I0(a[10]),
        .I1(\x_reg[10]_i_2_n_0 ),
        .I2(\x_reg[10]_i_3_n_0 ),
        .I3(\x_reg[10]_i_4_n_0 ),
        .I4(load),
        .O(\x_reg[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[10]_i_2 
       (.I0(\x_reg[5]_i_2_n_0 ),
        .I1(\x_reg[3]_i_2_n_0 ),
        .I2(s[41]),
        .I3(s[40]),
        .I4(s[42]),
        .I5(s[43]),
        .O(\x_reg[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[10]_i_3 
       (.I0(s[64]),
        .I1(s[63]),
        .I2(\x_reg[16]_i_2_n_0 ),
        .I3(\x_reg[47]_i_3_n_0 ),
        .I4(s[70]),
        .I5(s[69]),
        .O(\x_reg[10]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[10]_i_4 
       (.I0(s[39]),
        .I1(s[38]),
        .I2(s[67]),
        .I3(s[68]),
        .I4(s[65]),
        .I5(s[37]),
        .O(\x_reg[10]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[11]_i_1 
       (.I0(a[11]),
        .I1(\x_reg[74]_i_4_n_0 ),
        .I2(\x_reg[13]_i_2_n_0 ),
        .I3(load),
        .O(\x_reg[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[12]_i_1 
       (.I0(a[12]),
        .I1(\x_reg[12]_i_2_n_0 ),
        .I2(s[67]),
        .I3(s[68]),
        .I4(\x_reg[74]_i_4_n_0 ),
        .I5(load),
        .O(\x_reg[12]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[12]_i_2 
       (.I0(\x_reg[10]_i_3_n_0 ),
        .I1(s[66]),
        .I2(s[35]),
        .O(\x_reg[12]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[13]_i_1 
       (.I0(a[13]),
        .I1(\x_reg[78]_i_2_n_0 ),
        .I2(\x_reg[13]_i_2_n_0 ),
        .I3(load),
        .O(\x_reg[13]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[13]_i_2 
       (.I0(\x_reg[47]_i_3_n_0 ),
        .I1(\x_reg[77]_i_2_n_0 ),
        .I2(\x_reg[74]_i_3_n_0 ),
        .I3(s[70]),
        .I4(s[69]),
        .O(\x_reg[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[14]_i_1 
       (.I0(a[14]),
        .I1(s[33]),
        .I2(s[63]),
        .I3(\x_reg[78]_i_2_n_0 ),
        .I4(\x_reg[14]_i_2_n_0 ),
        .I5(load),
        .O(\x_reg[14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[14]_i_2 
       (.I0(\x_reg[74]_i_3_n_0 ),
        .I1(s[70]),
        .I2(s[69]),
        .I3(\x_reg[47]_i_3_n_0 ),
        .I4(\x_reg[16]_i_2_n_0 ),
        .O(\x_reg[14]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[15]_i_1 
       (.I0(a[15]),
        .I1(x_ranked_15),
        .I2(load),
        .O(\x_reg[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[16]_i_1 
       (.I0(a[16]),
        .I1(s[64]),
        .I2(s[31]),
        .I3(\x_reg[16]_i_2_n_0 ),
        .I4(\x_reg[16]_i_3_n_0 ),
        .I5(load),
        .O(\x_reg[16]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[16]_i_2 
       (.I0(s[61]),
        .I1(s[60]),
        .I2(s[62]),
        .O(\x_reg[16]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[16]_i_3 
       (.I0(\x_reg[74]_i_3_n_0 ),
        .I1(s[70]),
        .I2(s[69]),
        .I3(\x_reg[47]_i_3_n_0 ),
        .I4(\x_reg[82]_i_3_n_0 ),
        .O(\x_reg[16]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[17]_i_1 
       (.I0(a[17]),
        .I1(x_ranked_15),
        .I2(s[30]),
        .I3(s[31]),
        .I4(load),
        .O(\x_reg[17]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[18]_i_1 
       (.I0(a[18]),
        .I1(s[29]),
        .I2(\x_reg[18]_i_2_n_0 ),
        .I3(\x_reg[18]_i_3_n_0 ),
        .I4(\x_reg[22]_i_2_n_0 ),
        .I5(load),
        .O(\x_reg[18]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[18]_i_2 
       (.I0(s[60]),
        .I1(s[61]),
        .O(\x_reg[18]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[18]_i_3 
       (.I0(s[31]),
        .I1(s[30]),
        .O(\x_reg[18]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[19]_i_1 
       (.I0(a[19]),
        .I1(x_ranked_15),
        .I2(\x_reg[21]_i_3_n_0 ),
        .I3(load),
        .O(\x_reg[19]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[1]_i_1 
       (.I0(a[1]),
        .I1(\x_reg[5]_i_2_n_0 ),
        .I2(\x_reg[13]_i_2_n_0 ),
        .I3(s[46]),
        .I4(s[47]),
        .I5(load),
        .O(\x_reg[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[20]_i_1 
       (.I0(a[20]),
        .I1(s[60]),
        .I2(s[62]),
        .I3(\x_reg[22]_i_2_n_0 ),
        .I4(\x_reg[20]_i_2_n_0 ),
        .I5(load),
        .O(\x_reg[20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[20]_i_2 
       (.I0(s[31]),
        .I1(s[30]),
        .I2(s[29]),
        .I3(s[28]),
        .I4(s[27]),
        .O(\x_reg[20]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[21]_i_1 
       (.I0(a[21]),
        .I1(x_ranked_15),
        .I2(s[27]),
        .I3(s[26]),
        .I4(\x_reg[21]_i_3_n_0 ),
        .I5(load),
        .O(\x_reg[21]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[21]_i_2 
       (.I0(\x_reg[13]_i_2_n_0 ),
        .I1(\x_reg[82]_i_3_n_0 ),
        .O(x_ranked_15));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[21]_i_3 
       (.I0(s[28]),
        .I1(s[29]),
        .I2(s[30]),
        .I3(s[31]),
        .O(\x_reg[21]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[22]_i_1 
       (.I0(a[22]),
        .I1(s[61]),
        .I2(s[62]),
        .I3(\x_reg[22]_i_2_n_0 ),
        .I4(\x_reg[22]_i_3_n_0 ),
        .I5(load),
        .O(\x_reg[22]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[22]_i_2 
       (.I0(\x_reg[16]_i_3_n_0 ),
        .I1(s[64]),
        .I2(s[63]),
        .O(\x_reg[22]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[22]_i_3 
       (.I0(s[27]),
        .I1(s[26]),
        .I2(\x_reg[21]_i_3_n_0 ),
        .I3(s[25]),
        .O(\x_reg[22]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[23]_i_1 
       (.I0(a[23]),
        .I1(x_ranked_23),
        .I2(load),
        .O(\x_reg[23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[24]_i_1 
       (.I0(a[24]),
        .I1(s[58]),
        .I2(s[23]),
        .I3(\x_reg[26]_i_3_n_0 ),
        .I4(load),
        .O(\x_reg[24]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[25]_i_1 
       (.I0(a[25]),
        .I1(x_ranked_23),
        .I2(s[22]),
        .I3(s[23]),
        .I4(load),
        .O(\x_reg[25]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[26]_i_1 
       (.I0(a[26]),
        .I1(s[59]),
        .I2(\x_reg[26]_i_2_n_0 ),
        .I3(\x_reg[26]_i_3_n_0 ),
        .I4(load),
        .O(\x_reg[26]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[26]_i_2 
       (.I0(s[22]),
        .I1(s[23]),
        .I2(s[21]),
        .O(\x_reg[26]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[26]_i_3 
       (.I0(s[57]),
        .I1(s[56]),
        .I2(\x_reg[87]_i_2_n_0 ),
        .I3(\x_reg[28]_i_3_n_0 ),
        .O(\x_reg[26]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[27]_i_1 
       (.I0(a[27]),
        .I1(x_ranked_23),
        .I2(\x_reg[27]_i_2_n_0 ),
        .I3(load),
        .O(\x_reg[27]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[27]_i_2 
       (.I0(s[21]),
        .I1(s[23]),
        .I2(s[22]),
        .I3(s[20]),
        .O(\x_reg[27]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[28]_i_1 
       (.I0(a[28]),
        .I1(\x_reg[28]_i_2_n_0 ),
        .I2(s[56]),
        .I3(\x_reg[28]_i_3_n_0 ),
        .I4(\x_reg[28]_i_4_n_0 ),
        .I5(load),
        .O(\x_reg[28]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[28]_i_2 
       (.I0(s[59]),
        .I1(s[58]),
        .O(\x_reg[28]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[28]_i_3 
       (.I0(\x_reg[72]_i_4_n_0 ),
        .I1(\x_reg[50]_i_2_n_0 ),
        .I2(s[94]),
        .I3(s[93]),
        .I4(s[95]),
        .I5(\x_reg[95]_i_4_n_0 ),
        .O(\x_reg[28]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[28]_i_4 
       (.I0(s[19]),
        .I1(s[21]),
        .I2(s[23]),
        .I3(s[22]),
        .I4(s[20]),
        .I5(\x_reg[87]_i_2_n_0 ),
        .O(\x_reg[28]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[29]_i_1 
       (.I0(a[29]),
        .I1(x_ranked_23),
        .I2(\x_reg[31]_i_2_n_0 ),
        .I3(load),
        .O(\x_reg[29]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[2]_i_1 
       (.I0(a[2]),
        .I1(\x_reg[5]_i_2_n_0 ),
        .I2(\x_reg[47]_i_3_n_0 ),
        .I3(\x_reg[77]_i_2_n_0 ),
        .I4(\x_reg[2]_i_2_n_0 ),
        .I5(load),
        .O(\x_reg[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[2]_i_2 
       (.I0(s[47]),
        .I1(s[46]),
        .I2(\x_reg[74]_i_3_n_0 ),
        .I3(s[69]),
        .I4(s[45]),
        .O(\x_reg[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[30]_i_1 
       (.I0(a[30]),
        .I1(\x_reg[30]_i_2_n_0 ),
        .I2(\x_reg[87]_i_2_n_0 ),
        .I3(\x_reg[31]_i_2_n_0 ),
        .I4(s[17]),
        .I5(load),
        .O(\x_reg[30]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[30]_i_2 
       (.I0(\x_reg[28]_i_3_n_0 ),
        .I1(s[57]),
        .I2(s[59]),
        .I3(s[58]),
        .O(\x_reg[30]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[31]_i_1 
       (.I0(a[31]),
        .I1(x_ranked_23),
        .I2(s[16]),
        .I3(\x_reg[31]_i_2_n_0 ),
        .I4(s[17]),
        .I5(load),
        .O(\x_reg[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[31]_i_2 
       (.I0(s[19]),
        .I1(s[21]),
        .I2(s[23]),
        .I3(s[22]),
        .I4(s[20]),
        .I5(s[18]),
        .O(\x_reg[31]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[32]_i_1 
       (.I0(a[32]),
        .I1(s[54]),
        .I2(\x_reg[32]_i_2_n_0 ),
        .I3(\x_reg[34]_i_2_n_0 ),
        .I4(load),
        .O(\x_reg[32]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[32]_i_2 
       (.I0(s[16]),
        .I1(\x_reg[31]_i_2_n_0 ),
        .I2(s[17]),
        .I3(s[15]),
        .O(\x_reg[32]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[33]_i_1 
       (.I0(a[33]),
        .I1(x_ranked_23),
        .I2(\x_reg[33]_i_2_n_0 ),
        .I3(load),
        .O(\x_reg[33]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[33]_i_2 
       (.I0(s[15]),
        .I1(s[17]),
        .I2(\x_reg[31]_i_2_n_0 ),
        .I3(s[16]),
        .I4(s[14]),
        .O(\x_reg[33]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[34]_i_1 
       (.I0(a[34]),
        .I1(s[55]),
        .I2(\x_reg[35]_i_2_n_0 ),
        .I3(\x_reg[34]_i_2_n_0 ),
        .I4(load),
        .O(\x_reg[34]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[34]_i_2 
       (.I0(\x_reg[88]_i_2_n_0 ),
        .I1(s[58]),
        .I2(s[59]),
        .I3(s[56]),
        .I4(s[57]),
        .I5(\x_reg[28]_i_3_n_0 ),
        .O(\x_reg[34]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[35]_i_1 
       (.I0(a[35]),
        .I1(x_ranked_23),
        .I2(s[12]),
        .I3(\x_reg[35]_i_2_n_0 ),
        .I4(load),
        .O(\x_reg[35]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[35]_i_2 
       (.I0(s[14]),
        .I1(s[16]),
        .I2(\x_reg[31]_i_2_n_0 ),
        .I3(s[17]),
        .I4(s[15]),
        .I5(s[13]),
        .O(\x_reg[35]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[36]_i_1 
       (.I0(a[36]),
        .I1(\x_reg[36]_i_2_n_0 ),
        .I2(s[54]),
        .I3(s[55]),
        .I4(\x_reg[36]_i_3_n_0 ),
        .I5(load),
        .O(\x_reg[36]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[36]_i_2 
       (.I0(\x_reg[44]_i_5_n_0 ),
        .I1(s[52]),
        .I2(s[48]),
        .I3(s[51]),
        .I4(s[49]),
        .I5(s[50]),
        .O(\x_reg[36]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[36]_i_3 
       (.I0(s[12]),
        .I1(\x_reg[35]_i_2_n_0 ),
        .I2(s[11]),
        .O(\x_reg[36]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[37]_i_1 
       (.I0(a[37]),
        .I1(x_ranked_23),
        .I2(\x_reg[37]_i_2_n_0 ),
        .I3(load),
        .O(\x_reg[37]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[37]_i_2 
       (.I0(s[11]),
        .I1(\x_reg[35]_i_2_n_0 ),
        .I2(s[12]),
        .I3(s[10]),
        .O(\x_reg[37]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[38]_i_1 
       (.I0(a[38]),
        .I1(\x_reg[38]_i_2_n_0 ),
        .I2(s[54]),
        .I3(s[55]),
        .I4(\x_reg[38]_i_3_n_0 ),
        .I5(load),
        .O(\x_reg[38]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[38]_i_2 
       (.I0(\x_reg[44]_i_5_n_0 ),
        .I1(s[53]),
        .I2(s[48]),
        .I3(s[51]),
        .I4(s[49]),
        .I5(s[50]),
        .O(\x_reg[38]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[38]_i_3 
       (.I0(s[10]),
        .I1(s[12]),
        .I2(\x_reg[35]_i_2_n_0 ),
        .I3(s[11]),
        .I4(s[9]),
        .O(\x_reg[38]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[39]_i_1 
       (.I0(a[39]),
        .I1(x_ranked_23),
        .I2(\x_reg[39]_i_2_n_0 ),
        .I3(load),
        .O(\x_reg[39]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[39]_i_2 
       (.I0(s[9]),
        .I1(s[11]),
        .I2(\x_reg[35]_i_2_n_0 ),
        .I3(s[12]),
        .I4(s[10]),
        .I5(s[8]),
        .O(\x_reg[39]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[3]_i_1 
       (.I0(a[3]),
        .I1(\x_reg[5]_i_2_n_0 ),
        .I2(\x_reg[13]_i_2_n_0 ),
        .I3(\x_reg[3]_i_2_n_0 ),
        .I4(load),
        .O(\x_reg[3]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[3]_i_2 
       (.I0(s[45]),
        .I1(s[44]),
        .I2(s[46]),
        .I3(s[47]),
        .O(\x_reg[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[40]_i_1 
       (.I0(a[40]),
        .I1(s[48]),
        .I2(\x_reg[40]_i_2_n_0 ),
        .I3(\x_reg[41]_i_2_n_0 ),
        .I4(load),
        .O(\x_reg[40]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[40]_i_2 
       (.I0(s[55]),
        .I1(s[54]),
        .I2(s[53]),
        .I3(s[52]),
        .I4(\x_reg[44]_i_5_n_0 ),
        .I5(\x_reg[40]_i_3_n_0 ),
        .O(\x_reg[40]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[40]_i_3 
       (.I0(s[50]),
        .I1(s[49]),
        .O(\x_reg[40]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[41]_i_1 
       (.I0(a[41]),
        .I1(x_ranked_23),
        .I2(s[6]),
        .I3(\x_reg[41]_i_2_n_0 ),
        .I4(load),
        .O(\x_reg[41]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[41]_i_2 
       (.I0(\x_reg[39]_i_2_n_0 ),
        .I1(s[7]),
        .O(\x_reg[41]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[42]_i_1 
       (.I0(a[42]),
        .I1(s[49]),
        .I2(\x_reg[44]_i_2_n_0 ),
        .I3(\x_reg[42]_i_2_n_0 ),
        .I4(\x_reg[44]_i_4_n_0 ),
        .I5(load),
        .O(\x_reg[42]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[42]_i_2 
       (.I0(s[6]),
        .I1(\x_reg[39]_i_2_n_0 ),
        .I2(s[7]),
        .I3(s[5]),
        .O(\x_reg[42]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[43]_i_1 
       (.I0(a[43]),
        .I1(x_ranked_23),
        .I2(\x_reg[43]_i_2_n_0 ),
        .I3(load),
        .O(\x_reg[43]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[43]_i_2 
       (.I0(s[5]),
        .I1(s[7]),
        .I2(\x_reg[39]_i_2_n_0 ),
        .I3(s[6]),
        .I4(s[4]),
        .O(\x_reg[43]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[44]_i_1 
       (.I0(a[44]),
        .I1(s[50]),
        .I2(\x_reg[44]_i_2_n_0 ),
        .I3(\x_reg[44]_i_3_n_0 ),
        .I4(\x_reg[44]_i_4_n_0 ),
        .I5(load),
        .O(\x_reg[44]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[44]_i_2 
       (.I0(s[51]),
        .I1(s[48]),
        .O(\x_reg[44]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[44]_i_3 
       (.I0(s[4]),
        .I1(s[6]),
        .I2(\x_reg[39]_i_2_n_0 ),
        .I3(s[7]),
        .I4(s[5]),
        .I5(s[3]),
        .O(\x_reg[44]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[44]_i_4 
       (.I0(\x_reg[44]_i_5_n_0 ),
        .I1(s[52]),
        .I2(s[53]),
        .I3(s[54]),
        .I4(s[55]),
        .O(\x_reg[44]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[44]_i_5 
       (.I0(\x_reg[95]_i_4_n_0 ),
        .I1(s[95]),
        .I2(\x_reg[48]_i_3_n_0 ),
        .I3(\x_reg[72]_i_4_n_0 ),
        .I4(\x_reg[44]_i_6_n_0 ),
        .O(\x_reg[44]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[44]_i_6 
       (.I0(s[58]),
        .I1(s[59]),
        .I2(s[56]),
        .I3(s[57]),
        .O(\x_reg[44]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[45]_i_1 
       (.I0(a[45]),
        .I1(x_ranked_23),
        .I2(\x_reg[45]_i_3_n_0 ),
        .I3(load),
        .O(\x_reg[45]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[45]_i_2 
       (.I0(\x_reg[0]_i_2_n_0 ),
        .I1(\x_reg[21]_i_3_n_0 ),
        .I2(\x_reg[86]_i_2_n_0 ),
        .I3(\x_reg[47]_i_3_n_0 ),
        .I4(\x_reg[82]_i_3_n_0 ),
        .O(x_ranked_23));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[45]_i_3 
       (.I0(s[3]),
        .I1(s[5]),
        .I2(\x_reg[41]_i_2_n_0 ),
        .I3(s[6]),
        .I4(s[4]),
        .I5(s[2]),
        .O(\x_reg[45]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA33C3CC3C)) 
    \x_reg[46]_i_1 
       (.I0(a[46]),
        .I1(s[51]),
        .I2(x_ranked_47),
        .I3(x_ranked_48),
        .I4(\x_reg[46]_i_4_n_0 ),
        .I5(load),
        .O(\x_reg[46]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[46]_i_2 
       (.I0(\x_reg[71]_i_2_n_0 ),
        .I1(\x_reg[47]_i_3_n_0 ),
        .O(x_ranked_47));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[46]_i_3 
       (.I0(s[46]),
        .I1(\x_reg[48]_i_3_n_0 ),
        .I2(s[44]),
        .I3(s[45]),
        .I4(\x_reg[58]_i_3_n_0 ),
        .I5(\x_reg[47]_i_4_n_0 ),
        .O(x_ranked_48));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[46]_i_4 
       (.I0(\x_reg[40]_i_2_n_0 ),
        .I1(\x_reg[82]_i_2_n_0 ),
        .O(\x_reg[46]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[47]_i_1 
       (.I0(a[47]),
        .I1(x_post11_out),
        .I2(\x_reg[47]_i_3_n_0 ),
        .I3(\x_reg[71]_i_2_n_0 ),
        .I4(load),
        .O(\x_reg[47]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000096696996)) 
    \x_reg[47]_i_2 
       (.I0(\x_reg[47]_i_4_n_0 ),
        .I1(\x_reg[58]_i_3_n_0 ),
        .I2(\x_reg[47]_i_5_n_0 ),
        .I3(\x_reg[48]_i_3_n_0 ),
        .I4(s[46]),
        .I5(x_ranked_46),
        .O(x_post11_out));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[47]_i_3 
       (.I0(\x_reg[50]_i_2_n_0 ),
        .I1(s[94]),
        .I2(s[93]),
        .I3(s[95]),
        .O(\x_reg[47]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[47]_i_4 
       (.I0(s[41]),
        .I1(s[40]),
        .I2(s[42]),
        .I3(s[43]),
        .O(\x_reg[47]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[47]_i_5 
       (.I0(s[44]),
        .I1(s[45]),
        .O(\x_reg[47]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[47]_i_6 
       (.I0(s[51]),
        .I1(\x_reg[40]_i_2_n_0 ),
        .I2(s[1]),
        .I3(\x_reg[44]_i_3_n_0 ),
        .I4(s[2]),
        .O(x_ranked_46));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[48]_i_1 
       (.I0(a[48]),
        .I1(\x_reg[48]_i_2_n_0 ),
        .I2(\x_reg[48]_i_3_n_0 ),
        .I3(\x_reg[50]_i_3_n_0 ),
        .I4(load),
        .O(\x_reg[48]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6FF6F66F90090990)) 
    \x_reg[48]_i_2 
       (.I0(\x_reg[71]_i_2_n_0 ),
        .I1(\x_reg[47]_i_3_n_0 ),
        .I2(s[51]),
        .I3(\x_reg[40]_i_2_n_0 ),
        .I4(\x_reg[82]_i_2_n_0 ),
        .I5(s[46]),
        .O(\x_reg[48]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[48]_i_3 
       (.I0(\x_reg[48]_i_4_n_0 ),
        .I1(\x_reg[56]_i_4_n_0 ),
        .I2(\x_reg[50]_i_5_n_0 ),
        .I3(\x_reg[68]_i_2_n_0 ),
        .I4(\x_reg[0]_i_3_n_0 ),
        .I5(\x_reg[50]_i_4_n_0 ),
        .O(\x_reg[48]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[48]_i_4 
       (.I0(s[94]),
        .I1(s[93]),
        .O(\x_reg[48]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[49]_i_1 
       (.I0(a[49]),
        .I1(s[93]),
        .I2(\x_reg[50]_i_2_n_0 ),
        .I3(\x_reg[71]_i_2_n_0 ),
        .I4(load),
        .O(\x_reg[49]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[4]_i_1 
       (.I0(a[4]),
        .I1(\x_reg[5]_i_2_n_0 ),
        .I2(\x_reg[47]_i_3_n_0 ),
        .I3(\x_reg[77]_i_2_n_0 ),
        .I4(\x_reg[4]_i_2_n_0 ),
        .I5(load),
        .O(\x_reg[4]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[4]_i_2 
       (.I0(\x_reg[3]_i_2_n_0 ),
        .I1(\x_reg[74]_i_3_n_0 ),
        .I2(s[43]),
        .I3(s[70]),
        .O(\x_reg[4]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[50]_i_1 
       (.I0(a[50]),
        .I1(s[47]),
        .I2(\x_reg[50]_i_2_n_0 ),
        .I3(\x_reg[50]_i_3_n_0 ),
        .I4(load),
        .O(\x_reg[50]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[50]_i_2 
       (.I0(\x_reg[50]_i_4_n_0 ),
        .I1(\x_reg[0]_i_3_n_0 ),
        .I2(\x_reg[68]_i_2_n_0 ),
        .I3(\x_reg[50]_i_5_n_0 ),
        .I4(\x_reg[56]_i_4_n_0 ),
        .O(\x_reg[50]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[50]_i_3 
       (.I0(\x_reg[50]_i_6_n_0 ),
        .I1(s[42]),
        .I2(s[43]),
        .I3(\x_reg[58]_i_3_n_0 ),
        .I4(s[45]),
        .I5(s[44]),
        .O(\x_reg[50]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[50]_i_4 
       (.I0(s[91]),
        .I1(s[89]),
        .I2(s[87]),
        .I3(s[88]),
        .I4(s[90]),
        .I5(s[92]),
        .O(\x_reg[50]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[50]_i_5 
       (.I0(s[76]),
        .I1(s[75]),
        .I2(s[77]),
        .O(\x_reg[50]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[50]_i_6 
       (.I0(s[40]),
        .I1(s[41]),
        .O(\x_reg[50]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[51]_i_1 
       (.I0(a[51]),
        .I1(\x_reg[55]_i_2_n_0 ),
        .I2(\x_reg[51]_i_2_n_0 ),
        .I3(load),
        .O(\x_reg[51]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[51]_i_2 
       (.I0(s[90]),
        .I1(s[88]),
        .I2(s[87]),
        .I3(s[89]),
        .I4(s[91]),
        .O(\x_reg[51]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[52]_i_1 
       (.I0(a[52]),
        .I1(\x_reg[54]_i_2_n_0 ),
        .I2(s[44]),
        .I3(\x_reg[54]_i_3_n_0 ),
        .I4(\x_reg[52]_i_2_n_0 ),
        .I5(load),
        .O(\x_reg[52]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[52]_i_2 
       (.I0(s[90]),
        .I1(s[88]),
        .I2(s[87]),
        .I3(s[89]),
        .I4(\x_reg[56]_i_3_n_0 ),
        .O(\x_reg[52]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[53]_i_1 
       (.I0(a[53]),
        .I1(\x_reg[55]_i_2_n_0 ),
        .I2(s[89]),
        .I3(s[87]),
        .I4(s[88]),
        .I5(load),
        .O(\x_reg[53]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[54]_i_1 
       (.I0(a[54]),
        .I1(\x_reg[54]_i_2_n_0 ),
        .I2(s[45]),
        .I3(\x_reg[54]_i_3_n_0 ),
        .I4(\x_reg[54]_i_4_n_0 ),
        .I5(load),
        .O(\x_reg[54]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[54]_i_2 
       (.I0(s[47]),
        .I1(s[46]),
        .O(\x_reg[54]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[54]_i_3 
       (.I0(\x_reg[58]_i_3_n_0 ),
        .I1(s[43]),
        .I2(s[42]),
        .I3(s[40]),
        .I4(s[41]),
        .O(\x_reg[54]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[54]_i_4 
       (.I0(s[88]),
        .I1(s[87]),
        .I2(\x_reg[56]_i_3_n_0 ),
        .O(\x_reg[54]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[55]_i_1 
       (.I0(a[55]),
        .I1(\x_reg[55]_i_2_n_0 ),
        .I2(s[87]),
        .I3(load),
        .O(\x_reg[55]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[55]_i_2 
       (.I0(\x_reg[71]_i_2_n_0 ),
        .I1(\x_reg[56]_i_3_n_0 ),
        .O(\x_reg[55]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[56]_i_1 
       (.I0(a[56]),
        .I1(\x_reg[56]_i_2_n_0 ),
        .I2(s[40]),
        .I3(s[41]),
        .I4(\x_reg[56]_i_3_n_0 ),
        .I5(load),
        .O(\x_reg[56]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[56]_i_2 
       (.I0(\x_reg[58]_i_3_n_0 ),
        .I1(s[42]),
        .I2(s[45]),
        .I3(s[44]),
        .I4(s[46]),
        .I5(s[47]),
        .O(\x_reg[56]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[56]_i_3 
       (.I0(\x_reg[56]_i_4_n_0 ),
        .I1(s[77]),
        .I2(s[75]),
        .I3(s[76]),
        .I4(\x_reg[68]_i_2_n_0 ),
        .I5(\x_reg[0]_i_3_n_0 ),
        .O(\x_reg[56]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[56]_i_4 
       (.I0(s[85]),
        .I1(s[83]),
        .I2(s[82]),
        .I3(s[84]),
        .I4(s[86]),
        .O(\x_reg[56]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[57]_i_1 
       (.I0(a[57]),
        .I1(x_ranked_61),
        .I2(\x_reg[57]_i_2_n_0 ),
        .I3(load),
        .O(\x_reg[57]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[57]_i_2 
       (.I0(s[84]),
        .I1(s[82]),
        .I2(s[83]),
        .I3(s[85]),
        .O(\x_reg[57]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[58]_i_1 
       (.I0(a[58]),
        .I1(\x_reg[58]_i_2_n_0 ),
        .I2(\x_reg[58]_i_3_n_0 ),
        .I3(\x_reg[58]_i_4_n_0 ),
        .I4(load),
        .O(\x_reg[58]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[58]_i_2 
       (.I0(s[83]),
        .I1(s[82]),
        .I2(s[84]),
        .O(\x_reg[58]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[58]_i_3 
       (.I0(\x_reg[58]_i_5_n_0 ),
        .I1(\x_reg[72]_i_4_n_0 ),
        .I2(s[1]),
        .I3(\x_reg[44]_i_3_n_0 ),
        .I4(s[2]),
        .I5(s[0]),
        .O(\x_reg[58]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[58]_i_4 
       (.I0(s[40]),
        .I1(s[41]),
        .I2(\x_reg[58]_i_6_n_0 ),
        .I3(s[43]),
        .I4(\x_reg[3]_i_2_n_0 ),
        .O(\x_reg[58]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[58]_i_5 
       (.I0(\x_reg[5]_i_2_n_0 ),
        .I1(\x_reg[58]_i_7_n_0 ),
        .I2(s[32]),
        .I3(s[33]),
        .I4(s[35]),
        .I5(s[34]),
        .O(\x_reg[58]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[58]_i_6 
       (.I0(\x_reg[0]_i_3_n_0 ),
        .I1(\x_reg[68]_i_2_n_0 ),
        .I2(s[76]),
        .I3(s[75]),
        .I4(s[77]),
        .O(\x_reg[58]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[58]_i_7 
       (.I0(s[36]),
        .I1(s[37]),
        .I2(s[38]),
        .I3(s[39]),
        .O(\x_reg[58]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[59]_i_1 
       (.I0(a[59]),
        .I1(x_ranked_61),
        .I2(s[83]),
        .I3(s[82]),
        .I4(load),
        .O(\x_reg[59]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[5]_i_1 
       (.I0(a[5]),
        .I1(\x_reg[5]_i_2_n_0 ),
        .I2(\x_reg[13]_i_2_n_0 ),
        .I3(\x_reg[62]_i_2_n_0 ),
        .I4(load),
        .O(\x_reg[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[5]_i_2 
       (.I0(\x_reg[87]_i_2_n_0 ),
        .I1(s[57]),
        .I2(s[56]),
        .I3(s[59]),
        .I4(s[58]),
        .O(\x_reg[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[60]_i_1 
       (.I0(a[60]),
        .I1(s[40]),
        .I2(s[82]),
        .I3(\x_reg[62]_i_2_n_0 ),
        .I4(\x_reg[60]_i_2_n_0 ),
        .I5(load),
        .O(\x_reg[60]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[60]_i_2 
       (.I0(\x_reg[58]_i_3_n_0 ),
        .I1(\x_reg[65]_i_2_n_0 ),
        .I2(s[80]),
        .I3(s[78]),
        .I4(s[79]),
        .I5(s[81]),
        .O(\x_reg[60]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[61]_i_1 
       (.I0(a[61]),
        .I1(x_ranked_61),
        .I2(load),
        .O(\x_reg[61]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[61]_i_2 
       (.I0(\x_reg[71]_i_2_n_0 ),
        .I1(\x_reg[65]_i_2_n_0 ),
        .I2(s[80]),
        .I3(s[78]),
        .I4(s[79]),
        .I5(s[81]),
        .O(x_ranked_61));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[62]_i_1 
       (.I0(a[62]),
        .I1(\x_reg[65]_i_2_n_0 ),
        .I2(s[41]),
        .I3(\x_reg[62]_i_2_n_0 ),
        .I4(\x_reg[62]_i_3_n_0 ),
        .I5(load),
        .O(\x_reg[62]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[62]_i_2 
       (.I0(s[47]),
        .I1(s[46]),
        .I2(s[44]),
        .I3(s[45]),
        .I4(s[42]),
        .I5(s[43]),
        .O(\x_reg[62]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[62]_i_3 
       (.I0(\x_reg[58]_i_3_n_0 ),
        .I1(s[80]),
        .I2(s[78]),
        .I3(s[79]),
        .O(\x_reg[62]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[63]_i_1 
       (.I0(a[63]),
        .I1(s[78]),
        .I2(s[79]),
        .I3(\x_reg[65]_i_2_n_0 ),
        .I4(\x_reg[71]_i_2_n_0 ),
        .I5(load),
        .O(\x_reg[63]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[64]_i_1 
       (.I0(a[64]),
        .I1(s[38]),
        .I2(s[78]),
        .I3(\x_reg[70]_i_4_n_0 ),
        .I4(\x_reg[64]_i_2_n_0 ),
        .I5(load),
        .O(\x_reg[64]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[64]_i_2 
       (.I0(\x_reg[68]_i_2_n_0 ),
        .I1(s[76]),
        .I2(s[75]),
        .I3(s[77]),
        .I4(s[36]),
        .I5(s[37]),
        .O(\x_reg[64]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[65]_i_1 
       (.I0(a[65]),
        .I1(\x_reg[71]_i_2_n_0 ),
        .I2(\x_reg[65]_i_2_n_0 ),
        .I3(load),
        .O(\x_reg[65]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[65]_i_2 
       (.I0(s[77]),
        .I1(s[75]),
        .I2(s[76]),
        .I3(\x_reg[68]_i_2_n_0 ),
        .O(\x_reg[65]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[66]_i_1 
       (.I0(a[66]),
        .I1(\x_reg[66]_i_2_n_0 ),
        .I2(s[39]),
        .I3(\x_reg[70]_i_4_n_0 ),
        .I4(\x_reg[66]_i_3_n_0 ),
        .I5(load),
        .O(\x_reg[66]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[66]_i_2 
       (.I0(s[37]),
        .I1(s[36]),
        .O(\x_reg[66]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[66]_i_3 
       (.I0(s[76]),
        .I1(s[75]),
        .I2(s[71]),
        .I3(s[72]),
        .I4(s[74]),
        .I5(s[73]),
        .O(\x_reg[66]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[67]_i_1 
       (.I0(a[67]),
        .I1(s[75]),
        .I2(\x_reg[68]_i_2_n_0 ),
        .I3(\x_reg[71]_i_2_n_0 ),
        .I4(load),
        .O(\x_reg[67]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[68]_i_1 
       (.I0(a[68]),
        .I1(s[36]),
        .I2(\x_reg[70]_i_2_n_0 ),
        .I3(\x_reg[68]_i_2_n_0 ),
        .I4(\x_reg[70]_i_4_n_0 ),
        .I5(load),
        .O(\x_reg[68]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[68]_i_2 
       (.I0(s[73]),
        .I1(s[74]),
        .I2(s[72]),
        .I3(s[71]),
        .O(\x_reg[68]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[69]_i_1 
       (.I0(a[69]),
        .I1(s[73]),
        .I2(s[71]),
        .I3(s[72]),
        .I4(\x_reg[71]_i_2_n_0 ),
        .I5(load),
        .O(\x_reg[69]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[6]_i_1 
       (.I0(a[6]),
        .I1(\x_reg[62]_i_2_n_0 ),
        .I2(\x_reg[10]_i_3_n_0 ),
        .I3(\x_reg[6]_i_2_n_0 ),
        .I4(load),
        .O(\x_reg[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[6]_i_2 
       (.I0(s[66]),
        .I1(s[65]),
        .I2(\x_reg[5]_i_2_n_0 ),
        .I3(s[41]),
        .I4(s[67]),
        .O(\x_reg[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[70]_i_1 
       (.I0(a[70]),
        .I1(s[37]),
        .I2(\x_reg[70]_i_2_n_0 ),
        .I3(\x_reg[70]_i_3_n_0 ),
        .I4(\x_reg[70]_i_4_n_0 ),
        .I5(load),
        .O(\x_reg[70]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[70]_i_2 
       (.I0(s[39]),
        .I1(s[38]),
        .O(\x_reg[70]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[70]_i_3 
       (.I0(s[71]),
        .I1(s[72]),
        .O(\x_reg[70]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[70]_i_4 
       (.I0(s[32]),
        .I1(s[33]),
        .I2(s[35]),
        .I3(s[34]),
        .I4(\x_reg[10]_i_2_n_0 ),
        .I5(\x_reg[72]_i_3_n_0 ),
        .O(\x_reg[70]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[71]_i_1 
       (.I0(a[71]),
        .I1(\x_reg[71]_i_2_n_0 ),
        .I2(s[71]),
        .I3(load),
        .O(\x_reg[71]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[71]_i_2 
       (.I0(\x_reg[72]_i_4_n_0 ),
        .I1(s[1]),
        .I2(\x_reg[44]_i_3_n_0 ),
        .I3(s[2]),
        .I4(s[0]),
        .I5(\x_reg[82]_i_3_n_0 ),
        .O(\x_reg[71]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[72]_i_1 
       (.I0(a[72]),
        .I1(s[34]),
        .I2(\x_reg[72]_i_2_n_0 ),
        .I3(\x_reg[72]_i_3_n_0 ),
        .I4(\x_reg[74]_i_4_n_0 ),
        .I5(load),
        .O(\x_reg[72]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[72]_i_2 
       (.I0(s[33]),
        .I1(s[32]),
        .O(\x_reg[72]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[72]_i_3 
       (.I0(s[0]),
        .I1(s[2]),
        .I2(\x_reg[44]_i_3_n_0 ),
        .I3(s[1]),
        .I4(\x_reg[72]_i_4_n_0 ),
        .O(\x_reg[72]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[72]_i_4 
       (.I0(\x_reg[77]_i_2_n_0 ),
        .I1(\x_reg[74]_i_3_n_0 ),
        .I2(s[70]),
        .I3(s[69]),
        .I4(\x_reg[21]_i_3_n_0 ),
        .I5(\x_reg[86]_i_2_n_0 ),
        .O(\x_reg[72]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[73]_i_1 
       (.I0(a[73]),
        .I1(s[69]),
        .I2(\x_reg[74]_i_3_n_0 ),
        .I3(\x_reg[77]_i_2_n_0 ),
        .I4(x_ranked_83),
        .I5(load),
        .O(\x_reg[73]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[74]_i_1 
       (.I0(a[74]),
        .I1(\x_reg[74]_i_2_n_0 ),
        .I2(\x_reg[78]_i_3_n_0 ),
        .I3(\x_reg[74]_i_3_n_0 ),
        .I4(\x_reg[74]_i_4_n_0 ),
        .I5(load),
        .O(\x_reg[74]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[74]_i_2 
       (.I0(s[32]),
        .I1(s[33]),
        .I2(s[35]),
        .O(\x_reg[74]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[74]_i_3 
       (.I0(s[68]),
        .I1(s[67]),
        .I2(s[65]),
        .I3(s[66]),
        .O(\x_reg[74]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[74]_i_4 
       (.I0(\x_reg[10]_i_2_n_0 ),
        .I1(s[39]),
        .I2(s[38]),
        .I3(s[37]),
        .I4(s[36]),
        .O(\x_reg[74]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[75]_i_1 
       (.I0(a[75]),
        .I1(s[67]),
        .I2(\x_reg[76]_i_2_n_0 ),
        .I3(\x_reg[77]_i_2_n_0 ),
        .I4(x_ranked_83),
        .I5(load),
        .O(\x_reg[75]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[76]_i_1 
       (.I0(a[76]),
        .I1(s[32]),
        .I2(\x_reg[76]_i_2_n_0 ),
        .I3(\x_reg[78]_i_2_n_0 ),
        .I4(\x_reg[78]_i_3_n_0 ),
        .I5(load),
        .O(\x_reg[76]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[76]_i_2 
       (.I0(s[66]),
        .I1(s[65]),
        .O(\x_reg[76]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[77]_i_1 
       (.I0(a[77]),
        .I1(\x_reg[77]_i_2_n_0 ),
        .I2(x_ranked_83),
        .I3(s[65]),
        .I4(load),
        .O(\x_reg[77]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[77]_i_2 
       (.I0(s[64]),
        .I1(s[63]),
        .I2(s[62]),
        .I3(s[60]),
        .I4(s[61]),
        .O(\x_reg[77]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[78]_i_1 
       (.I0(a[78]),
        .I1(s[33]),
        .I2(\x_reg[78]_i_2_n_0 ),
        .I3(\x_reg[78]_i_3_n_0 ),
        .I4(load),
        .O(\x_reg[78]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[78]_i_2 
       (.I0(\x_reg[74]_i_4_n_0 ),
        .I1(s[35]),
        .I2(s[34]),
        .O(\x_reg[78]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[78]_i_3 
       (.I0(\x_reg[86]_i_2_n_0 ),
        .I1(\x_reg[21]_i_3_n_0 ),
        .I2(\x_reg[82]_i_2_n_0 ),
        .I3(s[0]),
        .I4(\x_reg[77]_i_2_n_0 ),
        .O(\x_reg[78]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[79]_i_1 
       (.I0(a[79]),
        .I1(x_ranked_83),
        .I2(s[62]),
        .I3(s[60]),
        .I4(s[61]),
        .I5(load),
        .O(\x_reg[79]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[7]_i_1 
       (.I0(a[7]),
        .I1(\x_reg[13]_i_2_n_0 ),
        .I2(\x_reg[10]_i_2_n_0 ),
        .I3(load),
        .O(\x_reg[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[80]_i_1 
       (.I0(a[80]),
        .I1(\x_reg[82]_i_3_n_0 ),
        .I2(\x_reg[80]_i_2_n_0 ),
        .I3(\x_reg[80]_i_3_n_0 ),
        .I4(\x_reg[86]_i_2_n_0 ),
        .I5(load),
        .O(\x_reg[80]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[80]_i_2 
       (.I0(\x_reg[16]_i_2_n_0 ),
        .I1(s[29]),
        .I2(s[28]),
        .I3(s[30]),
        .I4(s[95]),
        .O(\x_reg[80]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[80]_i_3 
       (.I0(s[1]),
        .I1(\x_reg[44]_i_3_n_0 ),
        .I2(s[2]),
        .I3(s[0]),
        .O(\x_reg[80]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[81]_i_1 
       (.I0(a[81]),
        .I1(x_ranked_83),
        .I2(s[61]),
        .I3(s[60]),
        .I4(load),
        .O(\x_reg[81]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[82]_i_1 
       (.I0(a[82]),
        .I1(\x_reg[82]_i_2_n_0 ),
        .I2(s[0]),
        .I3(\x_reg[82]_i_3_n_0 ),
        .I4(\x_reg[82]_i_4_n_0 ),
        .I5(load),
        .O(\x_reg[82]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[82]_i_2 
       (.I0(s[2]),
        .I1(\x_reg[44]_i_3_n_0 ),
        .I2(s[1]),
        .O(\x_reg[82]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \x_reg[82]_i_3 
       (.I0(\x_reg[95]_i_4_n_0 ),
        .I1(\x_reg[5]_i_2_n_0 ),
        .O(\x_reg[82]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[82]_i_4 
       (.I0(s[29]),
        .I1(s[28]),
        .I2(\x_reg[86]_i_2_n_0 ),
        .I3(s[60]),
        .I4(s[31]),
        .O(\x_reg[82]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[83]_i_1 
       (.I0(a[83]),
        .I1(x_ranked_83),
        .I2(load),
        .O(\x_reg[83]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[83]_i_2 
       (.I0(\x_reg[86]_i_2_n_0 ),
        .I1(\x_reg[21]_i_3_n_0 ),
        .I2(\x_reg[82]_i_2_n_0 ),
        .I3(s[0]),
        .I4(\x_reg[82]_i_3_n_0 ),
        .O(x_ranked_83));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[84]_i_1 
       (.I0(a[84]),
        .I1(\x_reg[94]_i_2_n_0 ),
        .I2(\x_reg[84]_i_2_n_0 ),
        .I3(\x_reg[84]_i_3_n_0 ),
        .I4(load),
        .O(\x_reg[84]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[84]_i_2 
       (.I0(\x_reg[87]_i_2_n_0 ),
        .I1(s[56]),
        .I2(s[57]),
        .O(\x_reg[84]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[84]_i_3 
       (.I0(s[31]),
        .I1(s[30]),
        .I2(\x_reg[86]_i_2_n_0 ),
        .I3(s[28]),
        .I4(s[58]),
        .O(\x_reg[84]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[85]_i_1 
       (.I0(a[85]),
        .I1(s[57]),
        .I2(s[56]),
        .I3(\x_reg[87]_i_2_n_0 ),
        .I4(x_ranked_95),
        .I5(load),
        .O(\x_reg[85]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[86]_i_1 
       (.I0(a[86]),
        .I1(\x_reg[86]_i_2_n_0 ),
        .I2(\x_reg[94]_i_2_n_0 ),
        .I3(\x_reg[86]_i_3_n_0 ),
        .I4(load),
        .O(\x_reg[86]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[86]_i_2 
       (.I0(s[24]),
        .I1(s[25]),
        .I2(s[26]),
        .I3(s[27]),
        .O(\x_reg[86]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[86]_i_3 
       (.I0(\x_reg[87]_i_2_n_0 ),
        .I1(s[31]),
        .I2(s[30]),
        .I3(s[29]),
        .I4(s[56]),
        .O(\x_reg[86]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[87]_i_1 
       (.I0(a[87]),
        .I1(x_ranked_95),
        .I2(\x_reg[87]_i_2_n_0 ),
        .I3(load),
        .O(\x_reg[87]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[87]_i_2 
       (.I0(s[52]),
        .I1(s[53]),
        .I2(s[54]),
        .I3(s[55]),
        .I4(\x_reg[91]_i_2_n_0 ),
        .O(\x_reg[87]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[88]_i_1 
       (.I0(a[88]),
        .I1(\x_reg[94]_i_2_n_0 ),
        .I2(\x_reg[88]_i_2_n_0 ),
        .I3(\x_reg[88]_i_3_n_0 ),
        .I4(load),
        .O(\x_reg[88]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[88]_i_2 
       (.I0(s[50]),
        .I1(s[49]),
        .I2(s[51]),
        .I3(s[48]),
        .I4(s[53]),
        .I5(s[52]),
        .O(\x_reg[88]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[88]_i_3 
       (.I0(\x_reg[21]_i_3_n_0 ),
        .I1(s[25]),
        .I2(s[24]),
        .I3(s[26]),
        .I4(s[54]),
        .O(\x_reg[88]_i_3_n_0 ));
  (* \PinAttr:I2:HOLD_DETOUR  = "180" *) 
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[89]_i_1 
       (.I0(a[89]),
        .I1(s[52]),
        .I2(s[53]),
        .I3(\x_reg[91]_i_2_n_0 ),
        .I4(x_ranked_95),
        .I5(load),
        .O(\x_reg[89]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[8]_i_1 
       (.I0(a[8]),
        .I1(x_ranked_8),
        .I2(load),
        .O(\x_reg[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[8]_i_2 
       (.I0(s[39]),
        .I1(s[68]),
        .I2(\x_reg[10]_i_3_n_0 ),
        .I3(s[66]),
        .I4(s[65]),
        .I5(\x_reg[10]_i_2_n_0 ),
        .O(x_ranked_8));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[90]_i_1 
       (.I0(a[90]),
        .I1(s[25]),
        .I2(s[24]),
        .I3(\x_reg[94]_i_2_n_0 ),
        .I4(\x_reg[90]_i_2_n_0 ),
        .I5(load),
        .O(\x_reg[90]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[90]_i_2 
       (.I0(\x_reg[91]_i_2_n_0 ),
        .I1(\x_reg[21]_i_3_n_0 ),
        .I2(s[27]),
        .I3(s[52]),
        .O(\x_reg[90]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[91]_i_1 
       (.I0(a[91]),
        .I1(x_ranked_95),
        .I2(\x_reg[91]_i_2_n_0 ),
        .I3(load),
        .O(\x_reg[91]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[91]_i_2 
       (.I0(s[48]),
        .I1(s[51]),
        .I2(s[49]),
        .I3(s[50]),
        .O(\x_reg[91]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[92]_i_1 
       (.I0(a[92]),
        .I1(\x_reg[92]_i_2_n_0 ),
        .I2(s[50]),
        .I3(s[49]),
        .I4(\x_reg[94]_i_2_n_0 ),
        .I5(load),
        .O(\x_reg[92]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[92]_i_2 
       (.I0(s[27]),
        .I1(s[26]),
        .I2(\x_reg[21]_i_3_n_0 ),
        .I3(s[24]),
        .I4(s[48]),
        .O(\x_reg[92]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAC33C)) 
    \x_reg[93]_i_1 
       (.I0(a[93]),
        .I1(s[49]),
        .I2(s[48]),
        .I3(x_ranked_95),
        .I4(load),
        .O(\x_reg[93]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[94]_i_1 
       (.I0(a[94]),
        .I1(s[25]),
        .I2(s[48]),
        .I3(\x_reg[94]_i_2_n_0 ),
        .I4(\x_reg[94]_i_3_n_0 ),
        .I5(load),
        .O(\x_reg[94]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \x_reg[94]_i_2 
       (.I0(s[0]),
        .I1(\x_reg[82]_i_2_n_0 ),
        .I2(\x_reg[95]_i_4_n_0 ),
        .O(\x_reg[94]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[94]_i_3 
       (.I0(s[31]),
        .I1(s[30]),
        .I2(s[29]),
        .I3(s[28]),
        .I4(s[26]),
        .I5(s[27]),
        .O(\x_reg[94]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \x_reg[95]_i_1 
       (.I0(en),
        .I1(load),
        .O(\x_reg[95]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[95]_i_2 
       (.I0(a[95]),
        .I1(x_ranked_95),
        .I2(load),
        .O(\x_reg[95]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h96696996)) 
    \x_reg[95]_i_3 
       (.I0(\x_reg[86]_i_2_n_0 ),
        .I1(\x_reg[21]_i_3_n_0 ),
        .I2(\x_reg[82]_i_2_n_0 ),
        .I3(s[0]),
        .I4(\x_reg[95]_i_4_n_0 ),
        .O(x_ranked_95));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \x_reg[95]_i_4 
       (.I0(s[36]),
        .I1(s[37]),
        .I2(\x_reg[70]_i_2_n_0 ),
        .I3(\x_reg[95]_i_5_n_0 ),
        .I4(\x_reg[3]_i_2_n_0 ),
        .I5(\x_reg[47]_i_4_n_0 ),
        .O(\x_reg[95]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \x_reg[95]_i_5 
       (.I0(s[32]),
        .I1(s[33]),
        .I2(s[35]),
        .I3(s[34]),
        .O(\x_reg[95]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAA3CC3C33C)) 
    \x_reg[9]_i_1 
       (.I0(a[9]),
        .I1(s[39]),
        .I2(s[38]),
        .I3(\x_reg[10]_i_2_n_0 ),
        .I4(\x_reg[13]_i_2_n_0 ),
        .I5(load),
        .O(\x_reg[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[0] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[0]_i_1_n_0 ),
        .Q(s[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[10] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[10]_i_1_n_0 ),
        .Q(s[10]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[11] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[11]_i_1_n_0 ),
        .Q(s[11]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[12] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[12]_i_1_n_0 ),
        .Q(s[12]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[13] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[13]_i_1_n_0 ),
        .Q(s[13]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[14] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[14]_i_1_n_0 ),
        .Q(s[14]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[15] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[15]_i_1_n_0 ),
        .Q(s[15]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[16] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[16]_i_1_n_0 ),
        .Q(s[16]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[17] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[17]_i_1_n_0 ),
        .Q(s[17]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[18] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[18]_i_1_n_0 ),
        .Q(s[18]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[19] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[19]_i_1_n_0 ),
        .Q(s[19]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[1] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[1]_i_1_n_0 ),
        .Q(s[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[20] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[20]_i_1_n_0 ),
        .Q(s[20]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[21] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[21]_i_1_n_0 ),
        .Q(s[21]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[22] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[22]_i_1_n_0 ),
        .Q(s[22]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[23] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[23]_i_1_n_0 ),
        .Q(s[23]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[24] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[24]_i_1_n_0 ),
        .Q(s[24]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[25] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[25]_i_1_n_0 ),
        .Q(s[25]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[26] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[26]_i_1_n_0 ),
        .Q(s[26]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[27] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[27]_i_1_n_0 ),
        .Q(s[27]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[28] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[28]_i_1_n_0 ),
        .Q(s[28]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[29] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[29]_i_1_n_0 ),
        .Q(s[29]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[2] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[2]_i_1_n_0 ),
        .Q(s[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[30] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[30]_i_1_n_0 ),
        .Q(s[30]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[31] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[31]_i_1_n_0 ),
        .Q(s[31]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[32] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[32]_i_1_n_0 ),
        .Q(s[32]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[33] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[33]_i_1_n_0 ),
        .Q(s[33]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[34] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[34]_i_1_n_0 ),
        .Q(s[34]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[35] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[35]_i_1_n_0 ),
        .Q(s[35]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[36] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[36]_i_1_n_0 ),
        .Q(s[36]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[37] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[37]_i_1_n_0 ),
        .Q(s[37]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[38] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[38]_i_1_n_0 ),
        .Q(s[38]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[39] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[39]_i_1_n_0 ),
        .Q(s[39]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[3] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[3]_i_1_n_0 ),
        .Q(s[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[40] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[40]_i_1_n_0 ),
        .Q(s[40]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[41] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[41]_i_1_n_0 ),
        .Q(s[41]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[42] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[42]_i_1_n_0 ),
        .Q(s[42]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[43] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[43]_i_1_n_0 ),
        .Q(s[43]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[44] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[44]_i_1_n_0 ),
        .Q(s[44]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[45] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[45]_i_1_n_0 ),
        .Q(s[45]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[46] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[46]_i_1_n_0 ),
        .Q(s[46]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[47] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[47]_i_1_n_0 ),
        .Q(s[47]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[48] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[48]_i_1_n_0 ),
        .Q(s[48]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[49] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[49]_i_1_n_0 ),
        .Q(s[49]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[4] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[4]_i_1_n_0 ),
        .Q(s[4]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[50] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[50]_i_1_n_0 ),
        .Q(s[50]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[51] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[51]_i_1_n_0 ),
        .Q(s[51]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[52] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[52]_i_1_n_0 ),
        .Q(s[52]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[53] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[53]_i_1_n_0 ),
        .Q(s[53]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[54] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[54]_i_1_n_0 ),
        .Q(s[54]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[55] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[55]_i_1_n_0 ),
        .Q(s[55]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[56] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[56]_i_1_n_0 ),
        .Q(s[56]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[57] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[57]_i_1_n_0 ),
        .Q(s[57]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[58] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[58]_i_1_n_0 ),
        .Q(s[58]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[59] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[59]_i_1_n_0 ),
        .Q(s[59]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[5] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[5]_i_1_n_0 ),
        .Q(s[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[60] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[60]_i_1_n_0 ),
        .Q(s[60]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[61] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[61]_i_1_n_0 ),
        .Q(s[61]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[62] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[62]_i_1_n_0 ),
        .Q(s[62]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[63] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[63]_i_1_n_0 ),
        .Q(s[63]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[64] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[64]_i_1_n_0 ),
        .Q(s[64]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[65] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[65]_i_1_n_0 ),
        .Q(s[65]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[66] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[66]_i_1_n_0 ),
        .Q(s[66]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[67] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[67]_i_1_n_0 ),
        .Q(s[67]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[68] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[68]_i_1_n_0 ),
        .Q(s[68]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[69] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[69]_i_1_n_0 ),
        .Q(s[69]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[6] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[6]_i_1_n_0 ),
        .Q(s[6]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[70] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[70]_i_1_n_0 ),
        .Q(s[70]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[71] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[71]_i_1_n_0 ),
        .Q(s[71]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[72] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[72]_i_1_n_0 ),
        .Q(s[72]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[73] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[73]_i_1_n_0 ),
        .Q(s[73]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[74] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[74]_i_1_n_0 ),
        .Q(s[74]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[75] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[75]_i_1_n_0 ),
        .Q(s[75]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[76] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[76]_i_1_n_0 ),
        .Q(s[76]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[77] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[77]_i_1_n_0 ),
        .Q(s[77]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[78] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[78]_i_1_n_0 ),
        .Q(s[78]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[79] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[79]_i_1_n_0 ),
        .Q(s[79]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[7] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[7]_i_1_n_0 ),
        .Q(s[7]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[80] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[80]_i_1_n_0 ),
        .Q(s[80]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[81] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[81]_i_1_n_0 ),
        .Q(s[81]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[82] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[82]_i_1_n_0 ),
        .Q(s[82]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[83] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[83]_i_1_n_0 ),
        .Q(s[83]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[84] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[84]_i_1_n_0 ),
        .Q(s[84]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[85] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[85]_i_1_n_0 ),
        .Q(s[85]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[86] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[86]_i_1_n_0 ),
        .Q(s[86]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[87] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[87]_i_1_n_0 ),
        .Q(s[87]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[88] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[88]_i_1_n_0 ),
        .Q(s[88]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[89] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[89]_i_1_n_0 ),
        .Q(s[89]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[8] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[8]_i_1_n_0 ),
        .Q(s[8]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[90] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[90]_i_1_n_0 ),
        .Q(s[90]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[91] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[91]_i_1_n_0 ),
        .Q(s[91]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[92] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[92]_i_1_n_0 ),
        .Q(s[92]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[93] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[93]_i_1_n_0 ),
        .Q(s[93]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[94] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[94]_i_1_n_0 ),
        .Q(s[94]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[95] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[95]_i_2_n_0 ),
        .Q(s[95]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg_reg[9] 
       (.C(clk),
        .CE(\x_reg[95]_i_1_n_0 ),
        .D(\x_reg[9]_i_1_n_0 ),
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
