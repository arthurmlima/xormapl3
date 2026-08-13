// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (lin64) Build 6299465 Fri Nov 14 12:34:56 MST 2025
// Date        : Thu Aug 13 14:12:07 2026
// Host        : arthur-Precision-5820-Tower-X-Series running 64-bit Ubuntu 22.04.5 LTS
// Command     : write_verilog -force -mode timesim -rename_top xormap_post -sdf_anno true -sdf_file
//               /home/arthur/xormapverilog/results/proposals/vivado_route/k64_nlctr/post_timesim.sdf
//               /home/arthur/xormapverilog/results/proposals/vivado_route/k64_nlctr/post_timesim.v
// Design      : Ben_xormap_64_nlctr
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7z007sclg225-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

(* ECO_CHECKSUM = "22028358" *) 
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
  wire I5;
  wire I5102_out;
  wire I5106_out;
  wire I5110_out;
  wire I5114_out;
  wire I5118_out;
  wire I5121_out;
  wire I5124_out;
  wire I5127_out;
  wire I5130_out;
  wire I5133_out;
  wire I5136_out;
  wire I5139_out;
  wire I5142_out;
  wire I5145_out;
  wire I5148_out;
  wire I5151_out;
  wire I5154_out;
  wire I5157_out;
  wire I5160_out;
  wire I5163_out;
  wire I5166_out;
  wire I5169_out;
  wire I5172_out;
  wire I5175_out;
  wire I5178_out;
  wire I5181_out;
  wire I5184_out;
  wire I5187_out;
  wire I5190_out;
  wire I5192_out;
  wire I5194_out;
  wire I5197_out;
  wire I5199_out;
  wire I5200_out;
  wire I5201_out;
  wire I5202_out;
  wire I5203_out;
  wire I5204_out;
  wire I528_out;
  wire I531_out;
  wire I535_out;
  wire I538_out;
  wire I542_out;
  wire I545_out;
  wire I549_out;
  wire I552_out;
  wire I556_out;
  wire I559_out;
  wire I563_out;
  wire I566_out;
  wire I570_out;
  wire I574_out;
  wire I578_out;
  wire I582_out;
  wire I586_out;
  wire I590_out;
  wire I594_out;
  wire I598_out;
  wire [63:0]a;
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
  wire nl1_lut_0_i_7_n_0;
  wire nl1_lut_0_i_8_n_0;
  wire nl1_lut_0_i_9_n_0;
  wire nl1_lut_10_i_2_n_0;
  wire nl1_lut_10_i_3_n_0;
  wire nl1_lut_10_i_4_n_0;
  wire nl1_lut_11_i_2_n_0;
  wire nl1_lut_11_i_3_n_0;
  wire nl1_lut_11_i_4_n_0;
  wire nl1_lut_13_i_2_n_0;
  wire nl1_lut_15_i_2_n_0;
  wire nl1_lut_16_i_2_n_0;
  wire nl1_lut_17_i_2_n_0;
  wire nl1_lut_19_i_2_n_0;
  wire nl1_lut_19_i_3_n_0;
  wire nl1_lut_1_i_2_n_0;
  wire nl1_lut_21_i_2_n_0;
  wire nl1_lut_23_i_2_n_0;
  wire nl1_lut_25_i_2_n_0;
  wire nl1_lut_26_i_2_n_0;
  wire nl1_lut_27_i_2_n_0;
  wire nl1_lut_27_i_3_n_0;
  wire nl1_lut_27_i_4_n_0;
  wire nl1_lut_27_i_5_n_0;
  wire nl1_lut_29_i_2_n_0;
  wire nl1_lut_2_i_2_n_0;
  wire nl1_lut_30_i_2_n_0;
  wire nl1_lut_31_i_2_n_0;
  wire nl1_lut_31_i_3_n_0;
  wire nl1_lut_32_i_2_n_0;
  wire nl1_lut_33_i_2_n_0;
  wire nl1_lut_33_i_3_n_0;
  wire nl1_lut_34_i_2_n_0;
  wire nl1_lut_35_i_2_n_0;
  wire nl1_lut_35_i_3_n_0;
  wire nl1_lut_36_i_2_n_0;
  wire nl1_lut_37_i_2_n_0;
  wire nl1_lut_3_i_2_n_0;
  wire nl1_lut_3_i_3_n_0;
  wire nl1_lut_41_i_2_n_0;
  wire nl1_lut_41_i_3_n_0;
  wire nl1_lut_43_i_2_n_0;
  wire nl1_lut_43_i_3_n_0;
  wire nl1_lut_43_i_4_n_0;
  wire nl1_lut_45_i_2_n_0;
  wire nl1_lut_47_i_2_n_0;
  wire nl1_lut_48_i_2_n_0;
  wire nl1_lut_51_i_2_n_0;
  wire nl1_lut_55_i_2_n_0;
  wire nl1_lut_5_i_2_n_0;
  wire nl1_lut_7_i_2_n_0;
  wire nl1_lut_8_i_2_n_0;
  wire nl1_lut_9_i_2_n_0;
  wire nl1_lut_9_i_3_n_0;
  wire p_0_in;
  wire p_0_in0_in;
  wire p_0_in103_in;
  wire p_0_in107_in;
  wire p_0_in111_in;
  wire p_0_in115_in;
  wire p_0_in119_in;
  wire p_0_in122_in;
  wire p_0_in125_in;
  wire p_0_in128_in;
  wire p_0_in12_in;
  wire p_0_in131_in;
  wire p_0_in134_in;
  wire p_0_in137_in;
  wire p_0_in140_in;
  wire p_0_in143_in;
  wire p_0_in146_in;
  wire p_0_in149_in;
  wire p_0_in152_in;
  wire p_0_in155_in;
  wire p_0_in158_in;
  wire p_0_in15_in;
  wire p_0_in161_in;
  wire p_0_in164_in;
  wire p_0_in167_in;
  wire p_0_in170_in;
  wire p_0_in173_in;
  wire p_0_in176_in;
  wire p_0_in179_in;
  wire p_0_in182_in;
  wire p_0_in185_in;
  wire p_0_in188_in;
  wire p_0_in18_in;
  wire p_0_in195_in;
  wire p_0_in20_in;
  wire p_0_in23_in;
  wire p_0_in25_in;
  wire p_0_in29_in;
  wire p_0_in2_in;
  wire p_0_in32_in;
  wire p_0_in36_in;
  wire p_0_in39_in;
  wire p_0_in43_in;
  wire p_0_in46_in;
  wire p_0_in4_in;
  wire p_0_in50_in;
  wire p_0_in53_in;
  wire p_0_in57_in;
  wire p_0_in60_in;
  wire p_0_in64_in;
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
  wire [63:0]p_1_in__0;
  wire p_2_in;
  wire p_3_in;
  wire rst;
  wire [63:0]s;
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
  wire x_nl1_6;
  wire x_nl1_7;
  wire x_nl1_8;
  wire x_nl1_9;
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
  wire x_nl2_7;
  wire x_nl2_8;
  wire x_nl2_9;
  wire \x_reg[63]_i_1_n_0 ;

