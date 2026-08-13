// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Thu Aug 13 12:38:44 2026
// Host        : arthur-Precision-5820-Tower-X-Series running 64-bit Ubuntu 22.04.5 LTS
// Command     : write_verilog -force -mode timesim -rename_top xormap_post -sdf_anno true -sdf_file
//               /home/arthur/xormapverilog/results/vivado/k96_nlctr_lut6/post_timesim.sdf
//               /home/arthur/xormapverilog/results/vivado/k96_nlctr_lut6/post_timesim.v
// Design      : Ben_xormap_96_nlctr
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7z007sclg225-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* ECO_CHECKSUM = "a5a4cfeb" *) 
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

  wire I0;
  wire I1;
  wire I2;
  wire I3;
  wire I4;
  wire I5;
  wire I5102_out;
  wire I5106_out;
  wire I5110_out;
  wire I5114_out;
  wire I5118_out;
  wire I5122_out;
  wire I5126_out;
  wire I5130_out;
  wire I5134_out;
  wire I5138_out;
  wire I5142_out;
  wire I5146_out;
  wire I5150_out;
  wire I5154_out;
  wire I5158_out;
  wire I5162_out;
  wire I5166_out;
  wire I5170_out;
  wire I5174_out;
  wire I5178_out;
  wire I5182_out;
  wire I5186_out;
  wire I5190_out;
  wire I5193_out;
  wire I5196_out;
  wire I5199_out;
  wire I5202_out;
  wire I5205_out;
  wire I5208_out;
  wire I5211_out;
  wire I5214_out;
  wire I5216_out;
  wire I5218_out;
  wire I5221_out;
  wire I5223_out;
  wire I5225_out;
  wire I5226_out;
  wire I5227_out;
  wire I5228_out;
  wire I5229_out;
  wire I5230_out;
  wire I5231_out;
  wire I5232_out;
  wire I5233_out;
  wire I5234_out;
  wire I5235_out;
  wire I5236_out;
  wire I5237_out;
  wire I5238_out;
  wire I5239_out;
  wire I5240_out;
  wire I5241_out;
  wire I5242_out;
  wire I5243_out;
  wire I5244_out;
  wire I5245_out;
  wire I5246_out;
  wire I5247_out;
  wire I5248_out;
  wire I5249_out;
  wire I5250_out;
  wire I5251_out;
  wire I5252_out;
  wire I5253_out;
  wire I5254_out;
  wire I5255_out;
  wire I5256_out;
  wire I5257_out;
  wire I5258_out;
  wire I5259_out;
  wire I5260_out;
  wire I5261_out;
  wire I530_out;
  wire I534_out;
  wire I538_out;
  wire I542_out;
  wire I546_out;
  wire I550_out;
  wire I554_out;
  wire I558_out;
  wire I562_out;
  wire I566_out;
  wire I570_out;
  wire I574_out;
  wire I578_out;
  wire I582_out;
  wire I586_out;
  wire I590_out;
  wire I594_out;
  wire I598_out;
  wire [95:0]a;
  wire clk;
  wire [0:0]counter_next;
  wire \counter_reg[63]_i_1_n_0 ;
  wire \counter_reg_reg_n_0_[0] ;
  wire en;
  wire load;
  wire nl1_lut_0_i_10_n_0;
  wire nl1_lut_0_i_11_n_0;
  wire nl1_lut_0_i_12_n_0;
  wire nl1_lut_0_i_13_n_0;
  wire nl1_lut_0_i_14_n_0;
  wire nl1_lut_0_i_15_n_0;
  wire nl1_lut_0_i_16_n_0;
  wire nl1_lut_0_i_17_n_0;
  wire nl1_lut_0_i_18_n_0;
  wire nl1_lut_0_i_19_n_0;
  wire nl1_lut_0_i_20_n_0;
  wire nl1_lut_0_i_21_n_0;
  wire nl1_lut_0_i_22_n_0;
  wire nl1_lut_0_i_7_n_0;
  wire nl1_lut_0_i_8_n_0;
  wire nl1_lut_0_i_9_n_0;
  wire nl1_lut_11_i_2_n_0;
  wire nl1_lut_13_i_2_n_0;
  wire nl1_lut_13_i_3_n_0;
  wire nl1_lut_15_i_2_n_0;
  wire nl1_lut_15_i_3_n_0;
  wire nl1_lut_17_i_2_n_0;
  wire nl1_lut_17_i_3_n_0;
  wire nl1_lut_18_i_2_n_0;
  wire nl1_lut_19_i_2_n_0;
  wire nl1_lut_1_i_2_n_0;
  wire nl1_lut_21_i_2_n_0;
  wire nl1_lut_21_i_3_n_0;
  wire nl1_lut_21_i_4_n_0;
  wire nl1_lut_21_i_5_n_0;
  wire nl1_lut_23_i_2_n_0;
  wire nl1_lut_24_i_2_n_0;
  wire nl1_lut_25_i_2_n_0;
  wire nl1_lut_25_i_3_n_0;
  wire nl1_lut_27_i_2_n_0;
  wire nl1_lut_28_i_2_n_0;
  wire nl1_lut_29_i_2_n_0;
  wire nl1_lut_29_i_3_n_0;
  wire nl1_lut_29_i_4_n_0;
  wire nl1_lut_29_i_5_n_0;
  wire nl1_lut_29_i_6_n_0;
  wire nl1_lut_31_i_2_n_0;
  wire nl1_lut_32_i_2_n_0;
  wire nl1_lut_33_i_2_n_0;
  wire nl1_lut_33_i_3_n_0;
  wire nl1_lut_34_i_2_n_0;
  wire nl1_lut_34_i_3_n_0;
  wire nl1_lut_35_i_2_n_0;
  wire nl1_lut_37_i_2_n_0;
  wire nl1_lut_37_i_3_n_0;
  wire nl1_lut_38_i_2_n_0;
  wire nl1_lut_39_i_2_n_0;
  wire nl1_lut_3_i_2_n_0;
  wire nl1_lut_40_i_2_n_0;
  wire nl1_lut_40_i_3_n_0;
  wire nl1_lut_41_i_2_n_0;
  wire nl1_lut_42_i_2_n_0;
  wire nl1_lut_43_i_2_n_0;
  wire nl1_lut_43_i_3_n_0;
  wire nl1_lut_44_i_2_n_0;
  wire nl1_lut_44_i_3_n_0;
  wire nl1_lut_45_i_2_n_0;
  wire nl1_lut_45_i_3_n_0;
  wire nl1_lut_45_i_4_n_0;
  wire nl1_lut_45_i_5_n_0;
  wire nl1_lut_45_i_6_n_0;
  wire nl1_lut_46_i_2_n_0;
  wire nl1_lut_46_i_3_n_0;
  wire nl1_lut_47_i_2_n_0;
  wire nl1_lut_47_i_3_n_0;
  wire nl1_lut_52_i_2_n_0;
  wire nl1_lut_52_i_3_n_0;
  wire nl1_lut_53_i_2_n_0;
  wire nl1_lut_53_i_3_n_0;
  wire nl1_lut_57_i_2_n_0;
  wire nl1_lut_57_i_3_n_0;
  wire nl1_lut_5_i_2_n_0;
  wire nl1_lut_5_i_3_n_0;
  wire nl1_lut_5_i_4_n_0;
  wire nl1_lut_5_i_5_n_0;
  wire nl1_lut_61_i_2_n_0;
  wire nl1_lut_61_i_3_n_0;
  wire nl1_lut_61_i_4_n_0;
  wire nl1_lut_61_i_5_n_0;
  wire nl1_lut_62_i_2_n_0;
  wire nl1_lut_65_i_2_n_0;
  wire nl1_lut_67_i_2_n_0;
  wire nl1_lut_69_i_2_n_0;
  wire nl1_lut_77_i_2_n_0;
  wire nl1_lut_77_i_3_n_0;
  wire nl1_lut_7_i_2_n_0;
  wire nl1_lut_81_i_2_n_0;
  wire nl1_lut_81_i_3_n_0;
  wire nl1_lut_89_i_2_n_0;
  wire nl1_lut_89_i_3_n_0;
  wire nl1_lut_89_i_4_n_0;
  wire nl1_lut_9_i_2_n_0;
  wire nl1_lut_9_i_3_n_0;
  wire p_0_in;
  wire p_0_in0_in;
  wire p_0_in103_in;
  wire p_0_in107_in;
  wire p_0_in111_in;
  wire p_0_in115_in;
  wire p_0_in119_in;
  wire p_0_in123_in;
  wire p_0_in127_in;
  wire p_0_in12_in;
  wire p_0_in131_in;
  wire p_0_in135_in;
  wire p_0_in139_in;
  wire p_0_in143_in;
  wire p_0_in147_in;
  wire p_0_in151_in;
  wire p_0_in155_in;
  wire p_0_in159_in;
  wire p_0_in15_in;
  wire p_0_in163_in;
  wire p_0_in167_in;
  wire p_0_in171_in;
  wire p_0_in175_in;
  wire p_0_in179_in;
  wire p_0_in183_in;
  wire p_0_in187_in;
  wire p_0_in18_in;
  wire p_0_in191_in;
  wire p_0_in194_in;
  wire p_0_in197_in;
  wire p_0_in200_in;
  wire p_0_in203_in;
  wire p_0_in206_in;
  wire p_0_in209_in;
  wire p_0_in212_in;
  wire p_0_in219_in;
  wire p_0_in21_in;
  wire p_0_in24_in;
  wire p_0_in27_in;
  wire p_0_in2_in;
  wire p_0_in31_in;
  wire p_0_in35_in;
  wire p_0_in39_in;
  wire p_0_in43_in;
  wire p_0_in47_in;
  wire p_0_in4_in;
  wire p_0_in51_in;
  wire p_0_in55_in;
  wire p_0_in59_in;
  wire p_0_in63_in;
  wire p_0_in67_in;
  wire p_0_in6_in;
  wire p_0_in71_in;
  wire p_0_in75_in;
  wire p_0_in79_in;
  wire p_0_in83_in;
  wire p_0_in87_in;
  wire p_0_in91_in;
  wire p_0_in95_in;
  wire p_0_in99_in;
  wire p_1_in;
  wire p_2_in;
  wire p_3_in;
  wire rst;
  wire [95:0]s;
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
  wire x_nl1_62;
  wire x_nl1_63;
  wire x_nl1_64;
  wire x_nl1_65;
  wire x_nl1_66;
  wire x_nl1_67;
  wire x_nl1_68;
  wire x_nl1_69;
  wire x_nl1_7;
  wire x_nl1_70;
  wire x_nl1_71;
  wire x_nl1_72;
  wire x_nl1_73;
  wire x_nl1_74;
  wire x_nl1_75;
  wire x_nl1_76;
  wire x_nl1_77;
  wire x_nl1_78;
  wire x_nl1_79;
  wire x_nl1_8;
  wire x_nl1_80;
  wire x_nl1_81;
  wire x_nl1_82;
  wire x_nl1_83;
  wire x_nl1_84;
  wire x_nl1_85;
  wire x_nl1_86;
  wire x_nl1_87;
  wire x_nl1_88;
  wire x_nl1_89;
  wire x_nl1_9;
  wire x_nl1_90;
  wire x_nl2_10;
  wire x_nl2_11;
  wire x_nl2_12;
  wire x_nl2_13;
  wire x_nl2_14;
  wire x_nl2_15;
  wire x_nl2_16;
  wire x_nl2_17;
  wire x_nl2_18;
  wire x_nl2_19;
  wire x_nl2_20;
  wire x_nl2_21;
  wire x_nl2_22;
  wire x_nl2_23;
  wire x_nl2_24;
  wire x_nl2_25;
  wire x_nl2_26;
  wire x_nl2_27;
  wire x_nl2_28;
  wire x_nl2_29;
  wire x_nl2_30;
  wire x_nl2_31;
  wire x_nl2_32;
  wire x_nl2_33;
  wire x_nl2_34;
  wire x_nl2_35;
  wire x_nl2_36;
  wire x_nl2_37;
  wire x_nl2_38;
  wire x_nl2_39;
  wire x_nl2_40;
  wire x_nl2_41;
  wire x_nl2_42;
  wire x_nl2_43;
  wire x_nl2_44;
  wire x_nl2_45;
  wire x_nl2_46;
  wire x_nl2_47;
  wire x_nl2_48;
  wire x_nl2_49;
  wire x_nl2_5;
  wire x_nl2_50;
  wire x_nl2_51;
  wire x_nl2_52;
  wire x_nl2_53;
  wire x_nl2_54;
  wire x_nl2_55;
  wire x_nl2_56;
  wire x_nl2_57;
  wire x_nl2_58;
  wire x_nl2_59;
  wire x_nl2_6;
  wire x_nl2_60;
  wire x_nl2_61;
  wire x_nl2_62;
  wire x_nl2_63;
  wire x_nl2_64;
  wire x_nl2_65;
  wire x_nl2_66;
  wire x_nl2_67;
  wire x_nl2_68;
  wire x_nl2_69;
  wire x_nl2_7;
  wire x_nl2_70;
  wire x_nl2_71;
  wire x_nl2_72;
  wire x_nl2_73;
  wire x_nl2_74;
  wire x_nl2_75;
  wire x_nl2_76;
  wire x_nl2_77;
  wire x_nl2_78;
  wire x_nl2_79;
  wire x_nl2_8;
  wire x_nl2_80;
  wire x_nl2_81;
  wire x_nl2_82;
  wire x_nl2_83;
  wire x_nl2_84;
  wire x_nl2_85;
  wire x_nl2_86;
  wire x_nl2_87;
  wire x_nl2_88;
  wire x_nl2_89;
  wire x_nl2_9;
  wire x_nl2_90;
  wire x_nl2_91;
  wire x_nl2_92;
  wire x_nl2_93;
  wire x_nl2_94;
  wire x_nl2_95;
  wire \x_reg[0]_i_1_n_0 ;
  wire \x_reg[10]_i_1_n_0 ;
  wire \x_reg[11]_i_1_n_0 ;
  wire \x_reg[12]_i_1_n_0 ;
  wire \x_reg[13]_i_1_n_0 ;
  wire \x_reg[14]_i_1_n_0 ;
  wire \x_reg[15]_i_1_n_0 ;
  wire \x_reg[16]_i_1_n_0 ;
  wire \x_reg[17]_i_1_n_0 ;
  wire \x_reg[18]_i_1_n_0 ;
  wire \x_reg[19]_i_1_n_0 ;
  wire \x_reg[1]_i_1_n_0 ;
  wire \x_reg[20]_i_1_n_0 ;
  wire \x_reg[21]_i_1_n_0 ;
  wire \x_reg[22]_i_1_n_0 ;
  wire \x_reg[23]_i_1_n_0 ;
  wire \x_reg[24]_i_1_n_0 ;
  wire \x_reg[25]_i_1_n_0 ;
  wire \x_reg[26]_i_1_n_0 ;
  wire \x_reg[27]_i_1_n_0 ;
  wire \x_reg[28]_i_1_n_0 ;
  wire \x_reg[29]_i_1_n_0 ;
  wire \x_reg[2]_i_1_n_0 ;
  wire \x_reg[30]_i_1_n_0 ;
  wire \x_reg[31]_i_1_n_0 ;
  wire \x_reg[32]_i_1_n_0 ;
  wire \x_reg[33]_i_1_n_0 ;
  wire \x_reg[34]_i_1_n_0 ;
  wire \x_reg[35]_i_1_n_0 ;
  wire \x_reg[36]_i_1_n_0 ;
  wire \x_reg[37]_i_1_n_0 ;
  wire \x_reg[38]_i_1_n_0 ;
  wire \x_reg[39]_i_1_n_0 ;
  wire \x_reg[3]_i_1_n_0 ;
  wire \x_reg[40]_i_1_n_0 ;
  wire \x_reg[41]_i_1_n_0 ;
  wire \x_reg[42]_i_1_n_0 ;
  wire \x_reg[43]_i_1_n_0 ;
  wire \x_reg[44]_i_1_n_0 ;
  wire \x_reg[45]_i_1_n_0 ;
  wire \x_reg[46]_i_1_n_0 ;
  wire \x_reg[47]_i_1_n_0 ;
  wire \x_reg[48]_i_1_n_0 ;
  wire \x_reg[49]_i_1_n_0 ;
  wire \x_reg[4]_i_1_n_0 ;
  wire \x_reg[50]_i_1_n_0 ;
  wire \x_reg[51]_i_1_n_0 ;
  wire \x_reg[52]_i_1_n_0 ;
  wire \x_reg[53]_i_1_n_0 ;
  wire \x_reg[54]_i_1_n_0 ;
  wire \x_reg[55]_i_1_n_0 ;
  wire \x_reg[56]_i_1_n_0 ;
  wire \x_reg[57]_i_1_n_0 ;
  wire \x_reg[58]_i_1_n_0 ;
  wire \x_reg[59]_i_1_n_0 ;
  wire \x_reg[5]_i_1_n_0 ;
  wire \x_reg[60]_i_1_n_0 ;
  wire \x_reg[61]_i_1_n_0 ;
  wire \x_reg[62]_i_1_n_0 ;
  wire \x_reg[63]_i_1_n_0 ;
  wire \x_reg[64]_i_1_n_0 ;
  wire \x_reg[65]_i_1_n_0 ;
  wire \x_reg[66]_i_1_n_0 ;
  wire \x_reg[67]_i_1_n_0 ;
  wire \x_reg[68]_i_1_n_0 ;
  wire \x_reg[69]_i_1_n_0 ;
  wire \x_reg[6]_i_1_n_0 ;
  wire \x_reg[70]_i_1_n_0 ;
  wire \x_reg[71]_i_1_n_0 ;
  wire \x_reg[72]_i_1_n_0 ;
  wire \x_reg[73]_i_1_n_0 ;
  wire \x_reg[74]_i_1_n_0 ;
  wire \x_reg[75]_i_1_n_0 ;
  wire \x_reg[76]_i_1_n_0 ;
  wire \x_reg[77]_i_1_n_0 ;
  wire \x_reg[78]_i_1_n_0 ;
  wire \x_reg[79]_i_1_n_0 ;
  wire \x_reg[7]_i_1_n_0 ;
  wire \x_reg[80]_i_1_n_0 ;
  wire \x_reg[81]_i_1_n_0 ;
  wire \x_reg[82]_i_1_n_0 ;
  wire \x_reg[83]_i_1_n_0 ;
  wire \x_reg[84]_i_1_n_0 ;
  wire \x_reg[85]_i_1_n_0 ;
  wire \x_reg[86]_i_1_n_0 ;
  wire \x_reg[87]_i_1_n_0 ;
  wire \x_reg[88]_i_1_n_0 ;
  wire \x_reg[89]_i_1_n_0 ;
  wire \x_reg[8]_i_1_n_0 ;
  wire \x_reg[90]_i_1_n_0 ;
  wire \x_reg[91]_i_1_n_0 ;
  wire \x_reg[92]_i_1_n_0 ;
  wire \x_reg[93]_i_1_n_0 ;
  wire \x_reg[94]_i_1_n_0 ;
  wire \x_reg[95]_i_1_n_0 ;
  wire \x_reg[95]_i_2_n_0 ;
  wire \x_reg[9]_i_1_n_0 ;

