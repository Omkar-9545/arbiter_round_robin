module arbiter (clk,
    reset,
    gnt_o,
    req_i);
 input clk;
 input reset;
 output [3:0] gnt_o;
 input [3:0] req_i;

 wire _00_;
 wire _01_;
 wire _02_;
 wire _03_;
 wire _04_;
 wire _05_;
 wire _06_;
 wire _07_;
 wire _08_;
 wire _09_;
 wire \last_gnt[0] ;
 wire \last_gnt[1] ;
 wire \last_gnt[2] ;
 wire \last_gnt[3] ;
 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire clknet_0_clk;
 wire clknet_1_0__leaf_clk;
 wire clknet_1_1__leaf_clk;

 sky130_fd_sc_hd__inv_2 _10_ (.A(net2),
    .Y(_00_));
 sky130_fd_sc_hd__nor3b_1 _11_ (.A(\last_gnt[2] ),
    .B(\last_gnt[3] ),
    .C_N(net3),
    .Y(_01_));
 sky130_fd_sc_hd__or3b_1 _12_ (.A(\last_gnt[2] ),
    .B(\last_gnt[3] ),
    .C_N(net3),
    .X(_02_));
 sky130_fd_sc_hd__nand2b_1 _13_ (.A_N(\last_gnt[1] ),
    .B(net2),
    .Y(_03_));
 sky130_fd_sc_hd__and2b_1 _14_ (.A_N(\last_gnt[3] ),
    .B(net4),
    .X(_04_));
 sky130_fd_sc_hd__nand2b_1 _15_ (.A_N(\last_gnt[3] ),
    .B(net4),
    .Y(_05_));
 sky130_fd_sc_hd__and2b_1 _16_ (.A_N(\last_gnt[0] ),
    .B(net1),
    .X(_06_));
 sky130_fd_sc_hd__nand2b_1 _17_ (.A_N(\last_gnt[0] ),
    .B(net1),
    .Y(_07_));
 sky130_fd_sc_hd__a41o_1 _18_ (.A1(net1),
    .A2(_02_),
    .A3(_03_),
    .A4(_05_),
    .B1(_06_),
    .X(net6));
 sky130_fd_sc_hd__o41a_1 _19_ (.A1(_00_),
    .A2(_01_),
    .A3(_04_),
    .A4(_06_),
    .B1(_03_),
    .X(_08_));
 sky130_fd_sc_hd__nor2_1 _20_ (.A(net6),
    .B(_08_),
    .Y(net7));
 sky130_fd_sc_hd__a41o_1 _21_ (.A1(net3),
    .A2(_03_),
    .A3(_05_),
    .A4(_07_),
    .B1(_01_),
    .X(_09_));
 sky130_fd_sc_hd__and3b_1 _22_ (.A_N(net6),
    .B(_08_),
    .C(_09_),
    .X(net8));
 sky130_fd_sc_hd__and4bb_1 _23_ (.A_N(net6),
    .B_N(_09_),
    .C(_08_),
    .D(net4),
    .X(net9));
 sky130_fd_sc_hd__dfrtp_1 _24_ (.CLK(clknet_1_0__leaf_clk),
    .D(net6),
    .RESET_B(net5),
    .Q(\last_gnt[0] ));
 sky130_fd_sc_hd__dfrtp_1 _25_ (.CLK(clknet_1_0__leaf_clk),
    .D(net7),
    .RESET_B(net5),
    .Q(\last_gnt[1] ));
 sky130_fd_sc_hd__dfrtp_1 _26_ (.CLK(clknet_1_1__leaf_clk),
    .D(net8),
    .RESET_B(net5),
    .Q(\last_gnt[2] ));
 sky130_fd_sc_hd__dfrtp_1 _27_ (.CLK(clknet_1_1__leaf_clk),
    .D(net9),
    .RESET_B(net5),
    .Q(\last_gnt[3] ));
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Right_0 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Right_1 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Right_2 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Right_3 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Right_4 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Right_5 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Right_6 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Right_7 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Right_8 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Right_9 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Right_10 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Left_11 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Left_12 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Left_13 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Left_14 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Left_15 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Left_16 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Left_17 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Left_18 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Left_19 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Left_20 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Left_21 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_22 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_23 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_24 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_25 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_26 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_27 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_28 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_29 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_30 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_31 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_32 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_33 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_34 ();
 sky130_fd_sc_hd__buf_1 input1 (.A(req_i[0]),
    .X(net1));
 sky130_fd_sc_hd__buf_1 input2 (.A(req_i[1]),
    .X(net2));
 sky130_fd_sc_hd__clkbuf_1 input3 (.A(req_i[2]),
    .X(net3));
 sky130_fd_sc_hd__buf_1 input4 (.A(req_i[3]),
    .X(net4));
 sky130_fd_sc_hd__dlymetal6s2s_1 input5 (.A(reset),
    .X(net5));
 sky130_fd_sc_hd__buf_2 output6 (.A(net6),
    .X(gnt_o[0]));
 sky130_fd_sc_hd__buf_2 output7 (.A(net7),
    .X(gnt_o[1]));
 sky130_fd_sc_hd__buf_2 output8 (.A(net8),
    .X(gnt_o[2]));
 sky130_fd_sc_hd__buf_2 output9 (.A(net9),
    .X(gnt_o[3]));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_0_clk (.A(clk),
    .X(clknet_0_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_1_0__f_clk (.A(clknet_0_clk),
    .X(clknet_1_0__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_1_1__f_clk (.A(clknet_0_clk),
    .X(clknet_1_1__leaf_clk));
 sky130_ef_sc_hd__decap_12 FILLER_0_13 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_25 ();
 sky130_fd_sc_hd__decap_4 FILLER_0_29 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_33 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_54 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_1_24 ();
 sky130_ef_sc_hd__decap_12 FILLER_1_36 ();
 sky130_fd_sc_hd__decap_8 FILLER_1_48 ();
 sky130_fd_sc_hd__decap_6 FILLER_1_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_63 ();
 sky130_ef_sc_hd__decap_12 FILLER_2_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_2_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_27 ();
 sky130_fd_sc_hd__fill_1 FILLER_2_29 ();
 sky130_ef_sc_hd__decap_12 FILLER_2_50 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_62 ();
 sky130_fd_sc_hd__decap_6 FILLER_3_3 ();
 sky130_fd_sc_hd__decap_6 FILLER_3_25 ();
 sky130_ef_sc_hd__decap_12 FILLER_3_34 ();
 sky130_fd_sc_hd__decap_8 FILLER_3_46 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_54 ();
 sky130_fd_sc_hd__decap_3 FILLER_3_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_4_6 ();
 sky130_fd_sc_hd__decap_8 FILLER_4_18 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_26 ();
 sky130_fd_sc_hd__decap_8 FILLER_4_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_4_37 ();
 sky130_fd_sc_hd__decap_4 FILLER_4_60 ();
 sky130_fd_sc_hd__decap_8 FILLER_5_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_11 ();
 sky130_ef_sc_hd__decap_12 FILLER_5_23 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_35 ();
 sky130_fd_sc_hd__decap_6 FILLER_5_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_63 ();
 sky130_fd_sc_hd__decap_8 FILLER_6_3 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_11 ();
 sky130_fd_sc_hd__decap_6 FILLER_6_22 ();
 sky130_ef_sc_hd__decap_12 FILLER_6_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_41 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_6 ();
 sky130_fd_sc_hd__decap_4 FILLER_7_22 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_26 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_34 ();
 sky130_fd_sc_hd__decap_6 FILLER_7_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_7_63 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_27 ();
 sky130_ef_sc_hd__decap_12 FILLER_8_29 ();
 sky130_ef_sc_hd__decap_12 FILLER_8_41 ();
 sky130_fd_sc_hd__decap_6 FILLER_8_53 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_59 ();
 sky130_ef_sc_hd__decap_12 FILLER_9_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_9_21 ();
 sky130_ef_sc_hd__decap_12 FILLER_9_33 ();
 sky130_fd_sc_hd__decap_8 FILLER_9_45 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_53 ();
 sky130_fd_sc_hd__decap_6 FILLER_9_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_9_63 ();
 sky130_ef_sc_hd__decap_12 FILLER_10_9 ();
 sky130_fd_sc_hd__decap_6 FILLER_10_21 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_27 ();
 sky130_ef_sc_hd__decap_12 FILLER_10_29 ();
 sky130_ef_sc_hd__decap_12 FILLER_10_41 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_10_57 ();
endmodule
