module arbiter (clk,
    reset,
    gnt_o,
    req_i,
    VPWR,
    VGND);
 input clk;
 input reset;
 output [3:0] gnt_o;
 input [3:0] req_i;
 inout VPWR;
 inout VGND;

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

 sky130_fd_sc_hd__inv_2 _10_ (.A(req_i[1]),
    .Y(_00_));
 sky130_fd_sc_hd__nor3b_2 _11_ (.A(\last_gnt[2] ),
    .B(\last_gnt[3] ),
    .C_N(req_i[2]),
    .Y(_01_));
 sky130_fd_sc_hd__or3b_2 _12_ (.A(\last_gnt[2] ),
    .B(\last_gnt[3] ),
    .C_N(req_i[2]),
    .X(_02_));
 sky130_fd_sc_hd__nand2b_2 _13_ (.A_N(\last_gnt[1] ),
    .B(req_i[1]),
    .Y(_03_));
 sky130_fd_sc_hd__and2b_2 _14_ (.A_N(\last_gnt[3] ),
    .B(req_i[3]),
    .X(_04_));
 sky130_fd_sc_hd__nand2b_2 _15_ (.A_N(\last_gnt[3] ),
    .B(req_i[3]),
    .Y(_05_));
 sky130_fd_sc_hd__and2b_2 _16_ (.A_N(\last_gnt[0] ),
    .B(req_i[0]),
    .X(_06_));
 sky130_fd_sc_hd__nand2b_2 _17_ (.A_N(\last_gnt[0] ),
    .B(req_i[0]),
    .Y(_07_));
 sky130_fd_sc_hd__a41o_2 _18_ (.A1(req_i[0]),
    .A2(_02_),
    .A3(_03_),
    .A4(_05_),
    .B1(_06_),
    .X(gnt_o[0]));
 sky130_fd_sc_hd__o41a_2 _19_ (.A1(_00_),
    .A2(_01_),
    .A3(_04_),
    .A4(_06_),
    .B1(_03_),
    .X(_08_));
 sky130_fd_sc_hd__nor2_2 _20_ (.A(gnt_o[0]),
    .B(_08_),
    .Y(gnt_o[1]));
 sky130_fd_sc_hd__a41o_2 _21_ (.A1(req_i[2]),
    .A2(_03_),
    .A3(_05_),
    .A4(_07_),
    .B1(_01_),
    .X(_09_));
 sky130_fd_sc_hd__and3b_2 _22_ (.A_N(gnt_o[0]),
    .B(_08_),
    .C(_09_),
    .X(gnt_o[2]));
 sky130_fd_sc_hd__and4bb_2 _23_ (.A_N(gnt_o[0]),
    .B_N(_09_),
    .C(_08_),
    .D(req_i[3]),
    .X(gnt_o[3]));
 sky130_fd_sc_hd__dfrtp_2 _24_ (.CLK(clk),
    .D(gnt_o[0]),
    .RESET_B(reset),
    .Q(\last_gnt[0] ));
 sky130_fd_sc_hd__dfrtp_2 _25_ (.CLK(clk),
    .D(gnt_o[1]),
    .RESET_B(reset),
    .Q(\last_gnt[1] ));
 sky130_fd_sc_hd__dfrtp_2 _26_ (.CLK(clk),
    .D(gnt_o[2]),
    .RESET_B(reset),
    .Q(\last_gnt[2] ));
 sky130_fd_sc_hd__dfrtp_2 _27_ (.CLK(clk),
    .D(gnt_o[3]),
    .RESET_B(reset),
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
endmodule
