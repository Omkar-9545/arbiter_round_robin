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
 wire VPWR;
 wire VGND;

 sky130_fd_sc_hd__inv_2 _10_ (.A(req_i[1]),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Y(_00_));
 sky130_fd_sc_hd__nor3b_2 _11_ (.A(\last_gnt[2] ),
    .B(\last_gnt[3] ),
    .C_N(req_i[2]),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Y(_01_));
 sky130_fd_sc_hd__or3b_2 _12_ (.A(\last_gnt[2] ),
    .B(\last_gnt[3] ),
    .C_N(req_i[2]),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .X(_02_));
 sky130_fd_sc_hd__nand2b_2 _13_ (.A_N(\last_gnt[1] ),
    .B(req_i[1]),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Y(_03_));
 sky130_fd_sc_hd__and2b_2 _14_ (.A_N(\last_gnt[3] ),
    .B(req_i[3]),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .X(_04_));
 sky130_fd_sc_hd__nand2b_2 _15_ (.A_N(\last_gnt[3] ),
    .B(req_i[3]),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Y(_05_));
 sky130_fd_sc_hd__and2b_2 _16_ (.A_N(\last_gnt[0] ),
    .B(req_i[0]),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .X(_06_));
 sky130_fd_sc_hd__nand2b_2 _17_ (.A_N(\last_gnt[0] ),
    .B(req_i[0]),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Y(_07_));
 sky130_fd_sc_hd__a41o_2 _18_ (.A1(req_i[0]),
    .A2(_02_),
    .A3(_03_),
    .A4(_05_),
    .B1(_06_),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .X(gnt_o[0]));
 sky130_fd_sc_hd__o41a_2 _19_ (.A1(_00_),
    .A2(_01_),
    .A3(_04_),
    .A4(_06_),
    .B1(_03_),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .X(_08_));
 sky130_fd_sc_hd__nor2_2 _20_ (.A(gnt_o[0]),
    .B(_08_),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Y(gnt_o[1]));
 sky130_fd_sc_hd__a41o_2 _21_ (.A1(req_i[2]),
    .A2(_03_),
    .A3(_05_),
    .A4(_07_),
    .B1(_01_),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .X(_09_));
 sky130_fd_sc_hd__and3b_2 _22_ (.A_N(gnt_o[0]),
    .B(_08_),
    .C(_09_),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .X(gnt_o[2]));
 sky130_fd_sc_hd__and4bb_2 _23_ (.A_N(gnt_o[0]),
    .B_N(_09_),
    .C(_08_),
    .D(req_i[3]),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .X(gnt_o[3]));
 sky130_fd_sc_hd__dfrtp_2 _24_ (.CLK(clk),
    .D(gnt_o[0]),
    .RESET_B(reset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\last_gnt[0] ));
 sky130_fd_sc_hd__dfrtp_2 _25_ (.CLK(clk),
    .D(gnt_o[1]),
    .RESET_B(reset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\last_gnt[1] ));
 sky130_fd_sc_hd__dfrtp_2 _26_ (.CLK(clk),
    .D(gnt_o[2]),
    .RESET_B(reset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\last_gnt[2] ));
 sky130_fd_sc_hd__dfrtp_2 _27_ (.CLK(clk),
    .D(gnt_o[3]),
    .RESET_B(reset),
    .VGND(VGND),
    .VNB(VGND),
    .VPB(VPWR),
    .VPWR(VPWR),
    .Q(\last_gnt[3] ));
endmodule