initial begin
 $sdf_annotate("/home/arthur/xormapverilog/results/vivado/k96_nlctr_lut6/post_timesim.sdf",,,,"tool_control");
end
  LUT4 #(
    .INIT(16'h6996)) 
    \counter_reg[0]_i_1 
       (.I0(p_2_in),
        .I1(p_3_in),
        .I2(p_0_in),
        .I3(p_1_in),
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
        .D(p_0_in24_in),
        .Q(p_0_in27_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[11] 
       (.C(clk),
        .CE(en),
        .D(p_0_in27_in),
        .Q(p_0_in31_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[12] 
       (.C(clk),
        .CE(en),
        .D(p_0_in31_in),
        .Q(p_0_in35_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[13] 
       (.C(clk),
        .CE(en),
        .D(p_0_in35_in),
        .Q(p_0_in39_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[14] 
       (.C(clk),
        .CE(en),
        .D(p_0_in39_in),
        .Q(p_0_in43_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[15] 
       (.C(clk),
        .CE(en),
        .D(p_0_in43_in),
        .Q(p_0_in47_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[16] 
       (.C(clk),
        .CE(en),
        .D(p_0_in47_in),
        .Q(p_0_in51_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[17] 
       (.C(clk),
        .CE(en),
        .D(p_0_in51_in),
        .Q(p_0_in55_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[18] 
       (.C(clk),
        .CE(en),
        .D(p_0_in55_in),
        .Q(p_0_in59_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[19] 
       (.C(clk),
        .CE(en),
        .D(p_0_in59_in),
        .Q(p_0_in63_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[1] 
       (.C(clk),
        .CE(en),
        .D(\counter_reg_reg_n_0_[0] ),
        .Q(p_0_in0_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[20] 
       (.C(clk),
        .CE(en),
        .D(p_0_in63_in),
        .Q(p_0_in67_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[21] 
       (.C(clk),
        .CE(en),
        .D(p_0_in67_in),
        .Q(p_0_in71_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[22] 
       (.C(clk),
        .CE(en),
        .D(p_0_in71_in),
        .Q(p_0_in75_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[23] 
       (.C(clk),
        .CE(en),
        .D(p_0_in75_in),
        .Q(p_0_in79_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[24] 
       (.C(clk),
        .CE(en),
        .D(p_0_in79_in),
        .Q(p_0_in83_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[25] 
       (.C(clk),
        .CE(en),
        .D(p_0_in83_in),
        .Q(p_0_in87_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[26] 
       (.C(clk),
        .CE(en),
        .D(p_0_in87_in),
        .Q(p_0_in91_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[27] 
       (.C(clk),
        .CE(en),
        .D(p_0_in91_in),
        .Q(p_0_in95_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[28] 
       (.C(clk),
        .CE(en),
        .D(p_0_in95_in),
        .Q(p_0_in99_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[29] 
       (.C(clk),
        .CE(en),
        .D(p_0_in99_in),
        .Q(p_0_in103_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[2] 
       (.C(clk),
        .CE(en),
        .D(p_0_in0_in),
        .Q(p_0_in2_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[30] 
       (.C(clk),
        .CE(en),
        .D(p_0_in103_in),
        .Q(p_0_in107_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[31] 
       (.C(clk),
        .CE(en),
        .D(p_0_in107_in),
        .Q(p_0_in111_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[32] 
       (.C(clk),
        .CE(en),
        .D(p_0_in111_in),
        .Q(p_0_in115_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[33] 
       (.C(clk),
        .CE(en),
        .D(p_0_in115_in),
        .Q(p_0_in119_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[34] 
       (.C(clk),
        .CE(en),
        .D(p_0_in119_in),
        .Q(p_0_in123_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[35] 
       (.C(clk),
        .CE(en),
        .D(p_0_in123_in),
        .Q(p_0_in127_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[36] 
       (.C(clk),
        .CE(en),
        .D(p_0_in127_in),
        .Q(p_0_in131_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[37] 
       (.C(clk),
        .CE(en),
        .D(p_0_in131_in),
        .Q(p_0_in135_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[38] 
       (.C(clk),
        .CE(en),
        .D(p_0_in135_in),
        .Q(p_0_in139_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[39] 
       (.C(clk),
        .CE(en),
        .D(p_0_in139_in),
        .Q(p_0_in143_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[3] 
       (.C(clk),
        .CE(en),
        .D(p_0_in2_in),
        .Q(p_0_in4_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[40] 
       (.C(clk),
        .CE(en),
        .D(p_0_in143_in),
        .Q(p_0_in147_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[41] 
       (.C(clk),
        .CE(en),
        .D(p_0_in147_in),
        .Q(p_0_in151_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[42] 
       (.C(clk),
        .CE(en),
        .D(p_0_in151_in),
        .Q(p_0_in155_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[43] 
       (.C(clk),
        .CE(en),
        .D(p_0_in155_in),
        .Q(p_0_in159_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[44] 
       (.C(clk),
        .CE(en),
        .D(p_0_in159_in),
        .Q(p_0_in163_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[45] 
       (.C(clk),
        .CE(en),
        .D(p_0_in163_in),
        .Q(p_0_in167_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[46] 
       (.C(clk),
        .CE(en),
        .D(p_0_in167_in),
        .Q(p_0_in171_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[47] 
       (.C(clk),
        .CE(en),
        .D(p_0_in171_in),
        .Q(p_0_in175_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[48] 
       (.C(clk),
        .CE(en),
        .D(p_0_in175_in),
        .Q(p_0_in179_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[49] 
       (.C(clk),
        .CE(en),
        .D(p_0_in179_in),
        .Q(p_0_in183_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[4] 
       (.C(clk),
        .CE(en),
        .D(p_0_in4_in),
        .Q(p_0_in6_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[50] 
       (.C(clk),
        .CE(en),
        .D(p_0_in183_in),
        .Q(p_0_in187_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[51] 
       (.C(clk),
        .CE(en),
        .D(p_0_in187_in),
        .Q(p_0_in191_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[52] 
       (.C(clk),
        .CE(en),
        .D(p_0_in191_in),
        .Q(p_0_in194_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[53] 
       (.C(clk),
        .CE(en),
        .D(p_0_in194_in),
        .Q(p_0_in197_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[54] 
       (.C(clk),
        .CE(en),
        .D(p_0_in197_in),
        .Q(p_0_in200_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[55] 
       (.C(clk),
        .CE(en),
        .D(p_0_in200_in),
        .Q(p_0_in203_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[56] 
       (.C(clk),
        .CE(en),
        .D(p_0_in203_in),
        .Q(p_0_in206_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[57] 
       (.C(clk),
        .CE(en),
        .D(p_0_in206_in),
        .Q(p_0_in209_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[58] 
       (.C(clk),
        .CE(en),
        .D(p_0_in209_in),
        .Q(p_0_in212_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[59] 
       (.C(clk),
        .CE(en),
        .D(p_0_in212_in),
        .Q(p_3_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[5] 
       (.C(clk),
        .CE(en),
        .D(p_0_in6_in),
        .Q(p_0_in12_in),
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
        .Q(p_0_in219_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[62] 
       (.C(clk),
        .CE(en),
        .D(p_0_in219_in),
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
        .D(p_0_in12_in),
        .Q(p_0_in15_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[7] 
       (.C(clk),
        .CE(en),
        .D(p_0_in15_in),
        .Q(p_0_in18_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[8] 
       (.C(clk),
        .CE(en),
        .D(p_0_in18_in),
        .Q(p_0_in21_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[9] 
       (.C(clk),
        .CE(en),
        .D(p_0_in21_in),
        .Q(p_0_in24_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_0
       (.I0(I0),
        .I1(I1),
        .I2(I2),
        .I3(I3),
        .I4(I4),
        .I5(I5),
        .O(x_nl1_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_0_i_1
       (.I0(s[94]),
        .I1(s[93]),
        .I2(s[95]),
        .I3(nl1_lut_0_i_7_n_0),
        .I4(nl1_lut_0_i_8_n_0),
        .O(I0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_0_i_10
       (.I0(nl1_lut_0_i_20_n_0),
        .I1(nl1_lut_0_i_17_n_0),
        .I2(nl1_lut_0_i_21_n_0),
        .I3(nl1_lut_62_i_2_n_0),
        .I4(nl1_lut_0_i_22_n_0),
        .I5(nl1_lut_0_i_18_n_0),
        .O(nl1_lut_0_i_10_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_0_i_11
       (.I0(s[66]),
        .I1(s[65]),
        .I2(nl1_lut_5_i_5_n_0),
        .I3(nl1_lut_5_i_2_n_0),
        .I4(s[67]),
        .I5(s[68]),
        .O(nl1_lut_0_i_11_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_0_i_12
       (.I0(s[44]),
        .I1(s[43]),
        .I2(s[45]),
        .I3(s[46]),
        .O(nl1_lut_0_i_12_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_0_i_13
       (.I0(nl1_lut_5_i_2_n_0),
        .I1(s[63]),
        .I2(s[64]),
        .I3(s[65]),
        .I4(s[66]),
        .O(nl1_lut_0_i_13_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_0_i_14
       (.I0(s[57]),
        .I1(s[58]),
        .I2(s[56]),
        .I3(s[55]),
        .O(nl1_lut_0_i_14_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_0_i_15
       (.I0(s[66]),
        .I1(s[65]),
        .I2(s[64]),
        .I3(s[63]),
        .O(nl1_lut_0_i_15_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_0_i_16
       (.I0(s[69]),
        .I1(s[70]),
        .I2(s[67]),
        .I3(s[68]),
        .O(nl1_lut_0_i_16_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_0_i_17
       (.I0(s[85]),
        .I1(s[83]),
        .I2(s[82]),
        .I3(s[84]),
        .I4(s[86]),
        .O(nl1_lut_0_i_17_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_0_i_18
       (.I0(s[91]),
        .I1(s[89]),
        .I2(s[87]),
        .I3(s[88]),
        .I4(s[90]),
        .I5(s[92]),
        .O(nl1_lut_0_i_18_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_0_i_19
       (.I0(s[81]),
        .I1(nl1_lut_57_i_3_n_0),
        .I2(s[80]),
        .I3(s[77]),
        .I4(s[75]),
        .I5(s[76]),
        .O(nl1_lut_0_i_19_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_0_i_2
       (.I0(nl1_lut_0_i_9_n_0),
        .I1(s[46]),
        .O(I1));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_0_i_20
       (.I0(s[94]),
        .I1(s[93]),
        .I2(s[95]),
        .O(nl1_lut_0_i_20_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_0_i_21
       (.I0(s[76]),
        .I1(s[75]),
        .I2(s[77]),
        .O(nl1_lut_0_i_21_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_0_i_22
       (.I0(s[80]),
        .I1(s[78]),
        .I2(s[79]),
        .I3(s[81]),
        .O(nl1_lut_0_i_22_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_0_i_3
       (.I0(s[69]),
        .I1(s[46]),
        .I2(s[45]),
        .I3(nl1_lut_0_i_10_n_0),
        .I4(nl1_lut_0_i_11_n_0),
        .O(I2));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_0_i_4
       (.I0(s[44]),
        .I1(s[46]),
        .I2(s[45]),
        .I3(nl1_lut_0_i_9_n_0),
        .O(I3));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_0_i_5
       (.I0(s[70]),
        .I1(nl1_lut_0_i_12_n_0),
        .I2(nl1_lut_0_i_10_n_0),
        .I3(nl1_lut_0_i_13_n_0),
        .I4(s[67]),
        .I5(s[68]),
        .O(I4));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_0_i_6
       (.I0(s[42]),
        .I1(s[44]),
        .I2(s[43]),
        .I3(s[45]),
        .I4(s[46]),
        .I5(nl1_lut_0_i_9_n_0),
        .O(I5));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_0_i_7
       (.I0(nl1_lut_37_i_2_n_0),
        .I1(nl1_lut_33_i_2_n_0),
        .I2(nl1_lut_21_i_5_n_0),
        .I3(nl1_lut_0_i_14_n_0),
        .I4(nl1_lut_0_i_15_n_0),
        .I5(nl1_lut_0_i_16_n_0),
        .O(nl1_lut_0_i_7_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_0_i_8
       (.I0(nl1_lut_0_i_17_n_0),
        .I1(nl1_lut_0_i_18_n_0),
        .I2(s[74]),
        .I3(s[73]),
        .I4(s[72]),
        .I5(nl1_lut_0_i_19_n_0),
        .O(nl1_lut_0_i_8_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_0_i_9
       (.I0(nl1_lut_44_i_2_n_0),
        .I1(s[94]),
        .I2(s[93]),
        .I3(s[95]),
        .I4(nl1_lut_0_i_7_n_0),
        .O(nl1_lut_0_i_9_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_1
       (.I0(I1),
        .I1(I2),
        .I2(I3),
        .I3(I4),
        .I4(I5),
        .I5(I530_out),
        .O(x_nl1_1));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_10
       (.I0(I546_out),
        .I1(I550_out),
        .I2(I554_out),
        .I3(I558_out),
        .I4(I562_out),
        .I5(I566_out),
        .O(x_nl1_10));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_10_i_1
       (.I0(s[32]),
        .I1(s[33]),
        .I2(s[34]),
        .I3(nl1_lut_0_i_9_n_0),
        .I4(nl1_lut_7_i_2_n_0),
        .O(I566_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_11
       (.I0(I550_out),
        .I1(I554_out),
        .I2(I558_out),
        .I3(I562_out),
        .I4(I566_out),
        .I5(I570_out),
        .O(x_nl1_11));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_11_i_1
       (.I0(s[66]),
        .I1(s[65]),
        .I2(s[64]),
        .I3(nl1_lut_5_i_3_n_0),
        .I4(nl1_lut_5_i_2_n_0),
        .I5(nl1_lut_11_i_2_n_0),
        .O(I570_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_11_i_2
       (.I0(s[36]),
        .I1(s[35]),
        .I2(nl1_lut_5_i_4_n_0),
        .I3(nl1_lut_61_i_3_n_0),
        .I4(nl1_lut_0_i_12_n_0),
        .I5(nl1_lut_45_i_3_n_0),
        .O(nl1_lut_11_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_12
       (.I0(I554_out),
        .I1(I558_out),
        .I2(I562_out),
        .I3(I566_out),
        .I4(I570_out),
        .I5(I574_out),
        .O(x_nl1_12));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_12_i_1
       (.I0(nl1_lut_11_i_2_n_0),
        .I1(nl1_lut_0_i_9_n_0),
        .I2(s[30]),
        .O(I574_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_13
       (.I0(I558_out),
        .I1(I562_out),
        .I2(I566_out),
        .I3(I570_out),
        .I4(I574_out),
        .I5(I578_out),
        .O(x_nl1_13));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_13_i_1
       (.I0(nl1_lut_0_i_10_n_0),
        .I1(nl1_lut_13_i_2_n_0),
        .I2(s[30]),
        .I3(s[29]),
        .I4(s[61]),
        .I5(nl1_lut_13_i_3_n_0),
        .O(I578_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_13_i_2
       (.I0(s[57]),
        .I1(s[58]),
        .I2(nl1_lut_21_i_2_n_0),
        .I3(nl1_lut_21_i_4_n_0),
        .I4(s[60]),
        .I5(s[59]),
        .O(nl1_lut_13_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_13_i_3
       (.I0(nl1_lut_11_i_2_n_0),
        .I1(nl1_lut_15_i_3_n_0),
        .O(nl1_lut_13_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_14
       (.I0(I562_out),
        .I1(I566_out),
        .I2(I570_out),
        .I3(I574_out),
        .I4(I578_out),
        .I5(I582_out),
        .O(x_nl1_14));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_14_i_1
       (.I0(s[28]),
        .I1(s[29]),
        .I2(s[30]),
        .I3(nl1_lut_11_i_2_n_0),
        .I4(nl1_lut_0_i_9_n_0),
        .O(I582_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_15
       (.I0(I566_out),
        .I1(I570_out),
        .I2(I574_out),
        .I3(I578_out),
        .I4(I582_out),
        .I5(I586_out),
        .O(x_nl1_15));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_15_i_1
       (.I0(nl1_lut_0_i_10_n_0),
        .I1(nl1_lut_13_i_2_n_0),
        .I2(nl1_lut_15_i_2_n_0),
        .I3(s[62]),
        .I4(nl1_lut_11_i_2_n_0),
        .I5(nl1_lut_15_i_3_n_0),
        .O(I586_out));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_15_i_2
       (.I0(s[28]),
        .I1(s[27]),
        .I2(s[30]),
        .I3(s[29]),
        .O(nl1_lut_15_i_2_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_15_i_3
       (.I0(s[68]),
        .I1(s[67]),
        .I2(s[70]),
        .I3(s[69]),
        .I4(nl1_lut_0_i_15_n_0),
        .O(nl1_lut_15_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_16
       (.I0(I570_out),
        .I1(I574_out),
        .I2(I578_out),
        .I3(I582_out),
        .I4(I586_out),
        .I5(I590_out),
        .O(x_nl1_16));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_16_i_1
       (.I0(s[26]),
        .I1(nl1_lut_15_i_2_n_0),
        .I2(nl1_lut_11_i_2_n_0),
        .I3(nl1_lut_0_i_9_n_0),
        .O(I590_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_17
       (.I0(I574_out),
        .I1(I578_out),
        .I2(I582_out),
        .I3(I586_out),
        .I4(I590_out),
        .I5(I594_out),
        .O(x_nl1_17));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_17_i_1
       (.I0(s[59]),
        .I1(s[61]),
        .I2(s[62]),
        .I3(nl1_lut_17_i_2_n_0),
        .I4(nl1_lut_17_i_3_n_0),
        .O(I594_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_17_i_2
       (.I0(nl1_lut_11_i_2_n_0),
        .I1(s[25]),
        .I2(s[26]),
        .I3(nl1_lut_15_i_2_n_0),
        .I4(nl1_lut_0_i_10_n_0),
        .I5(nl1_lut_15_i_3_n_0),
        .O(nl1_lut_17_i_2_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_17_i_3
       (.I0(nl1_lut_21_i_4_n_0),
        .I1(s[55]),
        .I2(s[56]),
        .I3(s[58]),
        .I4(s[57]),
        .O(nl1_lut_17_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_18
       (.I0(I578_out),
        .I1(I582_out),
        .I2(I586_out),
        .I3(I590_out),
        .I4(I594_out),
        .I5(I598_out),
        .O(x_nl1_18));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_18_i_1
       (.I0(nl1_lut_0_i_7_n_0),
        .I1(nl1_lut_18_i_2_n_0),
        .I2(s[24]),
        .O(I598_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_18_i_2
       (.I0(nl1_lut_0_i_10_n_0),
        .I1(nl1_lut_15_i_2_n_0),
        .I2(s[26]),
        .I3(s[25]),
        .I4(nl1_lut_11_i_2_n_0),
        .O(nl1_lut_18_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_19
       (.I0(I582_out),
        .I1(I586_out),
        .I2(I590_out),
        .I3(I594_out),
        .I4(I598_out),
        .I5(I5102_out),
        .O(x_nl1_19));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_19_i_1
       (.I0(s[62]),
        .I1(s[61]),
        .I2(s[60]),
        .I3(nl1_lut_17_i_3_n_0),
        .I4(nl1_lut_19_i_2_n_0),
        .I5(nl1_lut_17_i_2_n_0),
        .O(I5102_out));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_19_i_2
       (.I0(s[23]),
        .I1(s[24]),
        .O(nl1_lut_19_i_2_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_1_i_1
       (.I0(s[69]),
        .I1(s[70]),
        .I2(s[67]),
        .I3(nl1_lut_1_i_2_n_0),
        .I4(nl1_lut_0_i_10_n_0),
        .I5(nl1_lut_0_i_13_n_0),
        .O(I530_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_1_i_2
       (.I0(s[46]),
        .I1(s[45]),
        .I2(s[43]),
        .I3(s[44]),
        .I4(s[42]),
        .I5(s[41]),
        .O(nl1_lut_1_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_2
       (.I0(I2),
        .I1(I3),
        .I2(I4),
        .I3(I5),
        .I4(I530_out),
        .I5(I534_out),
        .O(x_nl1_2));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_20
       (.I0(I586_out),
        .I1(I590_out),
        .I2(I594_out),
        .I3(I598_out),
        .I4(I5102_out),
        .I5(I5106_out),
        .O(x_nl1_20));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_20_i_1
       (.I0(s[22]),
        .I1(s[23]),
        .I2(s[24]),
        .I3(nl1_lut_0_i_7_n_0),
        .I4(nl1_lut_18_i_2_n_0),
        .O(I5106_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_21
       (.I0(I590_out),
        .I1(I594_out),
        .I2(I598_out),
        .I3(I5102_out),
        .I4(I5106_out),
        .I5(I5110_out),
        .O(x_nl1_21));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_21_i_1
       (.I0(s[57]),
        .I1(nl1_lut_21_i_2_n_0),
        .I2(nl1_lut_21_i_3_n_0),
        .I3(nl1_lut_21_i_4_n_0),
        .I4(nl1_lut_21_i_5_n_0),
        .I5(nl1_lut_17_i_2_n_0),
        .O(I5110_out));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_21_i_2
       (.I0(s[55]),
        .I1(s[56]),
        .O(nl1_lut_21_i_2_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_21_i_3
       (.I0(s[22]),
        .I1(s[21]),
        .I2(s[24]),
        .I3(s[23]),
        .O(nl1_lut_21_i_3_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_21_i_4
       (.I0(s[51]),
        .I1(s[52]),
        .I2(s[54]),
        .I3(s[53]),
        .I4(nl1_lut_33_i_2_n_0),
        .O(nl1_lut_21_i_4_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_21_i_5
       (.I0(s[62]),
        .I1(s[61]),
        .I2(s[60]),
        .I3(s[59]),
        .O(nl1_lut_21_i_5_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_22
       (.I0(I594_out),
        .I1(I598_out),
        .I2(I5102_out),
        .I3(I5106_out),
        .I4(I5110_out),
        .I5(I5114_out),
        .O(x_nl1_22));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_22_i_1
       (.I0(s[20]),
        .I1(nl1_lut_21_i_3_n_0),
        .I2(nl1_lut_0_i_7_n_0),
        .I3(nl1_lut_18_i_2_n_0),
        .O(I5114_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_23
       (.I0(I598_out),
        .I1(I5102_out),
        .I2(I5106_out),
        .I3(I5110_out),
        .I4(I5114_out),
        .I5(I5118_out),
        .O(x_nl1_23));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_23_i_1
       (.I0(nl1_lut_21_i_2_n_0),
        .I1(s[58]),
        .I2(nl1_lut_21_i_4_n_0),
        .I3(nl1_lut_21_i_5_n_0),
        .I4(nl1_lut_17_i_2_n_0),
        .I5(nl1_lut_23_i_2_n_0),
        .O(I5118_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_23_i_2
       (.I0(s[20]),
        .I1(s[19]),
        .I2(s[23]),
        .I3(s[24]),
        .I4(s[21]),
        .I5(s[22]),
        .O(nl1_lut_23_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_24
       (.I0(I5102_out),
        .I1(I5106_out),
        .I2(I5110_out),
        .I3(I5114_out),
        .I4(I5118_out),
        .I5(I5122_out),
        .O(x_nl1_24));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_24_i_1
       (.I0(nl1_lut_0_i_7_n_0),
        .I1(nl1_lut_18_i_2_n_0),
        .I2(nl1_lut_24_i_2_n_0),
        .O(I5122_out));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_24_i_2
       (.I0(s[18]),
        .I1(s[19]),
        .I2(s[20]),
        .I3(nl1_lut_21_i_3_n_0),
        .O(nl1_lut_24_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_25
       (.I0(I5106_out),
        .I1(I5110_out),
        .I2(I5114_out),
        .I3(I5118_out),
        .I4(I5122_out),
        .I5(I5126_out),
        .O(x_nl1_25));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_25_i_1
       (.I0(s[17]),
        .I1(s[55]),
        .I2(nl1_lut_25_i_2_n_0),
        .I3(nl1_lut_17_i_2_n_0),
        .I4(nl1_lut_25_i_3_n_0),
        .I5(nl1_lut_24_i_2_n_0),
        .O(I5126_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_25_i_2
       (.I0(s[59]),
        .I1(s[60]),
        .I2(s[61]),
        .I3(s[62]),
        .I4(nl1_lut_21_i_4_n_0),
        .O(nl1_lut_25_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_25_i_3
       (.I0(s[58]),
        .I1(s[57]),
        .O(nl1_lut_25_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_26
       (.I0(I5110_out),
        .I1(I5114_out),
        .I2(I5118_out),
        .I3(I5122_out),
        .I4(I5126_out),
        .I5(I5130_out),
        .O(x_nl1_26));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_26_i_1
       (.I0(s[16]),
        .I1(s[17]),
        .I2(nl1_lut_24_i_2_n_0),
        .I3(nl1_lut_0_i_7_n_0),
        .I4(nl1_lut_18_i_2_n_0),
        .O(I5130_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_27
       (.I0(I5114_out),
        .I1(I5118_out),
        .I2(I5122_out),
        .I3(I5126_out),
        .I4(I5130_out),
        .I5(I5134_out),
        .O(x_nl1_27));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_27_i_1
       (.I0(nl1_lut_25_i_3_n_0),
        .I1(s[56]),
        .I2(nl1_lut_21_i_4_n_0),
        .I3(nl1_lut_21_i_5_n_0),
        .I4(nl1_lut_17_i_2_n_0),
        .I5(nl1_lut_27_i_2_n_0),
        .O(I5134_out));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_27_i_2
       (.I0(s[15]),
        .I1(s[16]),
        .I2(s[17]),
        .I3(nl1_lut_24_i_2_n_0),
        .O(nl1_lut_27_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_28
       (.I0(I5118_out),
        .I1(I5122_out),
        .I2(I5126_out),
        .I3(I5130_out),
        .I4(I5134_out),
        .I5(I5138_out),
        .O(x_nl1_28));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_28_i_1
       (.I0(nl1_lut_0_i_7_n_0),
        .I1(nl1_lut_18_i_2_n_0),
        .I2(nl1_lut_24_i_2_n_0),
        .I3(s[15]),
        .I4(nl1_lut_28_i_2_n_0),
        .I5(s[14]),
        .O(I5138_out));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_28_i_2
       (.I0(s[16]),
        .I1(s[17]),
        .O(nl1_lut_28_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_29
       (.I0(I5122_out),
        .I1(I5126_out),
        .I2(I5130_out),
        .I3(I5134_out),
        .I4(I5138_out),
        .I5(I5142_out),
        .O(x_nl1_29));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_29_i_1
       (.I0(s[13]),
        .I1(s[53]),
        .I2(nl1_lut_29_i_2_n_0),
        .I3(nl1_lut_29_i_3_n_0),
        .I4(nl1_lut_29_i_4_n_0),
        .O(I5142_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_29_i_2
       (.I0(s[47]),
        .I1(s[48]),
        .I2(s[49]),
        .I3(s[50]),
        .I4(s[52]),
        .I5(s[51]),
        .O(nl1_lut_29_i_2_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_29_i_3
       (.I0(nl1_lut_29_i_5_n_0),
        .I1(nl1_lut_21_i_3_n_0),
        .I2(s[20]),
        .I3(s[19]),
        .I4(s[18]),
        .O(nl1_lut_29_i_3_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_29_i_4
       (.I0(nl1_lut_15_i_3_n_0),
        .I1(nl1_lut_0_i_10_n_0),
        .I2(nl1_lut_44_i_3_n_0),
        .I3(nl1_lut_29_i_6_n_0),
        .O(nl1_lut_29_i_4_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_29_i_5
       (.I0(s[15]),
        .I1(s[16]),
        .I2(s[17]),
        .I3(s[14]),
        .O(nl1_lut_29_i_5_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_29_i_6
       (.I0(s[59]),
        .I1(s[60]),
        .I2(s[61]),
        .I3(s[62]),
        .I4(nl1_lut_0_i_14_n_0),
        .O(nl1_lut_29_i_6_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_2_i_1
       (.I0(s[40]),
        .I1(nl1_lut_0_i_12_n_0),
        .I2(s[42]),
        .I3(s[41]),
        .I4(nl1_lut_0_i_9_n_0),
        .O(I534_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_3
       (.I0(I3),
        .I1(I4),
        .I2(I5),
        .I3(I530_out),
        .I4(I534_out),
        .I5(I538_out),
        .O(x_nl1_3));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_30
       (.I0(I5126_out),
        .I1(I5130_out),
        .I2(I5134_out),
        .I3(I5138_out),
        .I4(I5142_out),
        .I5(I5146_out),
        .O(x_nl1_30));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_30_i_1
       (.I0(nl1_lut_29_i_3_n_0),
        .I1(nl1_lut_18_i_2_n_0),
        .I2(nl1_lut_0_i_7_n_0),
        .I3(s[13]),
        .I4(s[12]),
        .O(I5146_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_31
       (.I0(I5130_out),
        .I1(I5134_out),
        .I2(I5138_out),
        .I3(I5142_out),
        .I4(I5146_out),
        .I5(I5150_out),
        .O(x_nl1_31));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_31_i_1
       (.I0(nl1_lut_29_i_3_n_0),
        .I1(s[54]),
        .I2(nl1_lut_29_i_2_n_0),
        .I3(nl1_lut_31_i_2_n_0),
        .I4(nl1_lut_29_i_4_n_0),
        .O(I5150_out));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_31_i_2
       (.I0(s[13]),
        .I1(s[12]),
        .I2(s[11]),
        .O(nl1_lut_31_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_32
       (.I0(I5134_out),
        .I1(I5138_out),
        .I2(I5142_out),
        .I3(I5146_out),
        .I4(I5150_out),
        .I5(I5154_out),
        .O(x_nl1_32));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_32_i_1
       (.I0(nl1_lut_29_i_3_n_0),
        .I1(nl1_lut_18_i_2_n_0),
        .I2(nl1_lut_0_i_7_n_0),
        .I3(nl1_lut_32_i_2_n_0),
        .O(I5154_out));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_32_i_2
       (.I0(s[11]),
        .I1(s[12]),
        .I2(s[13]),
        .I3(s[10]),
        .O(nl1_lut_32_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_33
       (.I0(I5138_out),
        .I1(I5142_out),
        .I2(I5146_out),
        .I3(I5150_out),
        .I4(I5154_out),
        .I5(I5158_out),
        .O(x_nl1_33));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_33_i_1
       (.I0(s[51]),
        .I1(nl1_lut_33_i_2_n_0),
        .I2(s[54]),
        .I3(s[53]),
        .I4(nl1_lut_33_i_3_n_0),
        .O(I5158_out));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_33_i_2
       (.I0(s[50]),
        .I1(s[49]),
        .I2(s[48]),
        .I3(s[47]),
        .O(nl1_lut_33_i_2_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_33_i_3
       (.I0(nl1_lut_29_i_6_n_0),
        .I1(nl1_lut_44_i_3_n_0),
        .I2(nl1_lut_0_i_10_n_0),
        .I3(nl1_lut_15_i_3_n_0),
        .I4(nl1_lut_34_i_2_n_0),
        .O(nl1_lut_33_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_34
       (.I0(I5142_out),
        .I1(I5146_out),
        .I2(I5150_out),
        .I3(I5154_out),
        .I4(I5158_out),
        .I5(I5162_out),
        .O(x_nl1_34));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_34_i_1
       (.I0(nl1_lut_34_i_2_n_0),
        .I1(nl1_lut_18_i_2_n_0),
        .I2(nl1_lut_0_i_7_n_0),
        .I3(s[8]),
        .O(I5162_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_34_i_2
       (.I0(nl1_lut_34_i_3_n_0),
        .I1(s[18]),
        .I2(s[19]),
        .I3(s[20]),
        .I4(nl1_lut_21_i_3_n_0),
        .I5(nl1_lut_29_i_5_n_0),
        .O(nl1_lut_34_i_2_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_34_i_3
       (.I0(s[10]),
        .I1(s[13]),
        .I2(s[12]),
        .I3(s[11]),
        .I4(s[9]),
        .O(nl1_lut_34_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_35
       (.I0(I5146_out),
        .I1(I5150_out),
        .I2(I5154_out),
        .I3(I5158_out),
        .I4(I5162_out),
        .I5(I5166_out),
        .O(x_nl1_35));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_35_i_1
       (.I0(nl1_lut_33_i_2_n_0),
        .I1(s[52]),
        .I2(nl1_lut_33_i_3_n_0),
        .I3(nl1_lut_35_i_2_n_0),
        .I4(s[7]),
        .I5(s[8]),
        .O(I5166_out));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_35_i_2
       (.I0(s[54]),
        .I1(s[53]),
        .O(nl1_lut_35_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_36
       (.I0(I5150_out),
        .I1(I5154_out),
        .I2(I5158_out),
        .I3(I5162_out),
        .I4(I5166_out),
        .I5(I5170_out),
        .O(x_nl1_36));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_36_i_1
       (.I0(nl1_lut_34_i_2_n_0),
        .I1(nl1_lut_18_i_2_n_0),
        .I2(nl1_lut_0_i_7_n_0),
        .I3(s[6]),
        .I4(s[7]),
        .I5(s[8]),
        .O(I5170_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_37
       (.I0(I5154_out),
        .I1(I5158_out),
        .I2(I5162_out),
        .I3(I5166_out),
        .I4(I5170_out),
        .I5(I5174_out),
        .O(x_nl1_37));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_37_i_1
       (.I0(s[48]),
        .I1(s[47]),
        .I2(s[49]),
        .I3(nl1_lut_33_i_3_n_0),
        .I4(nl1_lut_37_i_2_n_0),
        .I5(nl1_lut_37_i_3_n_0),
        .O(I5174_out));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_37_i_2
       (.I0(s[53]),
        .I1(s[54]),
        .I2(s[52]),
        .I3(s[51]),
        .O(nl1_lut_37_i_2_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_37_i_3
       (.I0(s[6]),
        .I1(s[7]),
        .I2(s[8]),
        .I3(s[5]),
        .O(nl1_lut_37_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_38
       (.I0(I5158_out),
        .I1(I5162_out),
        .I2(I5166_out),
        .I3(I5170_out),
        .I4(I5174_out),
        .I5(I5178_out),
        .O(x_nl1_38));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_38_i_1
       (.I0(nl1_lut_34_i_2_n_0),
        .I1(nl1_lut_18_i_2_n_0),
        .I2(nl1_lut_0_i_7_n_0),
        .I3(nl1_lut_38_i_2_n_0),
        .O(I5178_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_38_i_2
       (.I0(s[5]),
        .I1(s[8]),
        .I2(s[7]),
        .I3(s[6]),
        .I4(s[4]),
        .O(nl1_lut_38_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_39
       (.I0(I5162_out),
        .I1(I5166_out),
        .I2(I5170_out),
        .I3(I5174_out),
        .I4(I5178_out),
        .I5(I5182_out),
        .O(x_nl1_39));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_39_i_1
       (.I0(s[48]),
        .I1(s[47]),
        .I2(s[50]),
        .I3(nl1_lut_29_i_4_n_0),
        .I4(nl1_lut_39_i_2_n_0),
        .O(I5182_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_39_i_2
       (.I0(nl1_lut_40_i_2_n_0),
        .I1(s[51]),
        .I2(s[52]),
        .I3(s[54]),
        .I4(s[53]),
        .O(nl1_lut_39_i_2_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_3_i_1
       (.I0(nl1_lut_3_i_2_n_0),
        .I1(s[68]),
        .I2(nl1_lut_0_i_13_n_0),
        .I3(s[70]),
        .I4(s[69]),
        .I5(nl1_lut_0_i_10_n_0),
        .O(I538_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_3_i_2
       (.I0(s[41]),
        .I1(s[42]),
        .I2(s[40]),
        .I3(s[39]),
        .I4(nl1_lut_0_i_12_n_0),
        .O(nl1_lut_3_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_4
       (.I0(I4),
        .I1(I5),
        .I2(I530_out),
        .I3(I534_out),
        .I4(I538_out),
        .I5(I542_out),
        .O(x_nl1_4));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_40
       (.I0(I5166_out),
        .I1(I5170_out),
        .I2(I5174_out),
        .I3(I5178_out),
        .I4(I5182_out),
        .I5(I5186_out),
        .O(x_nl1_40));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_40_i_1
       (.I0(s[2]),
        .I1(nl1_lut_40_i_2_n_0),
        .I2(nl1_lut_0_i_7_n_0),
        .I3(nl1_lut_18_i_2_n_0),
        .O(I5186_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_40_i_2
       (.I0(nl1_lut_89_i_3_n_0),
        .I1(nl1_lut_29_i_5_n_0),
        .I2(nl1_lut_21_i_3_n_0),
        .I3(nl1_lut_40_i_3_n_0),
        .I4(nl1_lut_34_i_3_n_0),
        .O(nl1_lut_40_i_2_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_40_i_3
       (.I0(s[20]),
        .I1(s[19]),
        .I2(s[18]),
        .O(nl1_lut_40_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_41
       (.I0(I5170_out),
        .I1(I5174_out),
        .I2(I5178_out),
        .I3(I5182_out),
        .I4(I5186_out),
        .I5(I5190_out),
        .O(x_nl1_41));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_41_i_1
       (.I0(s[1]),
        .I1(s[2]),
        .I2(nl1_lut_29_i_4_n_0),
        .I3(nl1_lut_41_i_2_n_0),
        .I4(s[47]),
        .I5(nl1_lut_39_i_2_n_0),
        .O(I5190_out));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_41_i_2
       (.I0(s[49]),
        .I1(s[50]),
        .O(nl1_lut_41_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_42
       (.I0(I5174_out),
        .I1(I5178_out),
        .I2(I5182_out),
        .I3(I5186_out),
        .I4(I5190_out),
        .I5(I5193_out),
        .O(x_nl1_42));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_42_i_1
       (.I0(nl1_lut_42_i_2_n_0),
        .I1(nl1_lut_18_i_2_n_0),
        .O(I5193_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_42_i_2
       (.I0(nl1_lut_40_i_2_n_0),
        .I1(s[2]),
        .I2(s[1]),
        .I3(s[0]),
        .I4(nl1_lut_0_i_7_n_0),
        .O(nl1_lut_42_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_43
       (.I0(I5178_out),
        .I1(I5182_out),
        .I2(I5186_out),
        .I3(I5190_out),
        .I4(I5193_out),
        .I5(I5196_out),
        .O(x_nl1_43));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_43_i_1
       (.I0(nl1_lut_43_i_2_n_0),
        .I1(s[93]),
        .I2(s[94]),
        .I3(nl1_lut_43_i_3_n_0),
        .O(I5196_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_43_i_2
       (.I0(nl1_lut_40_i_2_n_0),
        .I1(s[2]),
        .I2(s[1]),
        .I3(s[0]),
        .I4(nl1_lut_44_i_3_n_0),
        .O(nl1_lut_43_i_2_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_43_i_3
       (.I0(nl1_lut_15_i_3_n_0),
        .I1(nl1_lut_44_i_2_n_0),
        .I2(nl1_lut_41_i_2_n_0),
        .I3(s[48]),
        .I4(nl1_lut_29_i_6_n_0),
        .I5(nl1_lut_37_i_2_n_0),
        .O(nl1_lut_43_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_44
       (.I0(I5182_out),
        .I1(I5186_out),
        .I2(I5190_out),
        .I3(I5193_out),
        .I4(I5196_out),
        .I5(I5199_out),
        .O(x_nl1_44));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_44_i_1
       (.I0(s[93]),
        .I1(nl1_lut_44_i_2_n_0),
        .I2(nl1_lut_44_i_3_n_0),
        .I3(nl1_lut_42_i_2_n_0),
        .O(I5199_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_44_i_2
       (.I0(nl1_lut_0_i_18_n_0),
        .I1(nl1_lut_0_i_22_n_0),
        .I2(nl1_lut_62_i_2_n_0),
        .I3(nl1_lut_0_i_21_n_0),
        .I4(nl1_lut_0_i_17_n_0),
        .O(nl1_lut_44_i_2_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_44_i_3
       (.I0(nl1_lut_45_i_3_n_0),
        .I1(nl1_lut_0_i_12_n_0),
        .I2(nl1_lut_61_i_3_n_0),
        .I3(nl1_lut_5_i_4_n_0),
        .I4(nl1_lut_61_i_2_n_0),
        .I5(nl1_lut_67_i_2_n_0),
        .O(nl1_lut_44_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_45
       (.I0(I5186_out),
        .I1(I5190_out),
        .I2(I5193_out),
        .I3(I5196_out),
        .I4(I5199_out),
        .I5(I5202_out),
        .O(x_nl1_45));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_45_i_1
       (.I0(s[45]),
        .I1(s[43]),
        .I2(s[44]),
        .I3(nl1_lut_44_i_2_n_0),
        .I4(nl1_lut_45_i_2_n_0),
        .I5(nl1_lut_45_i_3_n_0),
        .O(I5202_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_45_i_2
       (.I0(nl1_lut_15_i_2_n_0),
        .I1(s[26]),
        .I2(s[25]),
        .I3(nl1_lut_45_i_4_n_0),
        .I4(nl1_lut_0_i_7_n_0),
        .I5(nl1_lut_45_i_5_n_0),
        .O(nl1_lut_45_i_2_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_45_i_3
       (.I0(s[39]),
        .I1(s[40]),
        .I2(s[42]),
        .I3(s[41]),
        .O(nl1_lut_45_i_3_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_45_i_4
       (.I0(nl1_lut_45_i_6_n_0),
        .I1(nl1_lut_34_i_3_n_0),
        .I2(nl1_lut_40_i_3_n_0),
        .I3(nl1_lut_21_i_3_n_0),
        .I4(nl1_lut_29_i_5_n_0),
        .I5(nl1_lut_89_i_3_n_0),
        .O(nl1_lut_45_i_4_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_45_i_5
       (.I0(s[33]),
        .I1(s[34]),
        .I2(s[32]),
        .I3(s[31]),
        .I4(nl1_lut_5_i_4_n_0),
        .I5(nl1_lut_61_i_2_n_0),
        .O(nl1_lut_45_i_5_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_45_i_6
       (.I0(s[2]),
        .I1(s[1]),
        .I2(s[0]),
        .O(nl1_lut_45_i_6_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_46
       (.I0(I5190_out),
        .I1(I5193_out),
        .I2(I5196_out),
        .I3(I5199_out),
        .I4(I5202_out),
        .I5(I5205_out),
        .O(x_nl1_46));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_46_i_1
       (.I0(nl1_lut_46_i_2_n_0),
        .I1(nl1_lut_42_i_2_n_0),
        .I2(nl1_lut_44_i_3_n_0),
        .I3(nl1_lut_46_i_3_n_0),
        .O(I5205_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_46_i_2
       (.I0(nl1_lut_0_i_17_n_0),
        .I1(s[77]),
        .I2(s[75]),
        .I3(s[76]),
        .I4(nl1_lut_62_i_2_n_0),
        .I5(nl1_lut_0_i_22_n_0),
        .O(nl1_lut_46_i_2_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_46_i_3
       (.I0(s[90]),
        .I1(s[88]),
        .I2(s[87]),
        .I3(s[89]),
        .I4(s[91]),
        .O(nl1_lut_46_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_47
       (.I0(I5193_out),
        .I1(I5196_out),
        .I2(I5199_out),
        .I3(I5202_out),
        .I4(I5205_out),
        .I5(I5208_out),
        .O(x_nl1_47));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_47_i_1
       (.I0(s[46]),
        .I1(s[43]),
        .I2(s[44]),
        .I3(nl1_lut_47_i_2_n_0),
        .I4(nl1_lut_47_i_3_n_0),
        .O(I5208_out));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_47_i_2
       (.I0(s[89]),
        .I1(s[87]),
        .I2(s[88]),
        .I3(s[90]),
        .O(nl1_lut_47_i_2_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_47_i_3
       (.I0(nl1_lut_45_i_3_n_0),
        .I1(nl1_lut_67_i_2_n_0),
        .I2(nl1_lut_45_i_4_n_0),
        .I3(nl1_lut_0_i_7_n_0),
        .I4(nl1_lut_45_i_5_n_0),
        .I5(nl1_lut_46_i_2_n_0),
        .O(nl1_lut_47_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_48
       (.I0(I5196_out),
        .I1(I5199_out),
        .I2(I5202_out),
        .I3(I5205_out),
        .I4(I5208_out),
        .I5(I5211_out),
        .O(x_nl1_48));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_48_i_1
       (.I0(nl1_lut_46_i_2_n_0),
        .I1(nl1_lut_42_i_2_n_0),
        .I2(nl1_lut_44_i_3_n_0),
        .I3(s[89]),
        .I4(s[87]),
        .I5(s[88]),
        .O(I5211_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_49
       (.I0(I5199_out),
        .I1(I5202_out),
        .I2(I5205_out),
        .I3(I5208_out),
        .I4(I5211_out),
        .I5(I5214_out),
        .O(x_nl1_49));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_49_i_1
       (.I0(s[43]),
        .I1(s[46]),
        .I2(s[45]),
        .I3(s[87]),
        .I4(s[88]),
        .I5(nl1_lut_47_i_3_n_0),
        .O(I5214_out));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_4_i_1
       (.I0(s[38]),
        .I1(nl1_lut_3_i_2_n_0),
        .I2(nl1_lut_0_i_9_n_0),
        .O(I542_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_5
       (.I0(I5),
        .I1(I530_out),
        .I2(I534_out),
        .I3(I538_out),
        .I4(I542_out),
        .I5(I546_out),
        .O(x_nl1_5));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_50
       (.I0(I5202_out),
        .I1(I5205_out),
        .I2(I5208_out),
        .I3(I5211_out),
        .I4(I5214_out),
        .I5(I5216_out),
        .O(x_nl1_50));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_50_i_1
       (.I0(nl1_lut_46_i_2_n_0),
        .I1(nl1_lut_42_i_2_n_0),
        .I2(nl1_lut_44_i_3_n_0),
        .I3(s[87]),
        .O(I5216_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_51
       (.I0(I5205_out),
        .I1(I5208_out),
        .I2(I5211_out),
        .I3(I5214_out),
        .I4(I5216_out),
        .I5(I5218_out),
        .O(x_nl1_51));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_51_i_1
       (.I0(s[44]),
        .I1(s[46]),
        .I2(s[45]),
        .I3(nl1_lut_47_i_3_n_0),
        .O(I5218_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_52
       (.I0(I5208_out),
        .I1(I5211_out),
        .I2(I5214_out),
        .I3(I5216_out),
        .I4(I5218_out),
        .I5(I5221_out),
        .O(x_nl1_52));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_52_i_1
       (.I0(nl1_lut_52_i_2_n_0),
        .I1(nl1_lut_42_i_2_n_0),
        .I2(nl1_lut_44_i_3_n_0),
        .I3(nl1_lut_52_i_3_n_0),
        .O(I5221_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_52_i_2
       (.I0(nl1_lut_0_i_22_n_0),
        .I1(nl1_lut_62_i_2_n_0),
        .I2(s[76]),
        .I3(s[75]),
        .I4(s[77]),
        .O(nl1_lut_52_i_2_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_52_i_3
       (.I0(s[84]),
        .I1(s[82]),
        .I2(s[83]),
        .I3(s[85]),
        .O(nl1_lut_52_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_53
       (.I0(I5211_out),
        .I1(I5214_out),
        .I2(I5216_out),
        .I3(I5218_out),
        .I4(I5221_out),
        .I5(I5223_out),
        .O(x_nl1_53));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_53_i_1
       (.I0(nl1_lut_53_i_2_n_0),
        .I1(nl1_lut_45_i_2_n_0),
        .I2(nl1_lut_0_i_12_n_0),
        .I3(s[41]),
        .I4(nl1_lut_52_i_2_n_0),
        .I5(nl1_lut_53_i_3_n_0),
        .O(I5223_out));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_53_i_2
       (.I0(s[83]),
        .I1(s[82]),
        .I2(s[84]),
        .O(nl1_lut_53_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_53_i_3
       (.I0(s[40]),
        .I1(s[39]),
        .O(nl1_lut_53_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_54
       (.I0(I5214_out),
        .I1(I5216_out),
        .I2(I5218_out),
        .I3(I5221_out),
        .I4(I5223_out),
        .I5(I5225_out),
        .O(x_nl1_54));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_54_i_1
       (.I0(nl1_lut_52_i_2_n_0),
        .I1(nl1_lut_42_i_2_n_0),
        .I2(nl1_lut_44_i_3_n_0),
        .I3(s[83]),
        .I4(s[82]),
        .O(I5225_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_55
       (.I0(I5216_out),
        .I1(I5218_out),
        .I2(I5221_out),
        .I3(I5223_out),
        .I4(I5225_out),
        .I5(I5226_out),
        .O(x_nl1_55));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_55_i_1
       (.I0(nl1_lut_52_i_2_n_0),
        .I1(nl1_lut_45_i_2_n_0),
        .I2(s[82]),
        .I3(s[42]),
        .I4(nl1_lut_53_i_3_n_0),
        .I5(nl1_lut_0_i_12_n_0),
        .O(I5226_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_56
       (.I0(I5218_out),
        .I1(I5221_out),
        .I2(I5223_out),
        .I3(I5225_out),
        .I4(I5226_out),
        .I5(I5227_out),
        .O(x_nl1_56));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_56_i_1
       (.I0(nl1_lut_11_i_2_n_0),
        .I1(s[25]),
        .I2(s[26]),
        .I3(nl1_lut_15_i_2_n_0),
        .I4(nl1_lut_42_i_2_n_0),
        .I5(nl1_lut_52_i_2_n_0),
        .O(I5227_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_57
       (.I0(I5221_out),
        .I1(I5223_out),
        .I2(I5225_out),
        .I3(I5226_out),
        .I4(I5227_out),
        .I5(I5228_out),
        .O(x_nl1_57));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_57_i_1
       (.I0(nl1_lut_57_i_2_n_0),
        .I1(s[39]),
        .I2(nl1_lut_1_i_2_n_0),
        .I3(nl1_lut_57_i_3_n_0),
        .I4(s[80]),
        .I5(nl1_lut_45_i_2_n_0),
        .O(I5228_out));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_57_i_2
       (.I0(s[77]),
        .I1(s[75]),
        .I2(s[76]),
        .I3(nl1_lut_62_i_2_n_0),
        .O(nl1_lut_57_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_57_i_3
       (.I0(s[78]),
        .I1(s[79]),
        .O(nl1_lut_57_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_58
       (.I0(I5223_out),
        .I1(I5225_out),
        .I2(I5226_out),
        .I3(I5227_out),
        .I4(I5228_out),
        .I5(I5229_out),
        .O(x_nl1_58));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_58_i_1
       (.I0(s[78]),
        .I1(s[79]),
        .I2(nl1_lut_57_i_2_n_0),
        .I3(nl1_lut_44_i_3_n_0),
        .I4(nl1_lut_42_i_2_n_0),
        .O(I5229_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_59
       (.I0(I5225_out),
        .I1(I5226_out),
        .I2(I5227_out),
        .I3(I5228_out),
        .I4(I5229_out),
        .I5(I5230_out),
        .O(x_nl1_59));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_59_i_1
       (.I0(s[40]),
        .I1(s[78]),
        .I2(nl1_lut_1_i_2_n_0),
        .I3(nl1_lut_57_i_2_n_0),
        .I4(nl1_lut_45_i_2_n_0),
        .O(I5230_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_5_i_1
       (.I0(nl1_lut_5_i_2_n_0),
        .I1(nl1_lut_5_i_3_n_0),
        .I2(nl1_lut_5_i_4_n_0),
        .I3(s[65]),
        .I4(nl1_lut_5_i_5_n_0),
        .I5(nl1_lut_3_i_2_n_0),
        .O(I546_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_5_i_2
       (.I0(s[57]),
        .I1(s[58]),
        .I2(nl1_lut_21_i_2_n_0),
        .I3(nl1_lut_21_i_5_n_0),
        .I4(nl1_lut_33_i_2_n_0),
        .I5(nl1_lut_37_i_2_n_0),
        .O(nl1_lut_5_i_2_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_5_i_3
       (.I0(nl1_lut_0_i_10_n_0),
        .I1(s[68]),
        .I2(s[67]),
        .I3(s[70]),
        .I4(s[69]),
        .O(nl1_lut_5_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_5_i_4
       (.I0(s[38]),
        .I1(s[37]),
        .O(nl1_lut_5_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_5_i_5
       (.I0(s[63]),
        .I1(s[64]),
        .O(nl1_lut_5_i_5_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_6
       (.I0(I530_out),
        .I1(I534_out),
        .I2(I538_out),
        .I3(I542_out),
        .I4(I546_out),
        .I5(I550_out),
        .O(x_nl1_6));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_60
       (.I0(I5226_out),
        .I1(I5227_out),
        .I2(I5228_out),
        .I3(I5229_out),
        .I4(I5230_out),
        .I5(I5231_out),
        .O(x_nl1_60));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_60_i_1
       (.I0(nl1_lut_11_i_2_n_0),
        .I1(s[25]),
        .I2(s[26]),
        .I3(nl1_lut_15_i_2_n_0),
        .I4(nl1_lut_42_i_2_n_0),
        .I5(nl1_lut_57_i_2_n_0),
        .O(I5231_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_61
       (.I0(I5227_out),
        .I1(I5228_out),
        .I2(I5229_out),
        .I3(I5230_out),
        .I4(I5231_out),
        .I5(I5232_out),
        .O(x_nl1_61));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_61_i_1
       (.I0(nl1_lut_61_i_2_n_0),
        .I1(s[37]),
        .I2(nl1_lut_3_i_2_n_0),
        .I3(nl1_lut_61_i_3_n_0),
        .I4(nl1_lut_61_i_4_n_0),
        .I5(nl1_lut_61_i_5_n_0),
        .O(I5232_out));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_61_i_2
       (.I0(s[35]),
        .I1(s[36]),
        .O(nl1_lut_61_i_2_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_61_i_3
       (.I0(s[31]),
        .I1(s[32]),
        .I2(s[34]),
        .I3(s[33]),
        .O(nl1_lut_61_i_3_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_61_i_4
       (.I0(nl1_lut_0_i_7_n_0),
        .I1(s[0]),
        .I2(s[1]),
        .I3(s[2]),
        .I4(nl1_lut_40_i_2_n_0),
        .I5(nl1_lut_67_i_2_n_0),
        .O(nl1_lut_61_i_4_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_61_i_5
       (.I0(s[76]),
        .I1(s[75]),
        .I2(s[71]),
        .I3(s[72]),
        .I4(s[73]),
        .I5(s[74]),
        .O(nl1_lut_61_i_5_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_62
       (.I0(I5228_out),
        .I1(I5229_out),
        .I2(I5230_out),
        .I3(I5231_out),
        .I4(I5232_out),
        .I5(I5233_out),
        .O(x_nl1_62));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_62_i_1
       (.I0(s[75]),
        .I1(nl1_lut_62_i_2_n_0),
        .I2(nl1_lut_44_i_3_n_0),
        .I3(nl1_lut_42_i_2_n_0),
        .O(I5233_out));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_62_i_2
       (.I0(s[74]),
        .I1(s[73]),
        .I2(s[72]),
        .I3(s[71]),
        .O(nl1_lut_62_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_63
       (.I0(I5229_out),
        .I1(I5230_out),
        .I2(I5231_out),
        .I3(I5232_out),
        .I4(I5233_out),
        .I5(I5234_out),
        .O(x_nl1_63));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_63_i_1
       (.I0(s[38]),
        .I1(nl1_lut_61_i_2_n_0),
        .I2(nl1_lut_62_i_2_n_0),
        .I3(nl1_lut_3_i_2_n_0),
        .I4(nl1_lut_61_i_3_n_0),
        .I5(nl1_lut_61_i_4_n_0),
        .O(I5234_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_64
       (.I0(I5230_out),
        .I1(I5231_out),
        .I2(I5232_out),
        .I3(I5233_out),
        .I4(I5234_out),
        .I5(I5235_out),
        .O(x_nl1_64));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_64_i_1
       (.I0(s[73]),
        .I1(s[71]),
        .I2(s[72]),
        .I3(nl1_lut_44_i_3_n_0),
        .I4(nl1_lut_42_i_2_n_0),
        .O(I5235_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_65
       (.I0(I5231_out),
        .I1(I5232_out),
        .I2(I5233_out),
        .I3(I5234_out),
        .I4(I5235_out),
        .I5(I5236_out),
        .O(x_nl1_65));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_65_i_1
       (.I0(s[35]),
        .I1(nl1_lut_5_i_4_n_0),
        .I2(nl1_lut_65_i_2_n_0),
        .I3(nl1_lut_3_i_2_n_0),
        .I4(nl1_lut_61_i_3_n_0),
        .I5(nl1_lut_61_i_4_n_0),
        .O(I5236_out));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_65_i_2
       (.I0(s[71]),
        .I1(s[72]),
        .O(nl1_lut_65_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_66
       (.I0(I5232_out),
        .I1(I5233_out),
        .I2(I5234_out),
        .I3(I5235_out),
        .I4(I5236_out),
        .I5(I5237_out),
        .O(x_nl1_66));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_66_i_1
       (.I0(nl1_lut_11_i_2_n_0),
        .I1(s[25]),
        .I2(s[26]),
        .I3(nl1_lut_15_i_2_n_0),
        .I4(nl1_lut_42_i_2_n_0),
        .I5(s[71]),
        .O(I5237_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_67
       (.I0(I5233_out),
        .I1(I5234_out),
        .I2(I5235_out),
        .I3(I5236_out),
        .I4(I5237_out),
        .I5(I5238_out),
        .O(x_nl1_67));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_67_i_1
       (.I0(s[36]),
        .I1(nl1_lut_5_i_4_n_0),
        .I2(nl1_lut_42_i_2_n_0),
        .I3(nl1_lut_67_i_2_n_0),
        .I4(nl1_lut_61_i_3_n_0),
        .I5(nl1_lut_3_i_2_n_0),
        .O(I5238_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_67_i_2
       (.I0(s[29]),
        .I1(s[30]),
        .I2(s[27]),
        .I3(s[28]),
        .I4(s[26]),
        .I5(s[25]),
        .O(nl1_lut_67_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_68
       (.I0(I5234_out),
        .I1(I5235_out),
        .I2(I5236_out),
        .I3(I5237_out),
        .I4(I5238_out),
        .I5(I5239_out),
        .O(x_nl1_68));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_68_i_1
       (.I0(s[69]),
        .I1(nl1_lut_0_i_13_n_0),
        .I2(s[67]),
        .I3(s[68]),
        .I4(nl1_lut_43_i_2_n_0),
        .O(I5239_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_69
       (.I0(I5235_out),
        .I1(I5236_out),
        .I2(I5237_out),
        .I3(I5238_out),
        .I4(I5239_out),
        .I5(I5240_out),
        .O(x_nl1_69));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_69_i_1
       (.I0(s[31]),
        .I1(s[32]),
        .I2(s[33]),
        .I3(nl1_lut_69_i_2_n_0),
        .I4(nl1_lut_7_i_2_n_0),
        .I5(nl1_lut_0_i_11_n_0),
        .O(I5240_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_69_i_2
       (.I0(nl1_lut_40_i_2_n_0),
        .I1(s[2]),
        .I2(s[1]),
        .I3(s[0]),
        .I4(nl1_lut_67_i_2_n_0),
        .O(nl1_lut_69_i_2_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_6_i_1
       (.I0(s[36]),
        .I1(s[38]),
        .I2(s[37]),
        .I3(nl1_lut_3_i_2_n_0),
        .I4(nl1_lut_0_i_9_n_0),
        .O(I550_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_7
       (.I0(I534_out),
        .I1(I538_out),
        .I2(I542_out),
        .I3(I546_out),
        .I4(I550_out),
        .I5(I554_out),
        .O(x_nl1_7));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_70
       (.I0(I5236_out),
        .I1(I5237_out),
        .I2(I5238_out),
        .I3(I5239_out),
        .I4(I5240_out),
        .I5(I5241_out),
        .O(x_nl1_70));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_70_i_1
       (.I0(s[67]),
        .I1(nl1_lut_0_i_13_n_0),
        .I2(nl1_lut_43_i_2_n_0),
        .O(I5241_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_71
       (.I0(I5237_out),
        .I1(I5238_out),
        .I2(I5239_out),
        .I3(I5240_out),
        .I4(I5241_out),
        .I5(I5242_out),
        .O(x_nl1_71));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_71_i_1
       (.I0(s[31]),
        .I1(s[32]),
        .I2(s[34]),
        .I3(nl1_lut_69_i_2_n_0),
        .I4(nl1_lut_7_i_2_n_0),
        .I5(nl1_lut_0_i_13_n_0),
        .O(I5242_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_72
       (.I0(I5238_out),
        .I1(I5239_out),
        .I2(I5240_out),
        .I3(I5241_out),
        .I4(I5242_out),
        .I5(I5243_out),
        .O(x_nl1_72));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_72_i_1
       (.I0(s[65]),
        .I1(s[63]),
        .I2(s[64]),
        .I3(nl1_lut_5_i_2_n_0),
        .I4(nl1_lut_43_i_2_n_0),
        .O(I5243_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_73
       (.I0(I5239_out),
        .I1(I5240_out),
        .I2(I5241_out),
        .I3(I5242_out),
        .I4(I5243_out),
        .I5(I5244_out),
        .O(x_nl1_73));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_73_i_1
       (.I0(s[31]),
        .I1(nl1_lut_5_i_5_n_0),
        .I2(nl1_lut_69_i_2_n_0),
        .I3(nl1_lut_9_i_2_n_0),
        .I4(s[34]),
        .I5(s[33]),
        .O(I5244_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_74
       (.I0(I5240_out),
        .I1(I5241_out),
        .I2(I5242_out),
        .I3(I5243_out),
        .I4(I5244_out),
        .I5(I5245_out),
        .O(x_nl1_74));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_74_i_1
       (.I0(nl1_lut_43_i_2_n_0),
        .I1(nl1_lut_5_i_2_n_0),
        .O(I5245_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_75
       (.I0(I5241_out),
        .I1(I5242_out),
        .I2(I5243_out),
        .I3(I5244_out),
        .I4(I5245_out),
        .I5(I5246_out),
        .O(x_nl1_75));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_75_i_1
       (.I0(s[95]),
        .I1(s[32]),
        .I2(nl1_lut_69_i_2_n_0),
        .I3(nl1_lut_9_i_2_n_0),
        .I4(s[34]),
        .I5(s[33]),
        .O(I5246_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_76
       (.I0(I5242_out),
        .I1(I5243_out),
        .I2(I5244_out),
        .I3(I5245_out),
        .I4(I5246_out),
        .I5(I5247_out),
        .O(x_nl1_76));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_76_i_1
       (.I0(s[61]),
        .I1(nl1_lut_17_i_3_n_0),
        .I2(s[60]),
        .I3(s[59]),
        .I4(nl1_lut_43_i_2_n_0),
        .O(I5247_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_77
       (.I0(I5243_out),
        .I1(I5244_out),
        .I2(I5245_out),
        .I3(I5246_out),
        .I4(I5247_out),
        .I5(I5248_out),
        .O(x_nl1_77));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_77_i_1
       (.I0(s[29]),
        .I1(nl1_lut_77_i_2_n_0),
        .I2(nl1_lut_13_i_2_n_0),
        .I3(nl1_lut_77_i_3_n_0),
        .I4(s[26]),
        .I5(s[25]),
        .O(I5248_out));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_77_i_2
       (.I0(s[27]),
        .I1(s[28]),
        .O(nl1_lut_77_i_2_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_77_i_3
       (.I0(nl1_lut_40_i_2_n_0),
        .I1(s[2]),
        .I2(s[1]),
        .I3(s[0]),
        .I4(nl1_lut_11_i_2_n_0),
        .O(nl1_lut_77_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_78
       (.I0(I5244_out),
        .I1(I5245_out),
        .I2(I5246_out),
        .I3(I5247_out),
        .I4(I5248_out),
        .I5(I5249_out),
        .O(x_nl1_78));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_78_i_1
       (.I0(s[59]),
        .I1(nl1_lut_17_i_3_n_0),
        .I2(nl1_lut_43_i_2_n_0),
        .O(I5249_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_79
       (.I0(I5245_out),
        .I1(I5246_out),
        .I2(I5247_out),
        .I3(I5248_out),
        .I4(I5249_out),
        .I5(I5250_out),
        .O(x_nl1_79));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_79_i_1
       (.I0(s[30]),
        .I1(nl1_lut_77_i_2_n_0),
        .I2(nl1_lut_17_i_3_n_0),
        .I3(nl1_lut_77_i_3_n_0),
        .I4(s[26]),
        .I5(s[25]),
        .O(I5250_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_7_i_1
       (.I0(s[66]),
        .I1(s[63]),
        .I2(s[64]),
        .I3(nl1_lut_7_i_2_n_0),
        .I4(nl1_lut_5_i_2_n_0),
        .I5(nl1_lut_5_i_3_n_0),
        .O(I554_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_7_i_2
       (.I0(nl1_lut_3_i_2_n_0),
        .I1(s[38]),
        .I2(s[37]),
        .I3(s[35]),
        .I4(s[36]),
        .O(nl1_lut_7_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_8
       (.I0(I538_out),
        .I1(I542_out),
        .I2(I546_out),
        .I3(I550_out),
        .I4(I554_out),
        .I5(I558_out),
        .O(x_nl1_8));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_80
       (.I0(I5246_out),
        .I1(I5247_out),
        .I2(I5248_out),
        .I3(I5249_out),
        .I4(I5250_out),
        .I5(I5251_out),
        .O(x_nl1_80));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_80_i_1
       (.I0(s[57]),
        .I1(s[55]),
        .I2(s[56]),
        .I3(nl1_lut_21_i_4_n_0),
        .I4(nl1_lut_43_i_2_n_0),
        .O(I5251_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_81
       (.I0(I5247_out),
        .I1(I5248_out),
        .I2(I5249_out),
        .I3(I5250_out),
        .I4(I5251_out),
        .I5(I5252_out),
        .O(x_nl1_81));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_81_i_1
       (.I0(nl1_lut_21_i_2_n_0),
        .I1(s[27]),
        .I2(nl1_lut_77_i_3_n_0),
        .I3(nl1_lut_81_i_2_n_0),
        .I4(nl1_lut_21_i_4_n_0),
        .I5(nl1_lut_81_i_3_n_0),
        .O(I5252_out));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_81_i_2
       (.I0(s[25]),
        .I1(s[26]),
        .O(nl1_lut_81_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_81_i_3
       (.I0(s[29]),
        .I1(s[30]),
        .O(nl1_lut_81_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_82
       (.I0(I5248_out),
        .I1(I5249_out),
        .I2(I5250_out),
        .I3(I5251_out),
        .I4(I5252_out),
        .I5(I5253_out),
        .O(x_nl1_82));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_82_i_1
       (.I0(s[55]),
        .I1(nl1_lut_21_i_4_n_0),
        .I2(nl1_lut_43_i_2_n_0),
        .O(I5253_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_83
       (.I0(I5249_out),
        .I1(I5250_out),
        .I2(I5251_out),
        .I3(I5252_out),
        .I4(I5253_out),
        .I5(I5254_out),
        .O(x_nl1_83));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_83_i_1
       (.I0(s[28]),
        .I1(nl1_lut_21_i_4_n_0),
        .I2(nl1_lut_81_i_3_n_0),
        .I3(nl1_lut_77_i_3_n_0),
        .I4(s[26]),
        .I5(s[25]),
        .O(I5254_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_84
       (.I0(I5250_out),
        .I1(I5251_out),
        .I2(I5252_out),
        .I3(I5253_out),
        .I4(I5254_out),
        .I5(I5255_out),
        .O(x_nl1_84));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_84_i_1
       (.I0(s[53]),
        .I1(nl1_lut_33_i_2_n_0),
        .I2(s[52]),
        .I3(s[51]),
        .I4(nl1_lut_43_i_2_n_0),
        .O(I5255_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_85
       (.I0(I5251_out),
        .I1(I5252_out),
        .I2(I5253_out),
        .I3(I5254_out),
        .I4(I5255_out),
        .I5(I5256_out),
        .O(x_nl1_85));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_85_i_1
       (.I0(s[25]),
        .I1(nl1_lut_15_i_2_n_0),
        .I2(nl1_lut_77_i_3_n_0),
        .I3(nl1_lut_33_i_2_n_0),
        .I4(s[52]),
        .I5(s[51]),
        .O(I5256_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_86
       (.I0(I5252_out),
        .I1(I5253_out),
        .I2(I5254_out),
        .I3(I5255_out),
        .I4(I5256_out),
        .I5(I5257_out),
        .O(x_nl1_86));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_86_i_1
       (.I0(s[51]),
        .I1(s[50]),
        .I2(s[49]),
        .I3(s[48]),
        .I4(s[47]),
        .I5(nl1_lut_43_i_2_n_0),
        .O(I5257_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_87
       (.I0(I5253_out),
        .I1(I5254_out),
        .I2(I5255_out),
        .I3(I5256_out),
        .I4(I5257_out),
        .I5(I5258_out),
        .O(x_nl1_87));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_87_i_1
       (.I0(s[26]),
        .I1(nl1_lut_33_i_2_n_0),
        .I2(nl1_lut_15_i_2_n_0),
        .I3(nl1_lut_77_i_3_n_0),
        .O(I5258_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_88
       (.I0(I5254_out),
        .I1(I5255_out),
        .I2(I5256_out),
        .I3(I5257_out),
        .I4(I5258_out),
        .I5(I5259_out),
        .O(x_nl1_88));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_88_i_1
       (.I0(s[49]),
        .I1(s[47]),
        .I2(s[48]),
        .I3(nl1_lut_43_i_2_n_0),
        .O(I5259_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_89
       (.I0(I5255_out),
        .I1(I5256_out),
        .I2(I5257_out),
        .I3(I5258_out),
        .I4(I5259_out),
        .I5(I5260_out),
        .O(x_nl1_89));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_89_i_1
       (.I0(nl1_lut_89_i_2_n_0),
        .I1(s[2]),
        .I2(s[1]),
        .I3(s[0]),
        .I4(nl1_lut_89_i_3_n_0),
        .I5(nl1_lut_44_i_3_n_0),
        .O(I5260_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_89_i_2
       (.I0(nl1_lut_29_i_5_n_0),
        .I1(nl1_lut_34_i_3_n_0),
        .I2(s[48]),
        .I3(s[47]),
        .I4(s[23]),
        .I5(nl1_lut_89_i_4_n_0),
        .O(nl1_lut_89_i_2_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_89_i_3
       (.I0(s[4]),
        .I1(s[6]),
        .I2(s[7]),
        .I3(s[8]),
        .I4(s[5]),
        .I5(s[3]),
        .O(nl1_lut_89_i_3_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_89_i_4
       (.I0(s[18]),
        .I1(s[19]),
        .I2(s[20]),
        .I3(s[22]),
        .I4(s[21]),
        .O(nl1_lut_89_i_4_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_8_i_1
       (.I0(s[34]),
        .I1(nl1_lut_7_i_2_n_0),
        .I2(nl1_lut_0_i_9_n_0),
        .O(I558_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_9
       (.I0(I542_out),
        .I1(I546_out),
        .I2(I550_out),
        .I3(I554_out),
        .I4(I558_out),
        .I5(I562_out),
        .O(x_nl1_9));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_90
       (.I0(I5256_out),
        .I1(I5257_out),
        .I2(I5258_out),
        .I3(I5259_out),
        .I4(I5260_out),
        .I5(I5261_out),
        .O(x_nl1_90));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_90_i_1
       (.I0(nl1_lut_43_i_2_n_0),
        .I1(s[47]),
        .O(I5261_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_9_i_1
       (.I0(s[63]),
        .I1(s[65]),
        .I2(s[66]),
        .I3(nl1_lut_5_i_3_n_0),
        .I4(nl1_lut_9_i_2_n_0),
        .I5(nl1_lut_9_i_3_n_0),
        .O(I562_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_9_i_2
       (.I0(s[36]),
        .I1(s[35]),
        .I2(s[37]),
        .I3(s[38]),
        .I4(nl1_lut_3_i_2_n_0),
        .I5(nl1_lut_5_i_2_n_0),
        .O(nl1_lut_9_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_9_i_3
       (.I0(s[33]),
        .I1(s[34]),
        .O(nl1_lut_9_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_10
       (.I0(x_nl1_10),
        .I1(x_nl1_9),
        .I2(x_nl1_8),
        .I3(x_nl1_7),
        .I4(x_nl1_6),
        .I5(x_nl1_5),
        .O(x_nl2_10));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_11
       (.I0(x_nl1_11),
        .I1(x_nl1_10),
        .I2(x_nl1_9),
        .I3(x_nl1_8),
        .I4(x_nl1_7),
        .I5(x_nl1_6),
        .O(x_nl2_11));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_12
       (.I0(x_nl1_12),
        .I1(x_nl1_11),
        .I2(x_nl1_10),
        .I3(x_nl1_9),
        .I4(x_nl1_8),
        .I5(x_nl1_7),
        .O(x_nl2_12));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_13
       (.I0(x_nl1_13),
        .I1(x_nl1_12),
        .I2(x_nl1_11),
        .I3(x_nl1_10),
        .I4(x_nl1_9),
        .I5(x_nl1_8),
        .O(x_nl2_13));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_14
       (.I0(x_nl1_14),
        .I1(x_nl1_13),
        .I2(x_nl1_12),
        .I3(x_nl1_11),
        .I4(x_nl1_10),
        .I5(x_nl1_9),
        .O(x_nl2_14));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_15
       (.I0(x_nl1_15),
        .I1(x_nl1_14),
        .I2(x_nl1_13),
        .I3(x_nl1_12),
        .I4(x_nl1_11),
        .I5(x_nl1_10),
        .O(x_nl2_15));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_16
       (.I0(x_nl1_16),
        .I1(x_nl1_15),
        .I2(x_nl1_14),
        .I3(x_nl1_13),
        .I4(x_nl1_12),
        .I5(x_nl1_11),
        .O(x_nl2_16));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_17
       (.I0(x_nl1_17),
        .I1(x_nl1_16),
        .I2(x_nl1_15),
        .I3(x_nl1_14),
        .I4(x_nl1_13),
        .I5(x_nl1_12),
        .O(x_nl2_17));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_18
       (.I0(x_nl1_18),
        .I1(x_nl1_17),
        .I2(x_nl1_16),
        .I3(x_nl1_15),
        .I4(x_nl1_14),
        .I5(x_nl1_13),
        .O(x_nl2_18));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_19
       (.I0(x_nl1_19),
        .I1(x_nl1_18),
        .I2(x_nl1_17),
        .I3(x_nl1_16),
        .I4(x_nl1_15),
        .I5(x_nl1_14),
        .O(x_nl2_19));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_20
       (.I0(x_nl1_20),
        .I1(x_nl1_19),
        .I2(x_nl1_18),
        .I3(x_nl1_17),
        .I4(x_nl1_16),
        .I5(x_nl1_15),
        .O(x_nl2_20));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_21
       (.I0(x_nl1_21),
        .I1(x_nl1_20),
        .I2(x_nl1_19),
        .I3(x_nl1_18),
        .I4(x_nl1_17),
        .I5(x_nl1_16),
        .O(x_nl2_21));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_22
       (.I0(x_nl1_22),
        .I1(x_nl1_21),
        .I2(x_nl1_20),
        .I3(x_nl1_19),
        .I4(x_nl1_18),
        .I5(x_nl1_17),
        .O(x_nl2_22));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_23
       (.I0(x_nl1_23),
        .I1(x_nl1_22),
        .I2(x_nl1_21),
        .I3(x_nl1_20),
        .I4(x_nl1_19),
        .I5(x_nl1_18),
        .O(x_nl2_23));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_24
       (.I0(x_nl1_24),
        .I1(x_nl1_23),
        .I2(x_nl1_22),
        .I3(x_nl1_21),
        .I4(x_nl1_20),
        .I5(x_nl1_19),
        .O(x_nl2_24));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_25
       (.I0(x_nl1_25),
        .I1(x_nl1_24),
        .I2(x_nl1_23),
        .I3(x_nl1_22),
        .I4(x_nl1_21),
        .I5(x_nl1_20),
        .O(x_nl2_25));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_26
       (.I0(x_nl1_26),
        .I1(x_nl1_25),
        .I2(x_nl1_24),
        .I3(x_nl1_23),
        .I4(x_nl1_22),
        .I5(x_nl1_21),
        .O(x_nl2_26));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_27
       (.I0(x_nl1_27),
        .I1(x_nl1_26),
        .I2(x_nl1_25),
        .I3(x_nl1_24),
        .I4(x_nl1_23),
        .I5(x_nl1_22),
        .O(x_nl2_27));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_28
       (.I0(x_nl1_28),
        .I1(x_nl1_27),
        .I2(x_nl1_26),
        .I3(x_nl1_25),
        .I4(x_nl1_24),
        .I5(x_nl1_23),
        .O(x_nl2_28));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_29
       (.I0(x_nl1_29),
        .I1(x_nl1_28),
        .I2(x_nl1_27),
        .I3(x_nl1_26),
        .I4(x_nl1_25),
        .I5(x_nl1_24),
        .O(x_nl2_29));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_30
       (.I0(x_nl1_30),
        .I1(x_nl1_29),
        .I2(x_nl1_28),
        .I3(x_nl1_27),
        .I4(x_nl1_26),
        .I5(x_nl1_25),
        .O(x_nl2_30));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_31
       (.I0(x_nl1_31),
        .I1(x_nl1_30),
        .I2(x_nl1_29),
        .I3(x_nl1_28),
        .I4(x_nl1_27),
        .I5(x_nl1_26),
        .O(x_nl2_31));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_32
       (.I0(x_nl1_32),
        .I1(x_nl1_31),
        .I2(x_nl1_30),
        .I3(x_nl1_29),
        .I4(x_nl1_28),
        .I5(x_nl1_27),
        .O(x_nl2_32));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_33
       (.I0(x_nl1_33),
        .I1(x_nl1_32),
        .I2(x_nl1_31),
        .I3(x_nl1_30),
        .I4(x_nl1_29),
        .I5(x_nl1_28),
        .O(x_nl2_33));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_34
       (.I0(x_nl1_34),
        .I1(x_nl1_33),
        .I2(x_nl1_32),
        .I3(x_nl1_31),
        .I4(x_nl1_30),
        .I5(x_nl1_29),
        .O(x_nl2_34));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_35
       (.I0(x_nl1_35),
        .I1(x_nl1_34),
        .I2(x_nl1_33),
        .I3(x_nl1_32),
        .I4(x_nl1_31),
        .I5(x_nl1_30),
        .O(x_nl2_35));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_36
       (.I0(x_nl1_36),
        .I1(x_nl1_35),
        .I2(x_nl1_34),
        .I3(x_nl1_33),
        .I4(x_nl1_32),
        .I5(x_nl1_31),
        .O(x_nl2_36));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_37
       (.I0(x_nl1_37),
        .I1(x_nl1_36),
        .I2(x_nl1_35),
        .I3(x_nl1_34),
        .I4(x_nl1_33),
        .I5(x_nl1_32),
        .O(x_nl2_37));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_38
       (.I0(x_nl1_38),
        .I1(x_nl1_37),
        .I2(x_nl1_36),
        .I3(x_nl1_35),
        .I4(x_nl1_34),
        .I5(x_nl1_33),
        .O(x_nl2_38));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_39
       (.I0(x_nl1_39),
        .I1(x_nl1_38),
        .I2(x_nl1_37),
        .I3(x_nl1_36),
        .I4(x_nl1_35),
        .I5(x_nl1_34),
        .O(x_nl2_39));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_40
       (.I0(x_nl1_40),
        .I1(x_nl1_39),
        .I2(x_nl1_38),
        .I3(x_nl1_37),
        .I4(x_nl1_36),
        .I5(x_nl1_35),
        .O(x_nl2_40));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_41
       (.I0(x_nl1_41),
        .I1(x_nl1_40),
        .I2(x_nl1_39),
        .I3(x_nl1_38),
        .I4(x_nl1_37),
        .I5(x_nl1_36),
        .O(x_nl2_41));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_42
       (.I0(x_nl1_42),
        .I1(x_nl1_41),
        .I2(x_nl1_40),
        .I3(x_nl1_39),
        .I4(x_nl1_38),
        .I5(x_nl1_37),
        .O(x_nl2_42));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_43
       (.I0(x_nl1_43),
        .I1(x_nl1_42),
        .I2(x_nl1_41),
        .I3(x_nl1_40),
        .I4(x_nl1_39),
        .I5(x_nl1_38),
        .O(x_nl2_43));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_44
       (.I0(x_nl1_44),
        .I1(x_nl1_43),
        .I2(x_nl1_42),
        .I3(x_nl1_41),
        .I4(x_nl1_40),
        .I5(x_nl1_39),
        .O(x_nl2_44));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_45
       (.I0(x_nl1_45),
        .I1(x_nl1_44),
        .I2(x_nl1_43),
        .I3(x_nl1_42),
        .I4(x_nl1_41),
        .I5(x_nl1_40),
        .O(x_nl2_45));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_46
       (.I0(x_nl1_46),
        .I1(x_nl1_45),
        .I2(x_nl1_44),
        .I3(x_nl1_43),
        .I4(x_nl1_42),
        .I5(x_nl1_41),
        .O(x_nl2_46));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_47
       (.I0(x_nl1_47),
        .I1(x_nl1_46),
        .I2(x_nl1_45),
        .I3(x_nl1_44),
        .I4(x_nl1_43),
        .I5(x_nl1_42),
        .O(x_nl2_47));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_48
       (.I0(x_nl1_48),
        .I1(x_nl1_47),
        .I2(x_nl1_46),
        .I3(x_nl1_45),
        .I4(x_nl1_44),
        .I5(x_nl1_43),
        .O(x_nl2_48));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_49
       (.I0(x_nl1_49),
        .I1(x_nl1_48),
        .I2(x_nl1_47),
        .I3(x_nl1_46),
        .I4(x_nl1_45),
        .I5(x_nl1_44),
        .O(x_nl2_49));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_5
       (.I0(x_nl1_5),
        .I1(x_nl1_4),
        .I2(x_nl1_3),
        .I3(x_nl1_2),
        .I4(x_nl1_1),
        .I5(x_nl1_0),
        .O(x_nl2_5));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_50
       (.I0(x_nl1_50),
        .I1(x_nl1_49),
        .I2(x_nl1_48),
        .I3(x_nl1_47),
        .I4(x_nl1_46),
        .I5(x_nl1_45),
        .O(x_nl2_50));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_51
       (.I0(x_nl1_51),
        .I1(x_nl1_50),
        .I2(x_nl1_49),
        .I3(x_nl1_48),
        .I4(x_nl1_47),
        .I5(x_nl1_46),
        .O(x_nl2_51));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_52
       (.I0(x_nl1_52),
        .I1(x_nl1_51),
        .I2(x_nl1_50),
        .I3(x_nl1_49),
        .I4(x_nl1_48),
        .I5(x_nl1_47),
        .O(x_nl2_52));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_53
       (.I0(x_nl1_53),
        .I1(x_nl1_52),
        .I2(x_nl1_51),
        .I3(x_nl1_50),
        .I4(x_nl1_49),
        .I5(x_nl1_48),
        .O(x_nl2_53));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_54
       (.I0(x_nl1_54),
        .I1(x_nl1_53),
        .I2(x_nl1_52),
        .I3(x_nl1_51),
        .I4(x_nl1_50),
        .I5(x_nl1_49),
        .O(x_nl2_54));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_55
       (.I0(x_nl1_55),
        .I1(x_nl1_54),
        .I2(x_nl1_53),
        .I3(x_nl1_52),
        .I4(x_nl1_51),
        .I5(x_nl1_50),
        .O(x_nl2_55));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_56
       (.I0(x_nl1_56),
        .I1(x_nl1_55),
        .I2(x_nl1_54),
        .I3(x_nl1_53),
        .I4(x_nl1_52),
        .I5(x_nl1_51),
        .O(x_nl2_56));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_57
       (.I0(x_nl1_57),
        .I1(x_nl1_56),
        .I2(x_nl1_55),
        .I3(x_nl1_54),
        .I4(x_nl1_53),
        .I5(x_nl1_52),
        .O(x_nl2_57));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_58
       (.I0(x_nl1_58),
        .I1(x_nl1_57),
        .I2(x_nl1_56),
        .I3(x_nl1_55),
        .I4(x_nl1_54),
        .I5(x_nl1_53),
        .O(x_nl2_58));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_59
       (.I0(x_nl1_59),
        .I1(x_nl1_58),
        .I2(x_nl1_57),
        .I3(x_nl1_56),
        .I4(x_nl1_55),
        .I5(x_nl1_54),
        .O(x_nl2_59));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_6
       (.I0(x_nl1_6),
        .I1(x_nl1_5),
        .I2(x_nl1_4),
        .I3(x_nl1_3),
        .I4(x_nl1_2),
        .I5(x_nl1_1),
        .O(x_nl2_6));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_60
       (.I0(x_nl1_60),
        .I1(x_nl1_59),
        .I2(x_nl1_58),
        .I3(x_nl1_57),
        .I4(x_nl1_56),
        .I5(x_nl1_55),
        .O(x_nl2_60));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_61
       (.I0(x_nl1_61),
        .I1(x_nl1_60),
        .I2(x_nl1_59),
        .I3(x_nl1_58),
        .I4(x_nl1_57),
        .I5(x_nl1_56),
        .O(x_nl2_61));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_62
       (.I0(x_nl1_62),
        .I1(x_nl1_61),
        .I2(x_nl1_60),
        .I3(x_nl1_59),
        .I4(x_nl1_58),
        .I5(x_nl1_57),
        .O(x_nl2_62));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_63
       (.I0(x_nl1_63),
        .I1(x_nl1_62),
        .I2(x_nl1_61),
        .I3(x_nl1_60),
        .I4(x_nl1_59),
        .I5(x_nl1_58),
        .O(x_nl2_63));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_64
       (.I0(x_nl1_64),
        .I1(x_nl1_63),
        .I2(x_nl1_62),
        .I3(x_nl1_61),
        .I4(x_nl1_60),
        .I5(x_nl1_59),
        .O(x_nl2_64));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_65
       (.I0(x_nl1_65),
        .I1(x_nl1_64),
        .I2(x_nl1_63),
        .I3(x_nl1_62),
        .I4(x_nl1_61),
        .I5(x_nl1_60),
        .O(x_nl2_65));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_66
       (.I0(x_nl1_66),
        .I1(x_nl1_65),
        .I2(x_nl1_64),
        .I3(x_nl1_63),
        .I4(x_nl1_62),
        .I5(x_nl1_61),
        .O(x_nl2_66));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_67
       (.I0(x_nl1_67),
        .I1(x_nl1_66),
        .I2(x_nl1_65),
        .I3(x_nl1_64),
        .I4(x_nl1_63),
        .I5(x_nl1_62),
        .O(x_nl2_67));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_68
       (.I0(x_nl1_68),
        .I1(x_nl1_67),
        .I2(x_nl1_66),
        .I3(x_nl1_65),
        .I4(x_nl1_64),
        .I5(x_nl1_63),
        .O(x_nl2_68));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_69
       (.I0(x_nl1_69),
        .I1(x_nl1_68),
        .I2(x_nl1_67),
        .I3(x_nl1_66),
        .I4(x_nl1_65),
        .I5(x_nl1_64),
        .O(x_nl2_69));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_7
       (.I0(x_nl1_7),
        .I1(x_nl1_6),
        .I2(x_nl1_5),
        .I3(x_nl1_4),
        .I4(x_nl1_3),
        .I5(x_nl1_2),
        .O(x_nl2_7));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_70
       (.I0(x_nl1_70),
        .I1(x_nl1_69),
        .I2(x_nl1_68),
        .I3(x_nl1_67),
        .I4(x_nl1_66),
        .I5(x_nl1_65),
        .O(x_nl2_70));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_71
       (.I0(x_nl1_71),
        .I1(x_nl1_70),
        .I2(x_nl1_69),
        .I3(x_nl1_68),
        .I4(x_nl1_67),
        .I5(x_nl1_66),
        .O(x_nl2_71));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_72
       (.I0(x_nl1_72),
        .I1(x_nl1_71),
        .I2(x_nl1_70),
        .I3(x_nl1_69),
        .I4(x_nl1_68),
        .I5(x_nl1_67),
        .O(x_nl2_72));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_73
       (.I0(x_nl1_73),
        .I1(x_nl1_72),
        .I2(x_nl1_71),
        .I3(x_nl1_70),
        .I4(x_nl1_69),
        .I5(x_nl1_68),
        .O(x_nl2_73));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_74
       (.I0(x_nl1_74),
        .I1(x_nl1_73),
        .I2(x_nl1_72),
        .I3(x_nl1_71),
        .I4(x_nl1_70),
        .I5(x_nl1_69),
        .O(x_nl2_74));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_75
       (.I0(x_nl1_75),
        .I1(x_nl1_74),
        .I2(x_nl1_73),
        .I3(x_nl1_72),
        .I4(x_nl1_71),
        .I5(x_nl1_70),
        .O(x_nl2_75));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_76
       (.I0(x_nl1_76),
        .I1(x_nl1_75),
        .I2(x_nl1_74),
        .I3(x_nl1_73),
        .I4(x_nl1_72),
        .I5(x_nl1_71),
        .O(x_nl2_76));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_77
       (.I0(x_nl1_77),
        .I1(x_nl1_76),
        .I2(x_nl1_75),
        .I3(x_nl1_74),
        .I4(x_nl1_73),
        .I5(x_nl1_72),
        .O(x_nl2_77));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_78
       (.I0(x_nl1_78),
        .I1(x_nl1_77),
        .I2(x_nl1_76),
        .I3(x_nl1_75),
        .I4(x_nl1_74),
        .I5(x_nl1_73),
        .O(x_nl2_78));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_79
       (.I0(x_nl1_79),
        .I1(x_nl1_78),
        .I2(x_nl1_77),
        .I3(x_nl1_76),
        .I4(x_nl1_75),
        .I5(x_nl1_74),
        .O(x_nl2_79));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_8
       (.I0(x_nl1_8),
        .I1(x_nl1_7),
        .I2(x_nl1_6),
        .I3(x_nl1_5),
        .I4(x_nl1_4),
        .I5(x_nl1_3),
        .O(x_nl2_8));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_80
       (.I0(x_nl1_80),
        .I1(x_nl1_79),
        .I2(x_nl1_78),
        .I3(x_nl1_77),
        .I4(x_nl1_76),
        .I5(x_nl1_75),
        .O(x_nl2_80));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_81
       (.I0(x_nl1_81),
        .I1(x_nl1_80),
        .I2(x_nl1_79),
        .I3(x_nl1_78),
        .I4(x_nl1_77),
        .I5(x_nl1_76),
        .O(x_nl2_81));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_82
       (.I0(x_nl1_82),
        .I1(x_nl1_81),
        .I2(x_nl1_80),
        .I3(x_nl1_79),
        .I4(x_nl1_78),
        .I5(x_nl1_77),
        .O(x_nl2_82));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_83
       (.I0(x_nl1_83),
        .I1(x_nl1_82),
        .I2(x_nl1_81),
        .I3(x_nl1_80),
        .I4(x_nl1_79),
        .I5(x_nl1_78),
        .O(x_nl2_83));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_84
       (.I0(x_nl1_84),
        .I1(x_nl1_83),
        .I2(x_nl1_82),
        .I3(x_nl1_81),
        .I4(x_nl1_80),
        .I5(x_nl1_79),
        .O(x_nl2_84));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_85
       (.I0(x_nl1_85),
        .I1(x_nl1_84),
        .I2(x_nl1_83),
        .I3(x_nl1_82),
        .I4(x_nl1_81),
        .I5(x_nl1_80),
        .O(x_nl2_85));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_86
       (.I0(x_nl1_86),
        .I1(x_nl1_85),
        .I2(x_nl1_84),
        .I3(x_nl1_83),
        .I4(x_nl1_82),
        .I5(x_nl1_81),
        .O(x_nl2_86));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_87
       (.I0(x_nl1_87),
        .I1(x_nl1_86),
        .I2(x_nl1_85),
        .I3(x_nl1_84),
        .I4(x_nl1_83),
        .I5(x_nl1_82),
        .O(x_nl2_87));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_88
       (.I0(x_nl1_88),
        .I1(x_nl1_87),
        .I2(x_nl1_86),
        .I3(x_nl1_85),
        .I4(x_nl1_84),
        .I5(x_nl1_83),
        .O(x_nl2_88));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_89
       (.I0(x_nl1_89),
        .I1(x_nl1_88),
        .I2(x_nl1_87),
        .I3(x_nl1_86),
        .I4(x_nl1_85),
        .I5(x_nl1_84),
        .O(x_nl2_89));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_9
       (.I0(x_nl1_9),
        .I1(x_nl1_8),
        .I2(x_nl1_7),
        .I3(x_nl1_6),
        .I4(x_nl1_5),
        .I5(x_nl1_4),
        .O(x_nl2_9));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_90
       (.I0(x_nl1_90),
        .I1(x_nl1_89),
        .I2(x_nl1_88),
        .I3(x_nl1_87),
        .I4(x_nl1_86),
        .I5(x_nl1_85),
        .O(x_nl2_90));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_91
       (.I0(I5257_out),
        .I1(x_nl1_90),
        .I2(x_nl1_89),
        .I3(x_nl1_88),
        .I4(x_nl1_87),
        .I5(x_nl1_86),
        .O(x_nl2_91));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_92
       (.I0(I5258_out),
        .I1(I5257_out),
        .I2(x_nl1_90),
        .I3(x_nl1_89),
        .I4(x_nl1_88),
        .I5(x_nl1_87),
        .O(x_nl2_92));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_93
       (.I0(I5259_out),
        .I1(I5258_out),
        .I2(I5257_out),
        .I3(x_nl1_90),
        .I4(x_nl1_89),
        .I5(x_nl1_88),
        .O(x_nl2_93));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_94
       (.I0(I5260_out),
        .I1(I5259_out),
        .I2(I5258_out),
        .I3(I5257_out),
        .I4(x_nl1_90),
        .I5(x_nl1_89),
        .O(x_nl2_94));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_95
       (.I0(I5261_out),
        .I1(I5260_out),
        .I2(I5259_out),
        .I3(I5258_out),
        .I4(I5257_out),
        .I5(x_nl1_90),
        .O(x_nl2_95));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[0]_i_1 
       (.I0(a[0]),
        .I1(x_nl1_0),
        .I2(\counter_reg_reg_n_0_[0] ),
        .I3(load),
        .O(\x_reg[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[10]_i_1 
       (.I0(a[10]),
        .I1(x_nl2_10),
        .I2(p_0_in27_in),
        .I3(load),
        .O(\x_reg[10]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[11]_i_1 
       (.I0(a[11]),
        .I1(x_nl2_11),
        .I2(p_0_in31_in),
        .I3(load),
        .O(\x_reg[11]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[12]_i_1 
       (.I0(a[12]),
        .I1(p_0_in35_in),
        .I2(x_nl2_12),
        .I3(load),
        .O(\x_reg[12]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[13]_i_1 
       (.I0(a[13]),
        .I1(x_nl2_13),
        .I2(p_0_in39_in),
        .I3(load),
        .O(\x_reg[13]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[14]_i_1 
       (.I0(a[14]),
        .I1(x_nl2_14),
        .I2(p_0_in43_in),
        .I3(load),
        .O(\x_reg[14]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[15]_i_1 
       (.I0(a[15]),
        .I1(x_nl2_15),
        .I2(p_0_in47_in),
        .I3(load),
        .O(\x_reg[15]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[16]_i_1 
       (.I0(a[16]),
        .I1(x_nl2_16),
        .I2(p_0_in51_in),
        .I3(load),
        .O(\x_reg[16]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[17]_i_1 
       (.I0(a[17]),
        .I1(x_nl2_17),
        .I2(p_0_in55_in),
        .I3(load),
        .O(\x_reg[17]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[18]_i_1 
       (.I0(a[18]),
        .I1(x_nl2_18),
        .I2(p_0_in59_in),
        .I3(load),
        .O(\x_reg[18]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[19]_i_1 
       (.I0(a[19]),
        .I1(x_nl2_19),
        .I2(p_0_in63_in),
        .I3(load),
        .O(\x_reg[19]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[1]_i_1 
       (.I0(a[1]),
        .I1(x_nl1_1),
        .I2(p_0_in0_in),
        .I3(load),
        .O(\x_reg[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[20]_i_1 
       (.I0(a[20]),
        .I1(x_nl2_20),
        .I2(p_0_in67_in),
        .I3(load),
        .O(\x_reg[20]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[21]_i_1 
       (.I0(a[21]),
        .I1(x_nl2_21),
        .I2(p_0_in71_in),
        .I3(load),
        .O(\x_reg[21]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[22]_i_1 
       (.I0(a[22]),
        .I1(x_nl2_22),
        .I2(p_0_in75_in),
        .I3(load),
        .O(\x_reg[22]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[23]_i_1 
       (.I0(a[23]),
        .I1(x_nl2_23),
        .I2(p_0_in79_in),
        .I3(load),
        .O(\x_reg[23]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[24]_i_1 
       (.I0(a[24]),
        .I1(x_nl2_24),
        .I2(p_0_in83_in),
        .I3(load),
        .O(\x_reg[24]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[25]_i_1 
       (.I0(a[25]),
        .I1(x_nl2_25),
        .I2(p_0_in87_in),
        .I3(load),
        .O(\x_reg[25]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[26]_i_1 
       (.I0(a[26]),
        .I1(x_nl2_26),
        .I2(p_0_in91_in),
        .I3(load),
        .O(\x_reg[26]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[27]_i_1 
       (.I0(a[27]),
        .I1(x_nl2_27),
        .I2(p_0_in95_in),
        .I3(load),
        .O(\x_reg[27]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[28]_i_1 
       (.I0(a[28]),
        .I1(x_nl2_28),
        .I2(p_0_in99_in),
        .I3(load),
        .O(\x_reg[28]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[29]_i_1 
       (.I0(a[29]),
        .I1(x_nl2_29),
        .I2(p_0_in103_in),
        .I3(load),
        .O(\x_reg[29]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[2]_i_1 
       (.I0(a[2]),
        .I1(x_nl1_2),
        .I2(p_0_in2_in),
        .I3(load),
        .O(\x_reg[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[30]_i_1 
       (.I0(a[30]),
        .I1(x_nl2_30),
        .I2(p_0_in107_in),
        .I3(load),
        .O(\x_reg[30]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[31]_i_1 
       (.I0(a[31]),
        .I1(x_nl2_31),
        .I2(p_0_in111_in),
        .I3(load),
        .O(\x_reg[31]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[32]_i_1 
       (.I0(a[32]),
        .I1(x_nl2_32),
        .I2(p_0_in115_in),
        .I3(load),
        .O(\x_reg[32]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[33]_i_1 
       (.I0(a[33]),
        .I1(x_nl2_33),
        .I2(p_0_in119_in),
        .I3(load),
        .O(\x_reg[33]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[34]_i_1 
       (.I0(a[34]),
        .I1(x_nl2_34),
        .I2(p_0_in123_in),
        .I3(load),
        .O(\x_reg[34]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[35]_i_1 
       (.I0(a[35]),
        .I1(x_nl2_35),
        .I2(p_0_in127_in),
        .I3(load),
        .O(\x_reg[35]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[36]_i_1 
       (.I0(a[36]),
        .I1(x_nl2_36),
        .I2(p_0_in131_in),
        .I3(load),
        .O(\x_reg[36]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[37]_i_1 
       (.I0(a[37]),
        .I1(x_nl2_37),
        .I2(p_0_in135_in),
        .I3(load),
        .O(\x_reg[37]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[38]_i_1 
       (.I0(a[38]),
        .I1(x_nl2_38),
        .I2(p_0_in139_in),
        .I3(load),
        .O(\x_reg[38]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[39]_i_1 
       (.I0(a[39]),
        .I1(x_nl2_39),
        .I2(p_0_in143_in),
        .I3(load),
        .O(\x_reg[39]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[3]_i_1 
       (.I0(a[3]),
        .I1(x_nl1_3),
        .I2(p_0_in4_in),
        .I3(load),
        .O(\x_reg[3]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[40]_i_1 
       (.I0(a[40]),
        .I1(x_nl2_40),
        .I2(p_0_in147_in),
        .I3(load),
        .O(\x_reg[40]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[41]_i_1 
       (.I0(a[41]),
        .I1(x_nl2_41),
        .I2(p_0_in151_in),
        .I3(load),
        .O(\x_reg[41]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[42]_i_1 
       (.I0(a[42]),
        .I1(x_nl2_42),
        .I2(p_0_in155_in),
        .I3(load),
        .O(\x_reg[42]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[43]_i_1 
       (.I0(a[43]),
        .I1(x_nl2_43),
        .I2(p_0_in159_in),
        .I3(load),
        .O(\x_reg[43]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[44]_i_1 
       (.I0(a[44]),
        .I1(x_nl2_44),
        .I2(p_0_in163_in),
        .I3(load),
        .O(\x_reg[44]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[45]_i_1 
       (.I0(a[45]),
        .I1(x_nl2_45),
        .I2(p_0_in167_in),
        .I3(load),
        .O(\x_reg[45]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[46]_i_1 
       (.I0(a[46]),
        .I1(x_nl2_46),
        .I2(p_0_in171_in),
        .I3(load),
        .O(\x_reg[46]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[47]_i_1 
       (.I0(a[47]),
        .I1(x_nl2_47),
        .I2(p_0_in175_in),
        .I3(load),
        .O(\x_reg[47]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[48]_i_1 
       (.I0(a[48]),
        .I1(x_nl2_48),
        .I2(p_0_in179_in),
        .I3(load),
        .O(\x_reg[48]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[49]_i_1 
       (.I0(a[49]),
        .I1(x_nl2_49),
        .I2(p_0_in183_in),
        .I3(load),
        .O(\x_reg[49]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[4]_i_1 
       (.I0(a[4]),
        .I1(x_nl1_4),
        .I2(p_0_in6_in),
        .I3(load),
        .O(\x_reg[4]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[50]_i_1 
       (.I0(a[50]),
        .I1(x_nl2_50),
        .I2(p_0_in187_in),
        .I3(load),
        .O(\x_reg[50]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[51]_i_1 
       (.I0(a[51]),
        .I1(x_nl2_51),
        .I2(p_0_in191_in),
        .I3(load),
        .O(\x_reg[51]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[52]_i_1 
       (.I0(a[52]),
        .I1(x_nl2_52),
        .I2(p_0_in194_in),
        .I3(load),
        .O(\x_reg[52]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[53]_i_1 
       (.I0(a[53]),
        .I1(x_nl2_53),
        .I2(p_0_in197_in),
        .I3(load),
        .O(\x_reg[53]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[54]_i_1 
       (.I0(a[54]),
        .I1(x_nl2_54),
        .I2(p_0_in200_in),
        .I3(load),
        .O(\x_reg[54]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[55]_i_1 
       (.I0(a[55]),
        .I1(x_nl2_55),
        .I2(p_0_in203_in),
        .I3(load),
        .O(\x_reg[55]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[56]_i_1 
       (.I0(a[56]),
        .I1(x_nl2_56),
        .I2(p_0_in206_in),
        .I3(load),
        .O(\x_reg[56]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[57]_i_1 
       (.I0(a[57]),
        .I1(x_nl2_57),
        .I2(p_0_in209_in),
        .I3(load),
        .O(\x_reg[57]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[58]_i_1 
       (.I0(a[58]),
        .I1(x_nl2_58),
        .I2(p_0_in212_in),
        .I3(load),
        .O(\x_reg[58]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[59]_i_1 
       (.I0(a[59]),
        .I1(p_3_in),
        .I2(x_nl2_59),
        .I3(load),
        .O(\x_reg[59]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[5]_i_1 
       (.I0(a[5]),
        .I1(x_nl2_5),
        .I2(p_0_in12_in),
        .I3(load),
        .O(\x_reg[5]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[60]_i_1 
       (.I0(a[60]),
        .I1(p_2_in),
        .I2(x_nl2_60),
        .I3(load),
        .O(\x_reg[60]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[61]_i_1 
       (.I0(a[61]),
        .I1(x_nl2_61),
        .I2(p_0_in219_in),
        .I3(load),
        .O(\x_reg[61]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[62]_i_1 
       (.I0(a[62]),
        .I1(x_nl2_62),
        .I2(p_0_in),
        .I3(load),
        .O(\x_reg[62]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[63]_i_1 
       (.I0(a[63]),
        .I1(x_nl2_63),
        .I2(p_1_in),
        .I3(load),
        .O(\x_reg[63]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[64]_i_1 
       (.I0(a[64]),
        .I1(x_nl2_64),
        .I2(load),
        .O(\x_reg[64]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[65]_i_1 
       (.I0(a[65]),
        .I1(x_nl2_65),
        .I2(load),
        .O(\x_reg[65]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[66]_i_1 
       (.I0(a[66]),
        .I1(x_nl2_66),
        .I2(load),
        .O(\x_reg[66]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[67]_i_1 
       (.I0(a[67]),
        .I1(x_nl2_67),
        .I2(load),
        .O(\x_reg[67]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[68]_i_1 
       (.I0(a[68]),
        .I1(x_nl2_68),
        .I2(load),
        .O(\x_reg[68]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[69]_i_1 
       (.I0(a[69]),
        .I1(x_nl2_69),
        .I2(load),
        .O(\x_reg[69]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[6]_i_1 
       (.I0(a[6]),
        .I1(x_nl2_6),
        .I2(p_0_in15_in),
        .I3(load),
        .O(\x_reg[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[70]_i_1 
       (.I0(a[70]),
        .I1(x_nl2_70),
        .I2(load),
        .O(\x_reg[70]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[71]_i_1 
       (.I0(a[71]),
        .I1(x_nl2_71),
        .I2(load),
        .O(\x_reg[71]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[72]_i_1 
       (.I0(a[72]),
        .I1(x_nl2_72),
        .I2(load),
        .O(\x_reg[72]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[73]_i_1 
       (.I0(a[73]),
        .I1(x_nl2_73),
        .I2(load),
        .O(\x_reg[73]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[74]_i_1 
       (.I0(a[74]),
        .I1(x_nl2_74),
        .I2(load),
        .O(\x_reg[74]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[75]_i_1 
       (.I0(a[75]),
        .I1(x_nl2_75),
        .I2(load),
        .O(\x_reg[75]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[76]_i_1 
       (.I0(a[76]),
        .I1(x_nl2_76),
        .I2(load),
        .O(\x_reg[76]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[77]_i_1 
       (.I0(a[77]),
        .I1(x_nl2_77),
        .I2(load),
        .O(\x_reg[77]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[78]_i_1 
       (.I0(a[78]),
        .I1(x_nl2_78),
        .I2(load),
        .O(\x_reg[78]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[79]_i_1 
       (.I0(a[79]),
        .I1(x_nl2_79),
        .I2(load),
        .O(\x_reg[79]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[7]_i_1 
       (.I0(a[7]),
        .I1(x_nl2_7),
        .I2(p_0_in18_in),
        .I3(load),
        .O(\x_reg[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[80]_i_1 
       (.I0(a[80]),
        .I1(x_nl2_80),
        .I2(load),
        .O(\x_reg[80]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[81]_i_1 
       (.I0(a[81]),
        .I1(x_nl2_81),
        .I2(load),
        .O(\x_reg[81]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[82]_i_1 
       (.I0(a[82]),
        .I1(x_nl2_82),
        .I2(load),
        .O(\x_reg[82]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[83]_i_1 
       (.I0(a[83]),
        .I1(x_nl2_83),
        .I2(load),
        .O(\x_reg[83]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[84]_i_1 
       (.I0(a[84]),
        .I1(x_nl2_84),
        .I2(load),
        .O(\x_reg[84]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[85]_i_1 
       (.I0(a[85]),
        .I1(x_nl2_85),
        .I2(load),
        .O(\x_reg[85]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[86]_i_1 
       (.I0(a[86]),
        .I1(x_nl2_86),
        .I2(load),
        .O(\x_reg[86]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[87]_i_1 
       (.I0(a[87]),
        .I1(x_nl2_87),
        .I2(load),
        .O(\x_reg[87]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[88]_i_1 
       (.I0(a[88]),
        .I1(x_nl2_88),
        .I2(load),
        .O(\x_reg[88]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[89]_i_1 
       (.I0(a[89]),
        .I1(x_nl2_89),
        .I2(load),
        .O(\x_reg[89]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[8]_i_1 
       (.I0(a[8]),
        .I1(x_nl2_8),
        .I2(p_0_in21_in),
        .I3(load),
        .O(\x_reg[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[90]_i_1 
       (.I0(a[90]),
        .I1(x_nl2_90),
        .I2(load),
        .O(\x_reg[90]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[91]_i_1 
       (.I0(a[91]),
        .I1(x_nl2_91),
        .I2(load),
        .O(\x_reg[91]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[92]_i_1 
       (.I0(a[92]),
        .I1(x_nl2_92),
        .I2(load),
        .O(\x_reg[92]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[93]_i_1 
       (.I0(a[93]),
        .I1(x_nl2_93),
        .I2(load),
        .O(\x_reg[93]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[94]_i_1 
       (.I0(a[94]),
        .I1(x_nl2_94),
        .I2(load),
        .O(\x_reg[94]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \x_reg[95]_i_1 
       (.I0(en),
        .I1(load),
        .O(\x_reg[95]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT3 #(
    .INIT(8'hAC)) 
    \x_reg[95]_i_2 
       (.I0(a[95]),
        .I1(x_nl2_95),
        .I2(load),
        .O(\x_reg[95]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[9]_i_1 
       (.I0(a[9]),
        .I1(x_nl2_9),
        .I2(p_0_in24_in),
        .I3(load),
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