initial begin
 $sdf_annotate("/home/arthur/xormapverilog/results/proposals/vivado_route/k64_nlctr/post_timesim.sdf",,,,"tool_control");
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
        .D(p_0_in23_in),
        .Q(p_0_in25_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[11] 
       (.C(clk),
        .CE(en),
        .D(p_0_in25_in),
        .Q(p_0_in29_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[12] 
       (.C(clk),
        .CE(en),
        .D(p_0_in29_in),
        .Q(p_0_in32_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[13] 
       (.C(clk),
        .CE(en),
        .D(p_0_in32_in),
        .Q(p_0_in36_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[14] 
       (.C(clk),
        .CE(en),
        .D(p_0_in36_in),
        .Q(p_0_in39_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[15] 
       (.C(clk),
        .CE(en),
        .D(p_0_in39_in),
        .Q(p_0_in43_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[16] 
       (.C(clk),
        .CE(en),
        .D(p_0_in43_in),
        .Q(p_0_in46_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[17] 
       (.C(clk),
        .CE(en),
        .D(p_0_in46_in),
        .Q(p_0_in50_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[18] 
       (.C(clk),
        .CE(en),
        .D(p_0_in50_in),
        .Q(p_0_in53_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[19] 
       (.C(clk),
        .CE(en),
        .D(p_0_in53_in),
        .Q(p_0_in57_in),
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
        .D(p_0_in57_in),
        .Q(p_0_in60_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[21] 
       (.C(clk),
        .CE(en),
        .D(p_0_in60_in),
        .Q(p_0_in64_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[22] 
       (.C(clk),
        .CE(en),
        .D(p_0_in64_in),
        .Q(p_0_in67_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[23] 
       (.C(clk),
        .CE(en),
        .D(p_0_in67_in),
        .Q(p_0_in71_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[24] 
       (.C(clk),
        .CE(en),
        .D(p_0_in71_in),
        .Q(p_0_in75_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[25] 
       (.C(clk),
        .CE(en),
        .D(p_0_in75_in),
        .Q(p_0_in79_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[26] 
       (.C(clk),
        .CE(en),
        .D(p_0_in79_in),
        .Q(p_0_in83_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[27] 
       (.C(clk),
        .CE(en),
        .D(p_0_in83_in),
        .Q(p_0_in87_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[28] 
       (.C(clk),
        .CE(en),
        .D(p_0_in87_in),
        .Q(p_0_in91_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[29] 
       (.C(clk),
        .CE(en),
        .D(p_0_in91_in),
        .Q(p_0_in95_in),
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
        .D(p_0_in95_in),
        .Q(p_0_in99_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[31] 
       (.C(clk),
        .CE(en),
        .D(p_0_in99_in),
        .Q(p_0_in103_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[32] 
       (.C(clk),
        .CE(en),
        .D(p_0_in103_in),
        .Q(p_0_in107_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[33] 
       (.C(clk),
        .CE(en),
        .D(p_0_in107_in),
        .Q(p_0_in111_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[34] 
       (.C(clk),
        .CE(en),
        .D(p_0_in111_in),
        .Q(p_0_in115_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[35] 
       (.C(clk),
        .CE(en),
        .D(p_0_in115_in),
        .Q(p_0_in119_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[36] 
       (.C(clk),
        .CE(en),
        .D(p_0_in119_in),
        .Q(p_0_in122_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[37] 
       (.C(clk),
        .CE(en),
        .D(p_0_in122_in),
        .Q(p_0_in125_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[38] 
       (.C(clk),
        .CE(en),
        .D(p_0_in125_in),
        .Q(p_0_in128_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[39] 
       (.C(clk),
        .CE(en),
        .D(p_0_in128_in),
        .Q(p_0_in131_in),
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
        .D(p_0_in131_in),
        .Q(p_0_in134_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[41] 
       (.C(clk),
        .CE(en),
        .D(p_0_in134_in),
        .Q(p_0_in137_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[42] 
       (.C(clk),
        .CE(en),
        .D(p_0_in137_in),
        .Q(p_0_in140_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[43] 
       (.C(clk),
        .CE(en),
        .D(p_0_in140_in),
        .Q(p_0_in143_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[44] 
       (.C(clk),
        .CE(en),
        .D(p_0_in143_in),
        .Q(p_0_in146_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[45] 
       (.C(clk),
        .CE(en),
        .D(p_0_in146_in),
        .Q(p_0_in149_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[46] 
       (.C(clk),
        .CE(en),
        .D(p_0_in149_in),
        .Q(p_0_in152_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[47] 
       (.C(clk),
        .CE(en),
        .D(p_0_in152_in),
        .Q(p_0_in155_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[48] 
       (.C(clk),
        .CE(en),
        .D(p_0_in155_in),
        .Q(p_0_in158_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[49] 
       (.C(clk),
        .CE(en),
        .D(p_0_in158_in),
        .Q(p_0_in161_in),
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
        .D(p_0_in161_in),
        .Q(p_0_in164_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[51] 
       (.C(clk),
        .CE(en),
        .D(p_0_in164_in),
        .Q(p_0_in167_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[52] 
       (.C(clk),
        .CE(en),
        .D(p_0_in167_in),
        .Q(p_0_in170_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[53] 
       (.C(clk),
        .CE(en),
        .D(p_0_in170_in),
        .Q(p_0_in173_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[54] 
       (.C(clk),
        .CE(en),
        .D(p_0_in173_in),
        .Q(p_0_in176_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[55] 
       (.C(clk),
        .CE(en),
        .D(p_0_in176_in),
        .Q(p_0_in179_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[56] 
       (.C(clk),
        .CE(en),
        .D(p_0_in179_in),
        .Q(p_0_in182_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[57] 
       (.C(clk),
        .CE(en),
        .D(p_0_in182_in),
        .Q(p_0_in185_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[58] 
       (.C(clk),
        .CE(en),
        .D(p_0_in185_in),
        .Q(p_0_in188_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[59] 
       (.C(clk),
        .CE(en),
        .D(p_0_in188_in),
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
        .Q(p_0_in195_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[62] 
       (.C(clk),
        .CE(en),
        .D(p_0_in195_in),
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
        .Q(p_0_in20_in),
        .R(\counter_reg[63]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \counter_reg_reg[9] 
       (.C(clk),
        .CE(en),
        .D(p_0_in20_in),
        .Q(p_0_in23_in),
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
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_0_i_1
       (.I0(s[31]),
        .I1(s[49]),
        .I2(nl1_lut_0_i_7_n_0),
        .I3(s[48]),
        .I4(s[46]),
        .I5(nl1_lut_0_i_8_n_0),
        .O(I0));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_0_i_10
       (.I0(s[47]),
        .I1(s[49]),
        .O(nl1_lut_0_i_10_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_0_i_11
       (.I0(s[31]),
        .I1(s[30]),
        .O(nl1_lut_0_i_11_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_0_i_12
       (.I0(nl1_lut_48_i_2_n_0),
        .I1(s[41]),
        .I2(s[40]),
        .I3(s[43]),
        .I4(s[42]),
        .O(nl1_lut_0_i_12_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_0_i_13
       (.I0(s[29]),
        .I1(s[28]),
        .I2(s[30]),
        .I3(s[31]),
        .O(nl1_lut_0_i_13_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_0_i_14
       (.I0(s[63]),
        .I1(s[61]),
        .I2(nl1_lut_10_i_3_n_0),
        .I3(s[62]),
        .I4(nl1_lut_0_i_15_n_0),
        .O(nl1_lut_0_i_14_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_0_i_15
       (.I0(s[49]),
        .I1(s[47]),
        .I2(s[46]),
        .I3(s[48]),
        .O(nl1_lut_0_i_15_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_0_i_2
       (.I0(nl1_lut_0_i_9_n_0),
        .I1(s[30]),
        .I2(s[31]),
        .O(I1));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_0_i_3
       (.I0(nl1_lut_0_i_8_n_0),
        .I1(nl1_lut_0_i_7_n_0),
        .I2(s[48]),
        .I3(s[29]),
        .I4(nl1_lut_0_i_10_n_0),
        .I5(nl1_lut_0_i_11_n_0),
        .O(I2));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_0_i_4
       (.I0(nl1_lut_0_i_9_n_0),
        .I1(s[31]),
        .I2(s[30]),
        .I3(s[28]),
        .I4(s[29]),
        .O(I3));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_0_i_5
       (.I0(s[44]),
        .I1(s[27]),
        .I2(nl1_lut_0_i_12_n_0),
        .I3(nl1_lut_0_i_13_n_0),
        .I4(nl1_lut_0_i_14_n_0),
        .O(I4));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_0_i_6
       (.I0(s[26]),
        .I1(s[27]),
        .I2(nl1_lut_0_i_13_n_0),
        .I3(nl1_lut_0_i_9_n_0),
        .O(I5));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_0_i_7
       (.I0(s[44]),
        .I1(s[45]),
        .I2(s[42]),
        .I3(s[43]),
        .I4(nl1_lut_47_i_2_n_0),
        .I5(nl1_lut_48_i_2_n_0),
        .O(nl1_lut_0_i_7_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_0_i_8
       (.I0(s[62]),
        .I1(nl1_lut_10_i_3_n_0),
        .I2(s[61]),
        .I3(s[63]),
        .O(nl1_lut_0_i_8_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_0_i_9
       (.I0(nl1_lut_10_i_4_n_0),
        .I1(s[63]),
        .I2(s[61]),
        .I3(nl1_lut_10_i_3_n_0),
        .I4(s[62]),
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
        .I5(I528_out),
        .O(x_nl1_1));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_10
       (.I0(I542_out),
        .I1(I545_out),
        .I2(I549_out),
        .I3(I552_out),
        .I4(I556_out),
        .I5(I559_out),
        .O(x_nl1_10));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_10_i_1
       (.I0(nl1_lut_10_i_2_n_0),
        .I1(s[62]),
        .I2(nl1_lut_10_i_3_n_0),
        .I3(s[61]),
        .I4(s[63]),
        .I5(nl1_lut_10_i_4_n_0),
        .O(I559_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_10_i_2
       (.I0(nl1_lut_7_i_2_n_0),
        .I1(s[16]),
        .I2(s[17]),
        .I3(nl1_lut_9_i_2_n_0),
        .I4(nl1_lut_0_i_13_n_0),
        .I5(nl1_lut_27_i_5_n_0),
        .O(nl1_lut_10_i_2_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_10_i_3
       (.I0(s[59]),
        .I1(s[57]),
        .I2(nl1_lut_34_i_2_n_0),
        .I3(s[56]),
        .I4(s[58]),
        .I5(s[60]),
        .O(nl1_lut_10_i_3_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_10_i_4
       (.I0(s[49]),
        .I1(s[47]),
        .I2(nl1_lut_41_i_3_n_0),
        .I3(nl1_lut_43_i_4_n_0),
        .I4(nl1_lut_11_i_3_n_0),
        .I5(nl1_lut_19_i_3_n_0),
        .O(nl1_lut_10_i_4_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_11
       (.I0(I545_out),
        .I1(I549_out),
        .I2(I552_out),
        .I3(I556_out),
        .I4(I559_out),
        .I5(I563_out),
        .O(x_nl1_11));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_11_i_1
       (.I0(s[38]),
        .I1(s[15]),
        .I2(nl1_lut_11_i_2_n_0),
        .I3(nl1_lut_11_i_3_n_0),
        .I4(s[37]),
        .I5(s[36]),
        .O(I563_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_11_i_2
       (.I0(nl1_lut_10_i_2_n_0),
        .I1(s[62]),
        .I2(nl1_lut_10_i_3_n_0),
        .I3(s[61]),
        .I4(s[63]),
        .I5(nl1_lut_11_i_4_n_0),
        .O(nl1_lut_11_i_2_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_11_i_3
       (.I0(s[35]),
        .I1(s[34]),
        .I2(s[32]),
        .I3(s[33]),
        .O(nl1_lut_11_i_3_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_11_i_4
       (.I0(nl1_lut_43_i_4_n_0),
        .I1(s[48]),
        .I2(s[46]),
        .I3(s[47]),
        .I4(s[49]),
        .O(nl1_lut_11_i_4_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_12
       (.I0(I549_out),
        .I1(I552_out),
        .I2(I556_out),
        .I3(I559_out),
        .I4(I563_out),
        .I5(I566_out),
        .O(x_nl1_12));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_12_i_1
       (.I0(I559_out),
        .I1(s[15]),
        .I2(s[14]),
        .O(I566_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_13
       (.I0(I552_out),
        .I1(I556_out),
        .I2(I559_out),
        .I3(I563_out),
        .I4(I566_out),
        .I5(I570_out),
        .O(x_nl1_13));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_13_i_1
       (.I0(s[39]),
        .I1(s[15]),
        .I2(s[14]),
        .I3(s[13]),
        .I4(nl1_lut_11_i_2_n_0),
        .I5(nl1_lut_13_i_2_n_0),
        .O(I570_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_13_i_2
       (.I0(s[33]),
        .I1(s[32]),
        .I2(s[34]),
        .I3(s[35]),
        .I4(s[37]),
        .I5(s[36]),
        .O(nl1_lut_13_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_14
       (.I0(I556_out),
        .I1(I559_out),
        .I2(I563_out),
        .I3(I566_out),
        .I4(I570_out),
        .I5(I574_out),
        .O(x_nl1_14));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_14_i_1
       (.I0(I559_out),
        .I1(s[12]),
        .I2(s[15]),
        .I3(s[14]),
        .I4(s[13]),
        .O(I574_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_15
       (.I0(I559_out),
        .I1(I563_out),
        .I2(I566_out),
        .I3(I570_out),
        .I4(I574_out),
        .I5(I578_out),
        .O(x_nl1_15));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_15_i_1
       (.I0(nl1_lut_11_i_3_n_0),
        .I1(s[36]),
        .I2(nl1_lut_11_i_2_n_0),
        .I3(s[39]),
        .I4(s[38]),
        .I5(nl1_lut_15_i_2_n_0),
        .O(I578_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_15_i_2
       (.I0(s[12]),
        .I1(s[15]),
        .I2(s[14]),
        .I3(s[13]),
        .I4(s[11]),
        .O(nl1_lut_15_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_16
       (.I0(I563_out),
        .I1(I566_out),
        .I2(I570_out),
        .I3(I574_out),
        .I4(I578_out),
        .I5(I582_out),
        .O(x_nl1_16));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_16_i_1
       (.I0(I559_out),
        .I1(nl1_lut_16_i_2_n_0),
        .O(I582_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_16_i_2
       (.I0(s[11]),
        .I1(s[13]),
        .I2(s[14]),
        .I3(s[15]),
        .I4(s[12]),
        .I5(s[10]),
        .O(nl1_lut_16_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_17
       (.I0(I566_out),
        .I1(I570_out),
        .I2(I574_out),
        .I3(I578_out),
        .I4(I582_out),
        .I5(I586_out),
        .O(x_nl1_17));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_17_i_1
       (.I0(nl1_lut_11_i_3_n_0),
        .I1(s[37]),
        .I2(nl1_lut_11_i_2_n_0),
        .I3(s[39]),
        .I4(s[38]),
        .I5(nl1_lut_17_i_2_n_0),
        .O(I586_out));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_17_i_2
       (.I0(nl1_lut_16_i_2_n_0),
        .I1(s[9]),
        .O(nl1_lut_17_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_18
       (.I0(I570_out),
        .I1(I574_out),
        .I2(I578_out),
        .I3(I582_out),
        .I4(I586_out),
        .I5(I590_out),
        .O(x_nl1_18));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_18_i_1
       (.I0(I559_out),
        .I1(s[8]),
        .I2(nl1_lut_16_i_2_n_0),
        .I3(s[9]),
        .O(I590_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_19
       (.I0(I574_out),
        .I1(I578_out),
        .I2(I582_out),
        .I3(I586_out),
        .I4(I590_out),
        .I5(I594_out),
        .O(x_nl1_19));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_19_i_1
       (.I0(s[34]),
        .I1(s[33]),
        .I2(s[32]),
        .I3(nl1_lut_19_i_2_n_0),
        .I4(nl1_lut_11_i_2_n_0),
        .I5(nl1_lut_19_i_3_n_0),
        .O(I594_out));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_19_i_2
       (.I0(s[8]),
        .I1(nl1_lut_16_i_2_n_0),
        .I2(s[9]),
        .I3(s[7]),
        .O(nl1_lut_19_i_2_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_19_i_3
       (.I0(s[38]),
        .I1(s[39]),
        .I2(s[37]),
        .I3(s[36]),
        .O(nl1_lut_19_i_3_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_1_i_1
       (.I0(s[25]),
        .I1(s[45]),
        .I2(nl1_lut_0_i_12_n_0),
        .I3(nl1_lut_0_i_14_n_0),
        .I4(nl1_lut_1_i_2_n_0),
        .O(I528_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_1_i_2
       (.I0(s[31]),
        .I1(s[30]),
        .I2(s[28]),
        .I3(s[29]),
        .I4(s[27]),
        .I5(s[26]),
        .O(nl1_lut_1_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_2
       (.I0(I2),
        .I1(I3),
        .I2(I4),
        .I3(I5),
        .I4(I528_out),
        .I5(I531_out),
        .O(x_nl1_2));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_20
       (.I0(I578_out),
        .I1(I582_out),
        .I2(I586_out),
        .I3(I590_out),
        .I4(I594_out),
        .I5(I598_out),
        .O(x_nl1_20));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_20_i_1
       (.I0(I559_out),
        .I1(s[6]),
        .I2(s[8]),
        .I3(nl1_lut_16_i_2_n_0),
        .I4(s[9]),
        .I5(s[7]),
        .O(I598_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_21
       (.I0(I582_out),
        .I1(I586_out),
        .I2(I590_out),
        .I3(I594_out),
        .I4(I598_out),
        .I5(I5102_out),
        .O(x_nl1_21));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_21_i_1
       (.I0(s[35]),
        .I1(s[33]),
        .I2(s[32]),
        .I3(nl1_lut_21_i_2_n_0),
        .I4(nl1_lut_11_i_2_n_0),
        .I5(nl1_lut_19_i_3_n_0),
        .O(I5102_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_21_i_2
       (.I0(s[6]),
        .I1(s[8]),
        .I2(nl1_lut_16_i_2_n_0),
        .I3(s[9]),
        .I4(s[7]),
        .I5(s[5]),
        .O(nl1_lut_21_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_22
       (.I0(I586_out),
        .I1(I590_out),
        .I2(I594_out),
        .I3(I598_out),
        .I4(I5102_out),
        .I5(I5106_out),
        .O(x_nl1_22));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_22_i_1
       (.I0(I559_out),
        .I1(s[4]),
        .I2(nl1_lut_21_i_2_n_0),
        .O(I5106_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_23
       (.I0(I590_out),
        .I1(I594_out),
        .I2(I598_out),
        .I3(I5102_out),
        .I4(I5106_out),
        .I5(I5110_out),
        .O(x_nl1_23));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_23_i_1
       (.I0(s[32]),
        .I1(s[34]),
        .I2(s[35]),
        .I3(nl1_lut_23_i_2_n_0),
        .I4(nl1_lut_11_i_2_n_0),
        .I5(nl1_lut_19_i_3_n_0),
        .O(I5110_out));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_23_i_2
       (.I0(s[4]),
        .I1(nl1_lut_21_i_2_n_0),
        .I2(s[3]),
        .O(nl1_lut_23_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_24
       (.I0(I594_out),
        .I1(I598_out),
        .I2(I5102_out),
        .I3(I5106_out),
        .I4(I5110_out),
        .I5(I5114_out),
        .O(x_nl1_24));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_24_i_1
       (.I0(I559_out),
        .I1(s[2]),
        .I2(s[4]),
        .I3(nl1_lut_21_i_2_n_0),
        .I4(s[3]),
        .O(I5114_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_25
       (.I0(I598_out),
        .I1(I5102_out),
        .I2(I5106_out),
        .I3(I5110_out),
        .I4(I5114_out),
        .I5(I5118_out),
        .O(x_nl1_25));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_25_i_1
       (.I0(s[33]),
        .I1(s[34]),
        .I2(s[35]),
        .I3(nl1_lut_25_i_2_n_0),
        .I4(nl1_lut_11_i_2_n_0),
        .I5(nl1_lut_19_i_3_n_0),
        .O(I5118_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_25_i_2
       (.I0(s[2]),
        .I1(s[4]),
        .I2(nl1_lut_21_i_2_n_0),
        .I3(s[3]),
        .I4(s[1]),
        .O(nl1_lut_25_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_26
       (.I0(I5102_out),
        .I1(I5106_out),
        .I2(I5110_out),
        .I3(I5114_out),
        .I4(I5118_out),
        .I5(I5121_out),
        .O(x_nl1_26));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_26_i_1
       (.I0(I559_out),
        .I1(nl1_lut_26_i_2_n_0),
        .O(I5121_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_26_i_2
       (.I0(s[1]),
        .I1(s[3]),
        .I2(nl1_lut_21_i_2_n_0),
        .I3(s[4]),
        .I4(s[2]),
        .I5(s[0]),
        .O(nl1_lut_26_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_27
       (.I0(I5106_out),
        .I1(I5110_out),
        .I2(I5114_out),
        .I3(I5118_out),
        .I4(I5121_out),
        .I5(I5124_out),
        .O(x_nl1_27));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_27_i_1
       (.I0(nl1_lut_27_i_2_n_0),
        .I1(nl1_lut_27_i_3_n_0),
        .I2(nl1_lut_10_i_4_n_0),
        .I3(nl1_lut_26_i_2_n_0),
        .I4(nl1_lut_27_i_4_n_0),
        .I5(nl1_lut_27_i_5_n_0),
        .O(I5124_out));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_27_i_2
       (.I0(s[29]),
        .I1(s[28]),
        .I2(s[30]),
        .O(nl1_lut_27_i_2_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_27_i_3
       (.I0(s[61]),
        .I1(nl1_lut_10_i_3_n_0),
        .I2(s[62]),
        .O(nl1_lut_27_i_3_n_0));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_27_i_4
       (.I0(s[19]),
        .I1(s[18]),
        .I2(s[17]),
        .I3(s[16]),
        .I4(nl1_lut_7_i_2_n_0),
        .O(nl1_lut_27_i_4_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_27_i_5
       (.I0(s[24]),
        .I1(s[25]),
        .I2(s[27]),
        .I3(s[26]),
        .O(nl1_lut_27_i_5_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_28
       (.I0(I5110_out),
        .I1(I5114_out),
        .I2(I5118_out),
        .I3(I5121_out),
        .I4(I5124_out),
        .I5(I5127_out),
        .O(x_nl1_28));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_28_i_1
       (.I0(nl1_lut_10_i_4_n_0),
        .I1(nl1_lut_26_i_2_n_0),
        .I2(nl1_lut_2_i_2_n_0),
        .I3(nl1_lut_27_i_4_n_0),
        .I4(s[61]),
        .I5(nl1_lut_10_i_3_n_0),
        .O(I5127_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_29
       (.I0(I5114_out),
        .I1(I5118_out),
        .I2(I5121_out),
        .I3(I5124_out),
        .I4(I5127_out),
        .I5(I5130_out),
        .O(x_nl1_29));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_29_i_1
       (.I0(nl1_lut_29_i_2_n_0),
        .I1(nl1_lut_10_i_3_n_0),
        .I2(nl1_lut_10_i_4_n_0),
        .I3(nl1_lut_26_i_2_n_0),
        .I4(nl1_lut_27_i_4_n_0),
        .I5(nl1_lut_27_i_5_n_0),
        .O(I5130_out));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_29_i_2
       (.I0(s[29]),
        .I1(s[28]),
        .I2(s[31]),
        .O(nl1_lut_29_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_2_i_1
       (.I0(nl1_lut_0_i_9_n_0),
        .I1(nl1_lut_2_i_2_n_0),
        .O(I531_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_2_i_2
       (.I0(s[26]),
        .I1(s[27]),
        .I2(s[25]),
        .I3(s[24]),
        .I4(nl1_lut_0_i_13_n_0),
        .O(nl1_lut_2_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_3
       (.I0(I3),
        .I1(I4),
        .I2(I5),
        .I3(I528_out),
        .I4(I531_out),
        .I5(I535_out),
        .O(x_nl1_3));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_30
       (.I0(I5118_out),
        .I1(I5121_out),
        .I2(I5124_out),
        .I3(I5127_out),
        .I4(I5130_out),
        .I5(I5133_out),
        .O(x_nl1_30));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_30_i_1
       (.I0(nl1_lut_10_i_4_n_0),
        .I1(nl1_lut_26_i_2_n_0),
        .I2(nl1_lut_2_i_2_n_0),
        .I3(nl1_lut_27_i_4_n_0),
        .I4(nl1_lut_30_i_2_n_0),
        .O(I5133_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_30_i_2
       (.I0(s[58]),
        .I1(s[56]),
        .I2(nl1_lut_34_i_2_n_0),
        .I3(s[57]),
        .I4(s[59]),
        .O(nl1_lut_30_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_31
       (.I0(I5121_out),
        .I1(I5124_out),
        .I2(I5127_out),
        .I3(I5130_out),
        .I4(I5133_out),
        .I5(I5136_out),
        .O(x_nl1_31));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_31_i_1
       (.I0(nl1_lut_31_i_2_n_0),
        .I1(nl1_lut_31_i_3_n_0),
        .I2(nl1_lut_10_i_4_n_0),
        .I3(nl1_lut_26_i_2_n_0),
        .I4(nl1_lut_27_i_4_n_0),
        .I5(nl1_lut_27_i_5_n_0),
        .O(I5136_out));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_31_i_2
       (.I0(s[30]),
        .I1(s[31]),
        .I2(s[28]),
        .O(nl1_lut_31_i_2_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_31_i_3
       (.I0(s[57]),
        .I1(nl1_lut_34_i_2_n_0),
        .I2(s[56]),
        .I3(s[58]),
        .O(nl1_lut_31_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_32
       (.I0(I5124_out),
        .I1(I5127_out),
        .I2(I5130_out),
        .I3(I5133_out),
        .I4(I5136_out),
        .I5(I5139_out),
        .O(x_nl1_32));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_32_i_1
       (.I0(nl1_lut_10_i_4_n_0),
        .I1(nl1_lut_26_i_2_n_0),
        .I2(nl1_lut_2_i_2_n_0),
        .I3(nl1_lut_27_i_4_n_0),
        .I4(nl1_lut_32_i_2_n_0),
        .O(I5139_out));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_32_i_2
       (.I0(s[56]),
        .I1(nl1_lut_34_i_2_n_0),
        .I2(s[57]),
        .O(nl1_lut_32_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_33
       (.I0(I5127_out),
        .I1(I5130_out),
        .I2(I5133_out),
        .I3(I5136_out),
        .I4(I5139_out),
        .I5(I5142_out),
        .O(x_nl1_33));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_33_i_1
       (.I0(nl1_lut_33_i_2_n_0),
        .I1(nl1_lut_33_i_3_n_0),
        .I2(nl1_lut_10_i_4_n_0),
        .I3(nl1_lut_26_i_2_n_0),
        .I4(nl1_lut_27_i_4_n_0),
        .I5(nl1_lut_27_i_5_n_0),
        .O(I5142_out));
  LUT3 #(
    .INIT(8'h96)) 
    nl1_lut_33_i_2
       (.I0(s[30]),
        .I1(s[31]),
        .I2(s[29]),
        .O(nl1_lut_33_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_33_i_3
       (.I0(nl1_lut_34_i_2_n_0),
        .I1(s[56]),
        .O(nl1_lut_33_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_34
       (.I0(I5130_out),
        .I1(I5133_out),
        .I2(I5136_out),
        .I3(I5139_out),
        .I4(I5142_out),
        .I5(I5145_out),
        .O(x_nl1_34));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_34_i_1
       (.I0(nl1_lut_10_i_4_n_0),
        .I1(nl1_lut_26_i_2_n_0),
        .I2(nl1_lut_2_i_2_n_0),
        .I3(nl1_lut_27_i_4_n_0),
        .I4(nl1_lut_34_i_2_n_0),
        .O(I5145_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_34_i_2
       (.I0(s[54]),
        .I1(s[52]),
        .I2(s[51]),
        .I3(s[50]),
        .I4(s[53]),
        .I5(s[55]),
        .O(nl1_lut_34_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_35
       (.I0(I5133_out),
        .I1(I5136_out),
        .I2(I5139_out),
        .I3(I5142_out),
        .I4(I5145_out),
        .I5(I5148_out),
        .O(x_nl1_35));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_35_i_1
       (.I0(nl1_lut_0_i_13_n_0),
        .I1(s[26]),
        .I2(nl1_lut_27_i_4_n_0),
        .I3(nl1_lut_26_i_2_n_0),
        .I4(nl1_lut_10_i_4_n_0),
        .I5(nl1_lut_35_i_2_n_0),
        .O(I5148_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_35_i_2
       (.I0(s[54]),
        .I1(s[52]),
        .I2(s[51]),
        .I3(s[50]),
        .I4(s[53]),
        .I5(nl1_lut_35_i_3_n_0),
        .O(nl1_lut_35_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_35_i_3
       (.I0(s[25]),
        .I1(s[24]),
        .O(nl1_lut_35_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_36
       (.I0(I5136_out),
        .I1(I5139_out),
        .I2(I5142_out),
        .I3(I5145_out),
        .I4(I5148_out),
        .I5(I5151_out),
        .O(x_nl1_36));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_36_i_1
       (.I0(nl1_lut_10_i_4_n_0),
        .I1(nl1_lut_26_i_2_n_0),
        .I2(nl1_lut_2_i_2_n_0),
        .I3(nl1_lut_27_i_4_n_0),
        .I4(nl1_lut_36_i_2_n_0),
        .O(I5151_out));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_36_i_2
       (.I0(s[52]),
        .I1(s[51]),
        .I2(s[50]),
        .I3(s[53]),
        .O(nl1_lut_36_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_37
       (.I0(I5139_out),
        .I1(I5142_out),
        .I2(I5145_out),
        .I3(I5148_out),
        .I4(I5151_out),
        .I5(I5154_out),
        .O(x_nl1_37));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_37_i_1
       (.I0(nl1_lut_0_i_13_n_0),
        .I1(s[27]),
        .I2(nl1_lut_27_i_4_n_0),
        .I3(nl1_lut_26_i_2_n_0),
        .I4(nl1_lut_10_i_4_n_0),
        .I5(nl1_lut_37_i_2_n_0),
        .O(I5154_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_37_i_2
       (.I0(s[52]),
        .I1(s[51]),
        .I2(s[50]),
        .I3(s[24]),
        .I4(s[25]),
        .O(nl1_lut_37_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_38
       (.I0(I5142_out),
        .I1(I5145_out),
        .I2(I5148_out),
        .I3(I5151_out),
        .I4(I5154_out),
        .I5(I5157_out),
        .O(x_nl1_38));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_38_i_1
       (.I0(nl1_lut_10_i_4_n_0),
        .I1(nl1_lut_26_i_2_n_0),
        .I2(nl1_lut_2_i_2_n_0),
        .I3(nl1_lut_27_i_4_n_0),
        .I4(s[50]),
        .I5(s[51]),
        .O(I5157_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_39
       (.I0(I5145_out),
        .I1(I5148_out),
        .I2(I5151_out),
        .I3(I5154_out),
        .I4(I5157_out),
        .I5(I5160_out),
        .O(x_nl1_39));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_39_i_1
       (.I0(s[50]),
        .I1(s[24]),
        .I2(nl1_lut_27_i_4_n_0),
        .I3(nl1_lut_26_i_2_n_0),
        .I4(nl1_lut_10_i_4_n_0),
        .I5(nl1_lut_1_i_2_n_0),
        .O(I5160_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_3_i_1
       (.I0(s[42]),
        .I1(s[23]),
        .I2(s[41]),
        .I3(s[40]),
        .I4(nl1_lut_3_i_2_n_0),
        .O(I535_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_3_i_2
       (.I0(nl1_lut_3_i_3_n_0),
        .I1(nl1_lut_0_i_15_n_0),
        .I2(s[62]),
        .I3(nl1_lut_10_i_3_n_0),
        .I4(s[61]),
        .I5(s[63]),
        .O(nl1_lut_3_i_2_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_3_i_3
       (.I0(nl1_lut_27_i_5_n_0),
        .I1(nl1_lut_0_i_13_n_0),
        .I2(nl1_lut_19_i_3_n_0),
        .I3(nl1_lut_11_i_3_n_0),
        .I4(s[45]),
        .I5(s[44]),
        .O(nl1_lut_3_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_4
       (.I0(I4),
        .I1(I5),
        .I2(I528_out),
        .I3(I531_out),
        .I4(I535_out),
        .I5(I538_out),
        .O(x_nl1_4));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_40
       (.I0(I5148_out),
        .I1(I5151_out),
        .I2(I5154_out),
        .I3(I5157_out),
        .I4(I5160_out),
        .I5(I5163_out),
        .O(x_nl1_40));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_40_i_1
       (.I0(nl1_lut_27_i_4_n_0),
        .I1(nl1_lut_2_i_2_n_0),
        .I2(nl1_lut_26_i_2_n_0),
        .I3(nl1_lut_10_i_4_n_0),
        .O(I5163_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_41
       (.I0(I5151_out),
        .I1(I5154_out),
        .I2(I5157_out),
        .I3(I5160_out),
        .I4(I5163_out),
        .I5(I5166_out),
        .O(x_nl1_41));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_41_i_1
       (.I0(nl1_lut_0_i_7_n_0),
        .I1(nl1_lut_1_i_2_n_0),
        .I2(nl1_lut_41_i_2_n_0),
        .I3(nl1_lut_27_i_4_n_0),
        .I4(nl1_lut_26_i_2_n_0),
        .I5(nl1_lut_41_i_3_n_0),
        .O(I5166_out));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_41_i_2
       (.I0(s[25]),
        .I1(s[47]),
        .O(nl1_lut_41_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_41_i_3
       (.I0(s[48]),
        .I1(s[46]),
        .O(nl1_lut_41_i_3_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_42
       (.I0(I5154_out),
        .I1(I5157_out),
        .I2(I5160_out),
        .I3(I5163_out),
        .I4(I5166_out),
        .I5(I5169_out),
        .O(x_nl1_42));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_42_i_1
       (.I0(s[47]),
        .I1(s[46]),
        .I2(nl1_lut_26_i_2_n_0),
        .I3(nl1_lut_2_i_2_n_0),
        .I4(nl1_lut_27_i_4_n_0),
        .I5(nl1_lut_0_i_7_n_0),
        .O(I5169_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_43
       (.I0(I5157_out),
        .I1(I5160_out),
        .I2(I5163_out),
        .I3(I5166_out),
        .I4(I5169_out),
        .I5(I5172_out),
        .O(x_nl1_43));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_43_i_1
       (.I0(s[22]),
        .I1(s[46]),
        .I2(nl1_lut_43_i_2_n_0),
        .I3(nl1_lut_26_i_2_n_0),
        .I4(nl1_lut_43_i_3_n_0),
        .I5(nl1_lut_43_i_4_n_0),
        .O(I5172_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_43_i_2
       (.I0(nl1_lut_2_i_2_n_0),
        .I1(nl1_lut_48_i_2_n_0),
        .I2(s[19]),
        .I3(s[18]),
        .I4(s[17]),
        .I5(s[16]),
        .O(nl1_lut_43_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_43_i_3
       (.I0(s[21]),
        .I1(s[20]),
        .O(nl1_lut_43_i_3_n_0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_43_i_4
       (.I0(s[41]),
        .I1(s[40]),
        .I2(s[43]),
        .I3(s[42]),
        .I4(s[45]),
        .I5(s[44]),
        .O(nl1_lut_43_i_4_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_44
       (.I0(I5160_out),
        .I1(I5163_out),
        .I2(I5166_out),
        .I3(I5169_out),
        .I4(I5172_out),
        .I5(I5175_out),
        .O(x_nl1_44));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_44_i_1
       (.I0(nl1_lut_0_i_7_n_0),
        .I1(nl1_lut_27_i_4_n_0),
        .I2(nl1_lut_2_i_2_n_0),
        .I3(nl1_lut_26_i_2_n_0),
        .O(I5175_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_45
       (.I0(I5163_out),
        .I1(I5166_out),
        .I2(I5169_out),
        .I3(I5172_out),
        .I4(I5175_out),
        .I5(I5178_out),
        .O(x_nl1_45));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_45_i_1
       (.I0(s[23]),
        .I1(s[44]),
        .I2(nl1_lut_43_i_2_n_0),
        .I3(nl1_lut_26_i_2_n_0),
        .I4(nl1_lut_43_i_3_n_0),
        .I5(nl1_lut_45_i_2_n_0),
        .O(I5178_out));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_45_i_2
       (.I0(s[42]),
        .I1(s[43]),
        .I2(s[40]),
        .I3(s[41]),
        .O(nl1_lut_45_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_46
       (.I0(I5166_out),
        .I1(I5169_out),
        .I2(I5172_out),
        .I3(I5175_out),
        .I4(I5178_out),
        .I5(I5181_out),
        .O(x_nl1_46));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_46_i_1
       (.I0(nl1_lut_0_i_12_n_0),
        .I1(nl1_lut_27_i_4_n_0),
        .I2(nl1_lut_2_i_2_n_0),
        .I3(nl1_lut_26_i_2_n_0),
        .O(I5181_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_47
       (.I0(I5169_out),
        .I1(I5172_out),
        .I2(I5175_out),
        .I3(I5178_out),
        .I4(I5181_out),
        .I5(I5184_out),
        .O(x_nl1_47));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_47_i_1
       (.I0(s[42]),
        .I1(s[20]),
        .I2(nl1_lut_43_i_2_n_0),
        .I3(nl1_lut_26_i_2_n_0),
        .I4(nl1_lut_5_i_2_n_0),
        .I5(nl1_lut_47_i_2_n_0),
        .O(I5184_out));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_47_i_2
       (.I0(s[41]),
        .I1(s[40]),
        .O(nl1_lut_47_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_48
       (.I0(I5172_out),
        .I1(I5175_out),
        .I2(I5178_out),
        .I3(I5181_out),
        .I4(I5184_out),
        .I5(I5187_out),
        .O(x_nl1_48));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_48_i_1
       (.I0(s[63]),
        .I1(s[41]),
        .I2(s[40]),
        .I3(nl1_lut_48_i_2_n_0),
        .I4(nl1_lut_26_i_2_n_0),
        .I5(nl1_lut_10_i_2_n_0),
        .O(I5187_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_48_i_2
       (.I0(s[36]),
        .I1(s[37]),
        .I2(s[39]),
        .I3(s[38]),
        .I4(nl1_lut_11_i_3_n_0),
        .O(nl1_lut_48_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_49
       (.I0(I5175_out),
        .I1(I5178_out),
        .I2(I5181_out),
        .I3(I5184_out),
        .I4(I5187_out),
        .I5(I5190_out),
        .O(x_nl1_49));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_49_i_1
       (.I0(s[40]),
        .I1(s[21]),
        .I2(s[22]),
        .I3(s[23]),
        .I4(nl1_lut_43_i_2_n_0),
        .I5(nl1_lut_26_i_2_n_0),
        .O(I5190_out));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_4_i_1
       (.I0(s[22]),
        .I1(s[23]),
        .I2(nl1_lut_2_i_2_n_0),
        .I3(nl1_lut_0_i_9_n_0),
        .O(I538_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_5
       (.I0(I5),
        .I1(I528_out),
        .I2(I531_out),
        .I3(I535_out),
        .I4(I538_out),
        .I5(I542_out),
        .O(x_nl1_5));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_50
       (.I0(I5178_out),
        .I1(I5181_out),
        .I2(I5184_out),
        .I3(I5187_out),
        .I4(I5190_out),
        .I5(I5192_out),
        .O(x_nl1_50));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_50_i_1
       (.I0(nl1_lut_27_i_4_n_0),
        .I1(nl1_lut_2_i_2_n_0),
        .I2(nl1_lut_26_i_2_n_0),
        .I3(nl1_lut_48_i_2_n_0),
        .O(I5192_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_51
       (.I0(I5181_out),
        .I1(I5184_out),
        .I2(I5187_out),
        .I3(I5190_out),
        .I4(I5192_out),
        .I5(I5194_out),
        .O(x_nl1_51));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_51_i_1
       (.I0(s[18]),
        .I1(s[38]),
        .I2(nl1_lut_8_i_2_n_0),
        .I3(nl1_lut_26_i_2_n_0),
        .I4(nl1_lut_51_i_2_n_0),
        .I5(nl1_lut_13_i_2_n_0),
        .O(I5194_out));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_51_i_2
       (.I0(s[17]),
        .I1(s[16]),
        .O(nl1_lut_51_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_52
       (.I0(I5184_out),
        .I1(I5187_out),
        .I2(I5190_out),
        .I3(I5192_out),
        .I4(I5194_out),
        .I5(I5197_out),
        .O(x_nl1_52));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_52_i_1
       (.I0(s[36]),
        .I1(s[37]),
        .I2(nl1_lut_11_i_3_n_0),
        .I3(nl1_lut_27_i_4_n_0),
        .I4(nl1_lut_2_i_2_n_0),
        .I5(nl1_lut_26_i_2_n_0),
        .O(I5197_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_53
       (.I0(I5187_out),
        .I1(I5190_out),
        .I2(I5192_out),
        .I3(I5194_out),
        .I4(I5197_out),
        .I5(I5199_out),
        .O(x_nl1_53));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_53_i_1
       (.I0(s[19]),
        .I1(s[36]),
        .I2(nl1_lut_8_i_2_n_0),
        .I3(nl1_lut_26_i_2_n_0),
        .I4(nl1_lut_11_i_3_n_0),
        .I5(nl1_lut_51_i_2_n_0),
        .O(I5199_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_54
       (.I0(I5190_out),
        .I1(I5192_out),
        .I2(I5194_out),
        .I3(I5197_out),
        .I4(I5199_out),
        .I5(I5200_out),
        .O(x_nl1_54));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_54_i_1
       (.I0(nl1_lut_27_i_4_n_0),
        .I1(nl1_lut_2_i_2_n_0),
        .I2(nl1_lut_26_i_2_n_0),
        .I3(nl1_lut_11_i_3_n_0),
        .O(I5200_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_55
       (.I0(I5192_out),
        .I1(I5194_out),
        .I2(I5197_out),
        .I3(I5199_out),
        .I4(I5200_out),
        .I5(I5201_out),
        .O(x_nl1_55));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_55_i_1
       (.I0(s[16]),
        .I1(s[34]),
        .I2(nl1_lut_8_i_2_n_0),
        .I3(nl1_lut_26_i_2_n_0),
        .I4(nl1_lut_55_i_2_n_0),
        .I5(nl1_lut_9_i_2_n_0),
        .O(I5201_out));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_55_i_2
       (.I0(s[33]),
        .I1(s[32]),
        .O(nl1_lut_55_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_56
       (.I0(I5194_out),
        .I1(I5197_out),
        .I2(I5199_out),
        .I3(I5200_out),
        .I4(I5201_out),
        .I5(I5202_out),
        .O(x_nl1_56));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_56_i_1
       (.I0(nl1_lut_27_i_4_n_0),
        .I1(nl1_lut_2_i_2_n_0),
        .I2(nl1_lut_26_i_2_n_0),
        .I3(s[32]),
        .I4(s[33]),
        .O(I5202_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_57
       (.I0(I5197_out),
        .I1(I5199_out),
        .I2(I5200_out),
        .I3(I5201_out),
        .I4(I5202_out),
        .I5(I5203_out),
        .O(x_nl1_57));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_57_i_1
       (.I0(s[32]),
        .I1(s[17]),
        .I2(s[19]),
        .I3(s[18]),
        .I4(nl1_lut_8_i_2_n_0),
        .I5(nl1_lut_26_i_2_n_0),
        .O(I5203_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_58
       (.I0(I5199_out),
        .I1(I5200_out),
        .I2(I5201_out),
        .I3(I5202_out),
        .I4(I5203_out),
        .I5(I5204_out),
        .O(x_nl1_58));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_58_i_1
       (.I0(nl1_lut_26_i_2_n_0),
        .I1(nl1_lut_2_i_2_n_0),
        .I2(nl1_lut_9_i_2_n_0),
        .I3(s[17]),
        .I4(s[16]),
        .I5(nl1_lut_7_i_2_n_0),
        .O(I5204_out));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_5_i_1
       (.I0(s[21]),
        .I1(s[43]),
        .I2(nl1_lut_3_i_2_n_0),
        .I3(nl1_lut_5_i_2_n_0),
        .I4(s[41]),
        .I5(s[40]),
        .O(I542_out));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_5_i_2
       (.I0(s[22]),
        .I1(s[23]),
        .O(nl1_lut_5_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_6
       (.I0(I528_out),
        .I1(I531_out),
        .I2(I535_out),
        .I3(I538_out),
        .I4(I542_out),
        .I5(I545_out),
        .O(x_nl1_6));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_6_i_1
       (.I0(s[20]),
        .I1(s[21]),
        .I2(s[23]),
        .I3(s[22]),
        .I4(nl1_lut_2_i_2_n_0),
        .I5(nl1_lut_0_i_9_n_0),
        .O(I545_out));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_7
       (.I0(I531_out),
        .I1(I535_out),
        .I2(I538_out),
        .I3(I542_out),
        .I4(I545_out),
        .I5(I549_out),
        .O(x_nl1_7));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_7_i_1
       (.I0(s[19]),
        .I1(s[40]),
        .I2(nl1_lut_3_i_2_n_0),
        .I3(s[43]),
        .I4(s[42]),
        .I5(nl1_lut_7_i_2_n_0),
        .O(I549_out));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_7_i_2
       (.I0(s[20]),
        .I1(s[21]),
        .I2(s[23]),
        .I3(s[22]),
        .O(nl1_lut_7_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_8
       (.I0(I535_out),
        .I1(I538_out),
        .I2(I542_out),
        .I3(I545_out),
        .I4(I549_out),
        .I5(I552_out),
        .O(x_nl1_8));
  LUT4 #(
    .INIT(16'h6996)) 
    nl1_lut_8_i_1
       (.I0(s[19]),
        .I1(s[18]),
        .I2(nl1_lut_8_i_2_n_0),
        .I3(nl1_lut_0_i_9_n_0),
        .O(I552_out));
  LUT5 #(
    .INIT(32'h96696996)) 
    nl1_lut_8_i_2
       (.I0(nl1_lut_2_i_2_n_0),
        .I1(s[22]),
        .I2(s[23]),
        .I3(s[21]),
        .I4(s[20]),
        .O(nl1_lut_8_i_2_n_0));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl1_lut_9
       (.I0(I538_out),
        .I1(I542_out),
        .I2(I545_out),
        .I3(I549_out),
        .I4(I552_out),
        .I5(I556_out),
        .O(x_nl1_9));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    nl1_lut_9_i_1
       (.I0(nl1_lut_7_i_2_n_0),
        .I1(nl1_lut_3_i_2_n_0),
        .I2(s[17]),
        .I3(s[41]),
        .I4(nl1_lut_9_i_2_n_0),
        .I5(nl1_lut_9_i_3_n_0),
        .O(I556_out));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_9_i_2
       (.I0(s[19]),
        .I1(s[18]),
        .O(nl1_lut_9_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    nl1_lut_9_i_3
       (.I0(s[43]),
        .I1(s[42]),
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
       (.I0(I5200_out),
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
       (.I0(I5201_out),
        .I1(I5200_out),
        .I2(x_nl1_58),
        .I3(x_nl1_57),
        .I4(x_nl1_56),
        .I5(x_nl1_55),
        .O(x_nl2_60));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_61
       (.I0(I5202_out),
        .I1(I5201_out),
        .I2(I5200_out),
        .I3(x_nl1_58),
        .I4(x_nl1_57),
        .I5(x_nl1_56),
        .O(x_nl2_61));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_62
       (.I0(I5203_out),
        .I1(I5202_out),
        .I2(I5201_out),
        .I3(I5200_out),
        .I4(x_nl1_58),
        .I5(x_nl1_57),
        .O(x_nl2_62));
  (* box_type = "PRIMITIVE" *) 
  LUT6 #(
    .INIT(64'hA695665596A9A95A)) 
    nl2_lut_63
       (.I0(I5204_out),
        .I1(I5203_out),
        .I2(I5202_out),
        .I3(I5201_out),
        .I4(I5200_out),
        .I5(x_nl1_58),
        .O(x_nl2_63));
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
    nl2_lut_9
       (.I0(x_nl1_9),
        .I1(x_nl1_8),
        .I2(x_nl1_7),
        .I3(x_nl1_6),
        .I4(x_nl1_5),
        .I5(x_nl1_4),
        .O(x_nl2_9));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[0]_i_1 
       (.I0(a[0]),
        .I1(\counter_reg_reg_n_0_[0] ),
        .I2(x_nl1_0),
        .I3(load),
        .O(p_1_in__0[0]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[10]_i_1 
       (.I0(a[10]),
        .I1(p_0_in25_in),
        .I2(x_nl2_10),
        .I3(load),
        .O(p_1_in__0[10]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[11]_i_1 
       (.I0(a[11]),
        .I1(p_0_in29_in),
        .I2(x_nl2_11),
        .I3(load),
        .O(p_1_in__0[11]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[12]_i_1 
       (.I0(a[12]),
        .I1(p_0_in32_in),
        .I2(x_nl2_12),
        .I3(load),
        .O(p_1_in__0[12]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[13]_i_1 
       (.I0(a[13]),
        .I1(p_0_in36_in),
        .I2(x_nl2_13),
        .I3(load),
        .O(p_1_in__0[13]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[14]_i_1 
       (.I0(a[14]),
        .I1(p_0_in39_in),
        .I2(x_nl2_14),
        .I3(load),
        .O(p_1_in__0[14]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[15]_i_1 
       (.I0(a[15]),
        .I1(p_0_in43_in),
        .I2(x_nl2_15),
        .I3(load),
        .O(p_1_in__0[15]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[16]_i_1 
       (.I0(a[16]),
        .I1(p_0_in46_in),
        .I2(x_nl2_16),
        .I3(load),
        .O(p_1_in__0[16]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[17]_i_1 
       (.I0(a[17]),
        .I1(p_0_in50_in),
        .I2(x_nl2_17),
        .I3(load),
        .O(p_1_in__0[17]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[18]_i_1 
       (.I0(a[18]),
        .I1(p_0_in53_in),
        .I2(x_nl2_18),
        .I3(load),
        .O(p_1_in__0[18]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[19]_i_1 
       (.I0(a[19]),
        .I1(p_0_in57_in),
        .I2(x_nl2_19),
        .I3(load),
        .O(p_1_in__0[19]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[1]_i_1 
       (.I0(a[1]),
        .I1(p_0_in0_in),
        .I2(x_nl1_1),
        .I3(load),
        .O(p_1_in__0[1]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[20]_i_1 
       (.I0(a[20]),
        .I1(p_0_in60_in),
        .I2(x_nl2_20),
        .I3(load),
        .O(p_1_in__0[20]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[21]_i_1 
       (.I0(a[21]),
        .I1(p_0_in64_in),
        .I2(x_nl2_21),
        .I3(load),
        .O(p_1_in__0[21]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[22]_i_1 
       (.I0(a[22]),
        .I1(p_0_in67_in),
        .I2(x_nl2_22),
        .I3(load),
        .O(p_1_in__0[22]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[23]_i_1 
       (.I0(a[23]),
        .I1(p_0_in71_in),
        .I2(x_nl2_23),
        .I3(load),
        .O(p_1_in__0[23]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[24]_i_1 
       (.I0(a[24]),
        .I1(p_0_in75_in),
        .I2(x_nl2_24),
        .I3(load),
        .O(p_1_in__0[24]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[25]_i_1 
       (.I0(a[25]),
        .I1(p_0_in79_in),
        .I2(x_nl2_25),
        .I3(load),
        .O(p_1_in__0[25]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[26]_i_1 
       (.I0(a[26]),
        .I1(p_0_in83_in),
        .I2(x_nl2_26),
        .I3(load),
        .O(p_1_in__0[26]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[27]_i_1 
       (.I0(a[27]),
        .I1(p_0_in87_in),
        .I2(x_nl2_27),
        .I3(load),
        .O(p_1_in__0[27]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[28]_i_1 
       (.I0(a[28]),
        .I1(p_0_in91_in),
        .I2(x_nl2_28),
        .I3(load),
        .O(p_1_in__0[28]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[29]_i_1 
       (.I0(a[29]),
        .I1(p_0_in95_in),
        .I2(x_nl2_29),
        .I3(load),
        .O(p_1_in__0[29]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[2]_i_1 
       (.I0(a[2]),
        .I1(p_0_in2_in),
        .I2(x_nl1_2),
        .I3(load),
        .O(p_1_in__0[2]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[30]_i_1 
       (.I0(a[30]),
        .I1(p_0_in99_in),
        .I2(x_nl2_30),
        .I3(load),
        .O(p_1_in__0[30]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[31]_i_1 
       (.I0(a[31]),
        .I1(p_0_in103_in),
        .I2(x_nl2_31),
        .I3(load),
        .O(p_1_in__0[31]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[32]_i_1 
       (.I0(a[32]),
        .I1(p_0_in107_in),
        .I2(x_nl2_32),
        .I3(load),
        .O(p_1_in__0[32]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[33]_i_1 
       (.I0(a[33]),
        .I1(p_0_in111_in),
        .I2(x_nl2_33),
        .I3(load),
        .O(p_1_in__0[33]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[34]_i_1 
       (.I0(a[34]),
        .I1(p_0_in115_in),
        .I2(x_nl2_34),
        .I3(load),
        .O(p_1_in__0[34]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[35]_i_1 
       (.I0(a[35]),
        .I1(p_0_in119_in),
        .I2(x_nl2_35),
        .I3(load),
        .O(p_1_in__0[35]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[36]_i_1 
       (.I0(a[36]),
        .I1(p_0_in122_in),
        .I2(x_nl2_36),
        .I3(load),
        .O(p_1_in__0[36]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[37]_i_1 
       (.I0(a[37]),
        .I1(p_0_in125_in),
        .I2(x_nl2_37),
        .I3(load),
        .O(p_1_in__0[37]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[38]_i_1 
       (.I0(a[38]),
        .I1(p_0_in128_in),
        .I2(x_nl2_38),
        .I3(load),
        .O(p_1_in__0[38]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[39]_i_1 
       (.I0(a[39]),
        .I1(p_0_in131_in),
        .I2(x_nl2_39),
        .I3(load),
        .O(p_1_in__0[39]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[3]_i_1 
       (.I0(a[3]),
        .I1(p_0_in4_in),
        .I2(x_nl1_3),
        .I3(load),
        .O(p_1_in__0[3]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[40]_i_1 
       (.I0(a[40]),
        .I1(p_0_in134_in),
        .I2(x_nl2_40),
        .I3(load),
        .O(p_1_in__0[40]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[41]_i_1 
       (.I0(a[41]),
        .I1(p_0_in137_in),
        .I2(x_nl2_41),
        .I3(load),
        .O(p_1_in__0[41]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[42]_i_1 
       (.I0(a[42]),
        .I1(p_0_in140_in),
        .I2(x_nl2_42),
        .I3(load),
        .O(p_1_in__0[42]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[43]_i_1 
       (.I0(a[43]),
        .I1(p_0_in143_in),
        .I2(x_nl2_43),
        .I3(load),
        .O(p_1_in__0[43]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[44]_i_1 
       (.I0(a[44]),
        .I1(p_0_in146_in),
        .I2(x_nl2_44),
        .I3(load),
        .O(p_1_in__0[44]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[45]_i_1 
       (.I0(a[45]),
        .I1(p_0_in149_in),
        .I2(x_nl2_45),
        .I3(load),
        .O(p_1_in__0[45]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[46]_i_1 
       (.I0(a[46]),
        .I1(p_0_in152_in),
        .I2(x_nl2_46),
        .I3(load),
        .O(p_1_in__0[46]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[47]_i_1 
       (.I0(a[47]),
        .I1(p_0_in155_in),
        .I2(x_nl2_47),
        .I3(load),
        .O(p_1_in__0[47]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[48]_i_1 
       (.I0(a[48]),
        .I1(p_0_in158_in),
        .I2(x_nl2_48),
        .I3(load),
        .O(p_1_in__0[48]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[49]_i_1 
       (.I0(a[49]),
        .I1(p_0_in161_in),
        .I2(x_nl2_49),
        .I3(load),
        .O(p_1_in__0[49]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[4]_i_1 
       (.I0(a[4]),
        .I1(p_0_in6_in),
        .I2(x_nl1_4),
        .I3(load),
        .O(p_1_in__0[4]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[50]_i_1 
       (.I0(a[50]),
        .I1(p_0_in164_in),
        .I2(x_nl2_50),
        .I3(load),
        .O(p_1_in__0[50]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[51]_i_1 
       (.I0(a[51]),
        .I1(p_0_in167_in),
        .I2(x_nl2_51),
        .I3(load),
        .O(p_1_in__0[51]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[52]_i_1 
       (.I0(a[52]),
        .I1(p_0_in170_in),
        .I2(x_nl2_52),
        .I3(load),
        .O(p_1_in__0[52]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[53]_i_1 
       (.I0(a[53]),
        .I1(p_0_in173_in),
        .I2(x_nl2_53),
        .I3(load),
        .O(p_1_in__0[53]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[54]_i_1 
       (.I0(a[54]),
        .I1(p_0_in176_in),
        .I2(x_nl2_54),
        .I3(load),
        .O(p_1_in__0[54]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[55]_i_1 
       (.I0(a[55]),
        .I1(p_0_in179_in),
        .I2(x_nl2_55),
        .I3(load),
        .O(p_1_in__0[55]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[56]_i_1 
       (.I0(a[56]),
        .I1(p_0_in182_in),
        .I2(x_nl2_56),
        .I3(load),
        .O(p_1_in__0[56]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[57]_i_1 
       (.I0(a[57]),
        .I1(p_0_in185_in),
        .I2(x_nl2_57),
        .I3(load),
        .O(p_1_in__0[57]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[58]_i_1 
       (.I0(a[58]),
        .I1(p_0_in188_in),
        .I2(x_nl2_58),
        .I3(load),
        .O(p_1_in__0[58]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[59]_i_1 
       (.I0(a[59]),
        .I1(p_3_in),
        .I2(x_nl2_59),
        .I3(load),
        .O(p_1_in__0[59]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[5]_i_1 
       (.I0(a[5]),
        .I1(p_0_in12_in),
        .I2(x_nl2_5),
        .I3(load),
        .O(p_1_in__0[5]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[60]_i_1 
       (.I0(a[60]),
        .I1(p_2_in),
        .I2(x_nl2_60),
        .I3(load),
        .O(p_1_in__0[60]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[61]_i_1 
       (.I0(a[61]),
        .I1(p_0_in195_in),
        .I2(x_nl2_61),
        .I3(load),
        .O(p_1_in__0[61]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[62]_i_1 
       (.I0(a[62]),
        .I1(p_0_in),
        .I2(x_nl2_62),
        .I3(load),
        .O(p_1_in__0[62]));
  LUT2 #(
    .INIT(4'hE)) 
    \x_reg[63]_i_1 
       (.I0(en),
        .I1(load),
        .O(\x_reg[63]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[63]_i_2 
       (.I0(a[63]),
        .I1(p_1_in),
        .I2(x_nl2_63),
        .I3(load),
        .O(p_1_in__0[63]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[6]_i_1 
       (.I0(a[6]),
        .I1(p_0_in15_in),
        .I2(x_nl2_6),
        .I3(load),
        .O(p_1_in__0[6]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[7]_i_1 
       (.I0(a[7]),
        .I1(p_0_in18_in),
        .I2(x_nl2_7),
        .I3(load),
        .O(p_1_in__0[7]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[8]_i_1 
       (.I0(a[8]),
        .I1(p_0_in20_in),
        .I2(x_nl2_8),
        .I3(load),
        .O(p_1_in__0[8]));
  LUT4 #(
    .INIT(16'hAA3C)) 
    \x_reg[9]_i_1 
       (.I0(a[9]),
        .I1(p_0_in23_in),
        .I2(x_nl2_9),
        .I3(load),
        .O(p_1_in__0[9]));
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
