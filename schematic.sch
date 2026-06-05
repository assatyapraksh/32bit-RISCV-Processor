# File saved with Nlview 7.8.0 2024-04-26 e1825d835c VDI=44 GEI=38 GUI=JA:21.0 threadsafe
# 
# non-default properties - (restore without -noprops)
property -colorscheme classic
property attrcolor #000000
property attrfontsize 8
property autobundle 1
property backgroundcolor #ffffff
property boxcolor0 #000000
property boxcolor1 #000000
property boxcolor2 #000000
property boxinstcolor #000000
property boxpincolor #000000
property buscolor #008000
property closeenough 5
property createnetattrdsp 2048
property decorate 1
property elidetext 40
property fillcolor1 #ffffcc
property fillcolor2 #dfebf8
property fillcolor3 #f0f0f0
property gatecellname 2
property instattrmax 30
property instdrag 15
property instorder 1
property marksize 12
property maxfontsize 15
property maxzoom 6.25
property netcolor #19b400
property objecthighlight0 #ff00ff
property objecthighlight1 #ffff00
property objecthighlight2 #00ff00
property objecthighlight3 #0095ff
property objecthighlight4 #8000ff
property objecthighlight5 #ffc800
property objecthighlight7 #00ffff
property objecthighlight8 #ff00ff
property objecthighlight9 #ccccff
property objecthighlight10 #0ead00
property objecthighlight11 #cefc00
property objecthighlight12 #9e2dbe
property objecthighlight13 #ba6a29
property objecthighlight14 #fc0188
property objecthighlight15 #02f990
property objecthighlight16 #f1b0fb
property objecthighlight17 #fec004
property objecthighlight18 #149bff
property objecthighlight19 #eb591b
property overlaycolor #19b400
property pbuscolor #000000
property pbusnamecolor #000000
property pinattrmax 20
property pinorder 2
property pinpermute 0
property portcolor #000000
property portnamecolor #000000
property ripindexfontsize 4
property rippercolor #000000
property rubberbandcolor #000000
property rubberbandfontsize 15
property selectattr 0
property selectionappearance 2
property selectioncolor #0000ff
property sheetheight 44
property sheetwidth 68
property showmarks 1
property shownetname 0
property showpagenumbers 1
property showripindex 1
property timelimit 1
#
module new top_alu_opt work:top_alu_opt:NOFILE -nosplit
load symbol alu work:alu:NOFILE HIERBOX pin zero output.right pinBus alu_ctrl input.left [3:0] pinBus op_a input.left [31:0] pinBus op_b input.left [31:0] pinBus result output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol carry_skip_adder work:carry_skip_adder:NOFILE HIERBOX pin cout output.right pin sub input.left pinBus a input.left [31:0] pinBus b input.left [31:0] pinBus sum output.right [31:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol booth_multiplier work:booth_multiplier:NOFILE HIERBOX pinBus a input.left [31:0] pinBus b input.left [31:0] pinBus product output.right [63:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol RTL_EQ work RTL(=) pin O output.right pinBus I0 input.left [3:0] pinBus I1 input.left [3:0] fillcolor 1
load symbol RTL_AND63 work AND pinBus I0 input [31:0] pinBus I1 input [31:0] pinBus O output [31:0] fillcolor 1
load symbol RTL_OR31 work OR pinBus I0 input [31:0] pinBus I1 input [31:0] pinBus O output [31:0] fillcolor 1
load symbol RTL_XOR8 work XOR pinBus I0 input [31:0] pinBus I1 input [31:0] pinBus O output [31:0] fillcolor 1
load symbol RTL_MUX35 work MUX pinBus I0 input.left [31:0] pinBus I1 input.left [31:0] pinBus I2 input.left [31:0] pinBus I3 input.left [31:0] pinBus I4 input.left [31:0] pinBus I5 input.left [31:0] pinBus I6 input.left [31:0] pinBus O output.right [31:0] pinBus S input.bot [3:0] fillcolor 1
load symbol RTL_EQ0 work RTL(=) pin O output.right pinBus I0 input.left [31:0] pinBus I1 input.left [31:0] fillcolor 1
load portBus alu_ctrl input [3:0] -attr @name alu_ctrl[3:0] -pg 1 -lvl 0 -x 0 -y 50
load portBus op_a input [31:0] -attr @name op_a[31:0] -pg 1 -lvl 0 -x 0 -y 80
load portBus op_b input [31:0] -attr @name op_b[31:0] -pg 1 -lvl 0 -x 0 -y 110
load portBus result output [31:0] -attr @name result[31:0] -pg 1 -lvl 2 -x 1360 -y 80
load inst u_alu alu work:alu:NOFILE -autohide -attr @cell(#000000) alu -attr @fillcolor #fafafa -pinAttr zero @attr n/c -pinBusAttr alu_ctrl @name alu_ctrl[3:0] -pinBusAttr op_a @name op_a[31:0] -pinBusAttr op_b @name op_b[31:0] -pinBusAttr result @name result[31:0] -pg 1 -lvl 1 -x 160 -y 58
load inst u_alu|g_add_opt.u_add carry_skip_adder work:carry_skip_adder:NOFILE -hier u_alu -autohide -attr @cell(#000000) carry_skip_adder -attr @name g_add_opt.u_add -pinAttr cout @attr n/c -pinBusAttr a @name a[31:0] -pinBusAttr b @name b[31:0] -pinBusAttr sum @name sum[31:0] -pg 1 -lvl 2 -x 540 -y 308
load inst u_alu|g_mul_opt.u_mul booth_multiplier work:booth_multiplier:NOFILE -hier u_alu -autohide -attr @cell(#000000) booth_multiplier -attr @name g_mul_opt.u_mul -pinBusAttr a @name a[31:0] -pinBusAttr b @name b[31:0] -pinBusAttr product @name product[63:0] -pg 1 -lvl 2 -x 540 -y 438
load inst u_alu|is_sub_i RTL_EQ work -hier u_alu -attr @cell(#000000) RTL_EQ -attr @name is_sub_i -pinBusAttr I0 @name I0[3:0] -pinBusAttr I1 @name I1[3:0] -pinBusAttr I1 @attr V=B\"0001\" -pg 1 -lvl 1 -x 340 -y 358
load inst u_alu|result0_i RTL_AND63 work -hier u_alu -attr @cell(#000000) RTL_AND -attr @name result0_i -pinBusAttr I0 @name I0[31:0] -pinBusAttr I1 @name I1[31:0] -pinBusAttr O @name O[31:0] -pg 1 -lvl 2 -x 540 -y 68
load inst u_alu|result0_i__0 RTL_OR31 work -hier u_alu -attr @cell(#000000) RTL_OR -attr @name result0_i__0 -pinBusAttr I0 @name I0[31:0] -pinBusAttr I1 @name I1[31:0] -pinBusAttr O @name O[31:0] -pg 1 -lvl 2 -x 540 -y 138
load inst u_alu|result0_i__1 RTL_XOR8 work -hier u_alu -attr @cell(#000000) RTL_XOR -attr @name result0_i__1 -pinBusAttr I0 @name I0[31:0] -pinBusAttr I1 @name I1[31:0] -pinBusAttr O @name O[31:0] -pg 1 -lvl 2 -x 540 -y 208
load inst u_alu|result_i RTL_MUX35 work -hier u_alu -attr @cell(#000000) RTL_MUX -attr @name result_i -pinBusAttr I0 @name I0[31:0] -pinBusAttr I0 @attr S=4'b0000 -pinBusAttr I1 @name I1[31:0] -pinBusAttr I1 @attr S=4'b0001 -pinBusAttr I2 @name I2[31:0] -pinBusAttr I2 @attr S=4'b0010 -pinBusAttr I3 @name I3[31:0] -pinBusAttr I3 @attr S=4'b0011 -pinBusAttr I4 @name I4[31:0] -pinBusAttr I4 @attr S=4'b0100 -pinBusAttr I5 @name I5[31:0] -pinBusAttr I5 @attr S=4'b0101 -pinBusAttr I6 @name I6[31:0] -pinBusAttr I6 @attr S=default -pinBusAttr O @name O[31:0] -pinBusAttr S @name S[3:0] -pg 1 -lvl 3 -x 930 -y 148
load inst u_alu|zero_i RTL_EQ0 work -hier u_alu -attr @cell(#000000) RTL_EQ -attr @name zero_i -pinBusAttr I0 @name I0[31:0] -pinBusAttr I1 @name I1[31:0] -pg 1 -lvl 4 -x 1130 -y 158
load net alu_ctrl[0] -attr @rip alu_ctrl[0] -port alu_ctrl[0] -pin u_alu alu_ctrl[0]
load net alu_ctrl[1] -attr @rip alu_ctrl[1] -port alu_ctrl[1] -pin u_alu alu_ctrl[1]
load net alu_ctrl[2] -attr @rip alu_ctrl[2] -port alu_ctrl[2] -pin u_alu alu_ctrl[2]
load net alu_ctrl[3] -attr @rip alu_ctrl[3] -port alu_ctrl[3] -pin u_alu alu_ctrl[3]
load net op_a[0] -attr @rip op_a[0] -port op_a[0] -pin u_alu op_a[0]
load net op_a[10] -attr @rip op_a[10] -port op_a[10] -pin u_alu op_a[10]
load net op_a[11] -attr @rip op_a[11] -port op_a[11] -pin u_alu op_a[11]
load net op_a[12] -attr @rip op_a[12] -port op_a[12] -pin u_alu op_a[12]
load net op_a[13] -attr @rip op_a[13] -port op_a[13] -pin u_alu op_a[13]
load net op_a[14] -attr @rip op_a[14] -port op_a[14] -pin u_alu op_a[14]
load net op_a[15] -attr @rip op_a[15] -port op_a[15] -pin u_alu op_a[15]
load net op_a[16] -attr @rip op_a[16] -port op_a[16] -pin u_alu op_a[16]
load net op_a[17] -attr @rip op_a[17] -port op_a[17] -pin u_alu op_a[17]
load net op_a[18] -attr @rip op_a[18] -port op_a[18] -pin u_alu op_a[18]
load net op_a[19] -attr @rip op_a[19] -port op_a[19] -pin u_alu op_a[19]
load net op_a[1] -attr @rip op_a[1] -port op_a[1] -pin u_alu op_a[1]
load net op_a[20] -attr @rip op_a[20] -port op_a[20] -pin u_alu op_a[20]
load net op_a[21] -attr @rip op_a[21] -port op_a[21] -pin u_alu op_a[21]
load net op_a[22] -attr @rip op_a[22] -port op_a[22] -pin u_alu op_a[22]
load net op_a[23] -attr @rip op_a[23] -port op_a[23] -pin u_alu op_a[23]
load net op_a[24] -attr @rip op_a[24] -port op_a[24] -pin u_alu op_a[24]
load net op_a[25] -attr @rip op_a[25] -port op_a[25] -pin u_alu op_a[25]
load net op_a[26] -attr @rip op_a[26] -port op_a[26] -pin u_alu op_a[26]
load net op_a[27] -attr @rip op_a[27] -port op_a[27] -pin u_alu op_a[27]
load net op_a[28] -attr @rip op_a[28] -port op_a[28] -pin u_alu op_a[28]
load net op_a[29] -attr @rip op_a[29] -port op_a[29] -pin u_alu op_a[29]
load net op_a[2] -attr @rip op_a[2] -port op_a[2] -pin u_alu op_a[2]
load net op_a[30] -attr @rip op_a[30] -port op_a[30] -pin u_alu op_a[30]
load net op_a[31] -attr @rip op_a[31] -port op_a[31] -pin u_alu op_a[31]
load net op_a[3] -attr @rip op_a[3] -port op_a[3] -pin u_alu op_a[3]
load net op_a[4] -attr @rip op_a[4] -port op_a[4] -pin u_alu op_a[4]
load net op_a[5] -attr @rip op_a[5] -port op_a[5] -pin u_alu op_a[5]
load net op_a[6] -attr @rip op_a[6] -port op_a[6] -pin u_alu op_a[6]
load net op_a[7] -attr @rip op_a[7] -port op_a[7] -pin u_alu op_a[7]
load net op_a[8] -attr @rip op_a[8] -port op_a[8] -pin u_alu op_a[8]
load net op_a[9] -attr @rip op_a[9] -port op_a[9] -pin u_alu op_a[9]
load net op_b[0] -attr @rip op_b[0] -port op_b[0] -pin u_alu op_b[0]
load net op_b[10] -attr @rip op_b[10] -port op_b[10] -pin u_alu op_b[10]
load net op_b[11] -attr @rip op_b[11] -port op_b[11] -pin u_alu op_b[11]
load net op_b[12] -attr @rip op_b[12] -port op_b[12] -pin u_alu op_b[12]
load net op_b[13] -attr @rip op_b[13] -port op_b[13] -pin u_alu op_b[13]
load net op_b[14] -attr @rip op_b[14] -port op_b[14] -pin u_alu op_b[14]
load net op_b[15] -attr @rip op_b[15] -port op_b[15] -pin u_alu op_b[15]
load net op_b[16] -attr @rip op_b[16] -port op_b[16] -pin u_alu op_b[16]
load net op_b[17] -attr @rip op_b[17] -port op_b[17] -pin u_alu op_b[17]
load net op_b[18] -attr @rip op_b[18] -port op_b[18] -pin u_alu op_b[18]
load net op_b[19] -attr @rip op_b[19] -port op_b[19] -pin u_alu op_b[19]
load net op_b[1] -attr @rip op_b[1] -port op_b[1] -pin u_alu op_b[1]
load net op_b[20] -attr @rip op_b[20] -port op_b[20] -pin u_alu op_b[20]
load net op_b[21] -attr @rip op_b[21] -port op_b[21] -pin u_alu op_b[21]
load net op_b[22] -attr @rip op_b[22] -port op_b[22] -pin u_alu op_b[22]
load net op_b[23] -attr @rip op_b[23] -port op_b[23] -pin u_alu op_b[23]
load net op_b[24] -attr @rip op_b[24] -port op_b[24] -pin u_alu op_b[24]
load net op_b[25] -attr @rip op_b[25] -port op_b[25] -pin u_alu op_b[25]
load net op_b[26] -attr @rip op_b[26] -port op_b[26] -pin u_alu op_b[26]
load net op_b[27] -attr @rip op_b[27] -port op_b[27] -pin u_alu op_b[27]
load net op_b[28] -attr @rip op_b[28] -port op_b[28] -pin u_alu op_b[28]
load net op_b[29] -attr @rip op_b[29] -port op_b[29] -pin u_alu op_b[29]
load net op_b[2] -attr @rip op_b[2] -port op_b[2] -pin u_alu op_b[2]
load net op_b[30] -attr @rip op_b[30] -port op_b[30] -pin u_alu op_b[30]
load net op_b[31] -attr @rip op_b[31] -port op_b[31] -pin u_alu op_b[31]
load net op_b[3] -attr @rip op_b[3] -port op_b[3] -pin u_alu op_b[3]
load net op_b[4] -attr @rip op_b[4] -port op_b[4] -pin u_alu op_b[4]
load net op_b[5] -attr @rip op_b[5] -port op_b[5] -pin u_alu op_b[5]
load net op_b[6] -attr @rip op_b[6] -port op_b[6] -pin u_alu op_b[6]
load net op_b[7] -attr @rip op_b[7] -port op_b[7] -pin u_alu op_b[7]
load net op_b[8] -attr @rip op_b[8] -port op_b[8] -pin u_alu op_b[8]
load net op_b[9] -attr @rip op_b[9] -port op_b[9] -pin u_alu op_b[9]
load net result[0] -attr @rip result[0] -port result[0] -pin u_alu result[0]
load net result[10] -attr @rip result[10] -port result[10] -pin u_alu result[10]
load net result[11] -attr @rip result[11] -port result[11] -pin u_alu result[11]
load net result[12] -attr @rip result[12] -port result[12] -pin u_alu result[12]
load net result[13] -attr @rip result[13] -port result[13] -pin u_alu result[13]
load net result[14] -attr @rip result[14] -port result[14] -pin u_alu result[14]
load net result[15] -attr @rip result[15] -port result[15] -pin u_alu result[15]
load net result[16] -attr @rip result[16] -port result[16] -pin u_alu result[16]
load net result[17] -attr @rip result[17] -port result[17] -pin u_alu result[17]
load net result[18] -attr @rip result[18] -port result[18] -pin u_alu result[18]
load net result[19] -attr @rip result[19] -port result[19] -pin u_alu result[19]
load net result[1] -attr @rip result[1] -port result[1] -pin u_alu result[1]
load net result[20] -attr @rip result[20] -port result[20] -pin u_alu result[20]
load net result[21] -attr @rip result[21] -port result[21] -pin u_alu result[21]
load net result[22] -attr @rip result[22] -port result[22] -pin u_alu result[22]
load net result[23] -attr @rip result[23] -port result[23] -pin u_alu result[23]
load net result[24] -attr @rip result[24] -port result[24] -pin u_alu result[24]
load net result[25] -attr @rip result[25] -port result[25] -pin u_alu result[25]
load net result[26] -attr @rip result[26] -port result[26] -pin u_alu result[26]
load net result[27] -attr @rip result[27] -port result[27] -pin u_alu result[27]
load net result[28] -attr @rip result[28] -port result[28] -pin u_alu result[28]
load net result[29] -attr @rip result[29] -port result[29] -pin u_alu result[29]
load net result[2] -attr @rip result[2] -port result[2] -pin u_alu result[2]
load net result[30] -attr @rip result[30] -port result[30] -pin u_alu result[30]
load net result[31] -attr @rip result[31] -port result[31] -pin u_alu result[31]
load net result[3] -attr @rip result[3] -port result[3] -pin u_alu result[3]
load net result[4] -attr @rip result[4] -port result[4] -pin u_alu result[4]
load net result[5] -attr @rip result[5] -port result[5] -pin u_alu result[5]
load net result[6] -attr @rip result[6] -port result[6] -pin u_alu result[6]
load net result[7] -attr @rip result[7] -port result[7] -pin u_alu result[7]
load net result[8] -attr @rip result[8] -port result[8] -pin u_alu result[8]
load net result[9] -attr @rip result[9] -port result[9] -pin u_alu result[9]
load net u_alu|<const0> -ground -attr @name <const0> -pin u_alu|is_sub_i I1[3] -pin u_alu|is_sub_i I1[2] -pin u_alu|is_sub_i I1[1] -pin u_alu|result_i I6[31] -pin u_alu|result_i I6[30] -pin u_alu|result_i I6[29] -pin u_alu|result_i I6[28] -pin u_alu|result_i I6[27] -pin u_alu|result_i I6[26] -pin u_alu|result_i I6[25] -pin u_alu|result_i I6[24] -pin u_alu|result_i I6[23] -pin u_alu|result_i I6[22] -pin u_alu|result_i I6[21] -pin u_alu|result_i I6[20] -pin u_alu|result_i I6[19] -pin u_alu|result_i I6[18] -pin u_alu|result_i I6[17] -pin u_alu|result_i I6[16] -pin u_alu|result_i I6[15] -pin u_alu|result_i I6[14] -pin u_alu|result_i I6[13] -pin u_alu|result_i I6[12] -pin u_alu|result_i I6[11] -pin u_alu|result_i I6[10] -pin u_alu|result_i I6[9] -pin u_alu|result_i I6[8] -pin u_alu|result_i I6[7] -pin u_alu|result_i I6[6] -pin u_alu|result_i I6[5] -pin u_alu|result_i I6[4] -pin u_alu|result_i I6[3] -pin u_alu|result_i I6[2] -pin u_alu|result_i I6[1] -pin u_alu|result_i I6[0] -pin u_alu|zero_i I1[31] -pin u_alu|zero_i I1[30] -pin u_alu|zero_i I1[29] -pin u_alu|zero_i I1[28] -pin u_alu|zero_i I1[27] -pin u_alu|zero_i I1[26] -pin u_alu|zero_i I1[25] -pin u_alu|zero_i I1[24] -pin u_alu|zero_i I1[23] -pin u_alu|zero_i I1[22] -pin u_alu|zero_i I1[21] -pin u_alu|zero_i I1[20] -pin u_alu|zero_i I1[19] -pin u_alu|zero_i I1[18] -pin u_alu|zero_i I1[17] -pin u_alu|zero_i I1[16] -pin u_alu|zero_i I1[15] -pin u_alu|zero_i I1[14] -pin u_alu|zero_i I1[13] -pin u_alu|zero_i I1[12] -pin u_alu|zero_i I1[11] -pin u_alu|zero_i I1[10] -pin u_alu|zero_i I1[9] -pin u_alu|zero_i I1[8] -pin u_alu|zero_i I1[7] -pin u_alu|zero_i I1[6] -pin u_alu|zero_i I1[5] -pin u_alu|zero_i I1[4] -pin u_alu|zero_i I1[3] -pin u_alu|zero_i I1[2] -pin u_alu|zero_i I1[1] -pin u_alu|zero_i I1[0]
load net u_alu|<const1> -power -attr @rip 0 -attr @name <const1> -pin u_alu|is_sub_i I1[0]
load net u_alu|alu_ctrl[0] -attr @rip alu_ctrl[0] -attr @name alu_ctrl[0] -hierPin u_alu alu_ctrl[0] -pin u_alu|is_sub_i I0[0] -pin u_alu|result_i S[0]
load net u_alu|alu_ctrl[1] -attr @rip alu_ctrl[1] -attr @name alu_ctrl[1] -hierPin u_alu alu_ctrl[1] -pin u_alu|is_sub_i I0[1] -pin u_alu|result_i S[1]
load net u_alu|alu_ctrl[2] -attr @rip alu_ctrl[2] -attr @name alu_ctrl[2] -hierPin u_alu alu_ctrl[2] -pin u_alu|is_sub_i I0[2] -pin u_alu|result_i S[2]
load net u_alu|alu_ctrl[3] -attr @rip alu_ctrl[3] -attr @name alu_ctrl[3] -hierPin u_alu alu_ctrl[3] -pin u_alu|is_sub_i I0[3] -pin u_alu|result_i S[3]
load net u_alu|is_sub -attr @name is_sub -pin u_alu|g_add_opt.u_add sub -pin u_alu|is_sub_i O
netloc u_alu|is_sub 1 1 1 N 358
load net u_alu|mul_opt[0] -attr @rip product[0] -attr @name mul_opt[0] -pin u_alu|g_mul_opt.u_mul product[0] -pin u_alu|result_i I5[0]
load net u_alu|mul_opt[10] -attr @rip product[10] -attr @name mul_opt[10] -pin u_alu|g_mul_opt.u_mul product[10] -pin u_alu|result_i I5[10]
load net u_alu|mul_opt[11] -attr @rip product[11] -attr @name mul_opt[11] -pin u_alu|g_mul_opt.u_mul product[11] -pin u_alu|result_i I5[11]
load net u_alu|mul_opt[12] -attr @rip product[12] -attr @name mul_opt[12] -pin u_alu|g_mul_opt.u_mul product[12] -pin u_alu|result_i I5[12]
load net u_alu|mul_opt[13] -attr @rip product[13] -attr @name mul_opt[13] -pin u_alu|g_mul_opt.u_mul product[13] -pin u_alu|result_i I5[13]
load net u_alu|mul_opt[14] -attr @rip product[14] -attr @name mul_opt[14] -pin u_alu|g_mul_opt.u_mul product[14] -pin u_alu|result_i I5[14]
load net u_alu|mul_opt[15] -attr @rip product[15] -attr @name mul_opt[15] -pin u_alu|g_mul_opt.u_mul product[15] -pin u_alu|result_i I5[15]
load net u_alu|mul_opt[16] -attr @rip product[16] -attr @name mul_opt[16] -pin u_alu|g_mul_opt.u_mul product[16] -pin u_alu|result_i I5[16]
load net u_alu|mul_opt[17] -attr @rip product[17] -attr @name mul_opt[17] -pin u_alu|g_mul_opt.u_mul product[17] -pin u_alu|result_i I5[17]
load net u_alu|mul_opt[18] -attr @rip product[18] -attr @name mul_opt[18] -pin u_alu|g_mul_opt.u_mul product[18] -pin u_alu|result_i I5[18]
load net u_alu|mul_opt[19] -attr @rip product[19] -attr @name mul_opt[19] -pin u_alu|g_mul_opt.u_mul product[19] -pin u_alu|result_i I5[19]
load net u_alu|mul_opt[1] -attr @rip product[1] -attr @name mul_opt[1] -pin u_alu|g_mul_opt.u_mul product[1] -pin u_alu|result_i I5[1]
load net u_alu|mul_opt[20] -attr @rip product[20] -attr @name mul_opt[20] -pin u_alu|g_mul_opt.u_mul product[20] -pin u_alu|result_i I5[20]
load net u_alu|mul_opt[21] -attr @rip product[21] -attr @name mul_opt[21] -pin u_alu|g_mul_opt.u_mul product[21] -pin u_alu|result_i I5[21]
load net u_alu|mul_opt[22] -attr @rip product[22] -attr @name mul_opt[22] -pin u_alu|g_mul_opt.u_mul product[22] -pin u_alu|result_i I5[22]
load net u_alu|mul_opt[23] -attr @rip product[23] -attr @name mul_opt[23] -pin u_alu|g_mul_opt.u_mul product[23] -pin u_alu|result_i I5[23]
load net u_alu|mul_opt[24] -attr @rip product[24] -attr @name mul_opt[24] -pin u_alu|g_mul_opt.u_mul product[24] -pin u_alu|result_i I5[24]
load net u_alu|mul_opt[25] -attr @rip product[25] -attr @name mul_opt[25] -pin u_alu|g_mul_opt.u_mul product[25] -pin u_alu|result_i I5[25]
load net u_alu|mul_opt[26] -attr @rip product[26] -attr @name mul_opt[26] -pin u_alu|g_mul_opt.u_mul product[26] -pin u_alu|result_i I5[26]
load net u_alu|mul_opt[27] -attr @rip product[27] -attr @name mul_opt[27] -pin u_alu|g_mul_opt.u_mul product[27] -pin u_alu|result_i I5[27]
load net u_alu|mul_opt[28] -attr @rip product[28] -attr @name mul_opt[28] -pin u_alu|g_mul_opt.u_mul product[28] -pin u_alu|result_i I5[28]
load net u_alu|mul_opt[29] -attr @rip product[29] -attr @name mul_opt[29] -pin u_alu|g_mul_opt.u_mul product[29] -pin u_alu|result_i I5[29]
load net u_alu|mul_opt[2] -attr @rip product[2] -attr @name mul_opt[2] -pin u_alu|g_mul_opt.u_mul product[2] -pin u_alu|result_i I5[2]
load net u_alu|mul_opt[30] -attr @rip product[30] -attr @name mul_opt[30] -pin u_alu|g_mul_opt.u_mul product[30] -pin u_alu|result_i I5[30]
load net u_alu|mul_opt[31] -attr @rip product[31] -attr @name mul_opt[31] -pin u_alu|g_mul_opt.u_mul product[31] -pin u_alu|result_i I5[31]
load net u_alu|mul_opt[3] -attr @rip product[3] -attr @name mul_opt[3] -pin u_alu|g_mul_opt.u_mul product[3] -pin u_alu|result_i I5[3]
load net u_alu|mul_opt[4] -attr @rip product[4] -attr @name mul_opt[4] -pin u_alu|g_mul_opt.u_mul product[4] -pin u_alu|result_i I5[4]
load net u_alu|mul_opt[5] -attr @rip product[5] -attr @name mul_opt[5] -pin u_alu|g_mul_opt.u_mul product[5] -pin u_alu|result_i I5[5]
load net u_alu|mul_opt[6] -attr @rip product[6] -attr @name mul_opt[6] -pin u_alu|g_mul_opt.u_mul product[6] -pin u_alu|result_i I5[6]
load net u_alu|mul_opt[7] -attr @rip product[7] -attr @name mul_opt[7] -pin u_alu|g_mul_opt.u_mul product[7] -pin u_alu|result_i I5[7]
load net u_alu|mul_opt[8] -attr @rip product[8] -attr @name mul_opt[8] -pin u_alu|g_mul_opt.u_mul product[8] -pin u_alu|result_i I5[8]
load net u_alu|mul_opt[9] -attr @rip product[9] -attr @name mul_opt[9] -pin u_alu|g_mul_opt.u_mul product[9] -pin u_alu|result_i I5[9]
load net u_alu|op_a[0] -attr @rip op_a[0] -attr @name op_a[0] -hierPin u_alu op_a[0] -pin u_alu|g_add_opt.u_add a[0] -pin u_alu|g_mul_opt.u_mul a[0] -pin u_alu|result0_i I0[0] -pin u_alu|result0_i__0 I0[0] -pin u_alu|result0_i__1 I0[0]
load net u_alu|op_a[10] -attr @rip op_a[10] -attr @name op_a[10] -hierPin u_alu op_a[10] -pin u_alu|g_add_opt.u_add a[10] -pin u_alu|g_mul_opt.u_mul a[10] -pin u_alu|result0_i I0[10] -pin u_alu|result0_i__0 I0[10] -pin u_alu|result0_i__1 I0[10]
load net u_alu|op_a[11] -attr @rip op_a[11] -attr @name op_a[11] -hierPin u_alu op_a[11] -pin u_alu|g_add_opt.u_add a[11] -pin u_alu|g_mul_opt.u_mul a[11] -pin u_alu|result0_i I0[11] -pin u_alu|result0_i__0 I0[11] -pin u_alu|result0_i__1 I0[11]
load net u_alu|op_a[12] -attr @rip op_a[12] -attr @name op_a[12] -hierPin u_alu op_a[12] -pin u_alu|g_add_opt.u_add a[12] -pin u_alu|g_mul_opt.u_mul a[12] -pin u_alu|result0_i I0[12] -pin u_alu|result0_i__0 I0[12] -pin u_alu|result0_i__1 I0[12]
load net u_alu|op_a[13] -attr @rip op_a[13] -attr @name op_a[13] -hierPin u_alu op_a[13] -pin u_alu|g_add_opt.u_add a[13] -pin u_alu|g_mul_opt.u_mul a[13] -pin u_alu|result0_i I0[13] -pin u_alu|result0_i__0 I0[13] -pin u_alu|result0_i__1 I0[13]
load net u_alu|op_a[14] -attr @rip op_a[14] -attr @name op_a[14] -hierPin u_alu op_a[14] -pin u_alu|g_add_opt.u_add a[14] -pin u_alu|g_mul_opt.u_mul a[14] -pin u_alu|result0_i I0[14] -pin u_alu|result0_i__0 I0[14] -pin u_alu|result0_i__1 I0[14]
load net u_alu|op_a[15] -attr @rip op_a[15] -attr @name op_a[15] -hierPin u_alu op_a[15] -pin u_alu|g_add_opt.u_add a[15] -pin u_alu|g_mul_opt.u_mul a[15] -pin u_alu|result0_i I0[15] -pin u_alu|result0_i__0 I0[15] -pin u_alu|result0_i__1 I0[15]
load net u_alu|op_a[16] -attr @rip op_a[16] -attr @name op_a[16] -hierPin u_alu op_a[16] -pin u_alu|g_add_opt.u_add a[16] -pin u_alu|g_mul_opt.u_mul a[16] -pin u_alu|result0_i I0[16] -pin u_alu|result0_i__0 I0[16] -pin u_alu|result0_i__1 I0[16]
load net u_alu|op_a[17] -attr @rip op_a[17] -attr @name op_a[17] -hierPin u_alu op_a[17] -pin u_alu|g_add_opt.u_add a[17] -pin u_alu|g_mul_opt.u_mul a[17] -pin u_alu|result0_i I0[17] -pin u_alu|result0_i__0 I0[17] -pin u_alu|result0_i__1 I0[17]
load net u_alu|op_a[18] -attr @rip op_a[18] -attr @name op_a[18] -hierPin u_alu op_a[18] -pin u_alu|g_add_opt.u_add a[18] -pin u_alu|g_mul_opt.u_mul a[18] -pin u_alu|result0_i I0[18] -pin u_alu|result0_i__0 I0[18] -pin u_alu|result0_i__1 I0[18]
load net u_alu|op_a[19] -attr @rip op_a[19] -attr @name op_a[19] -hierPin u_alu op_a[19] -pin u_alu|g_add_opt.u_add a[19] -pin u_alu|g_mul_opt.u_mul a[19] -pin u_alu|result0_i I0[19] -pin u_alu|result0_i__0 I0[19] -pin u_alu|result0_i__1 I0[19]
load net u_alu|op_a[1] -attr @rip op_a[1] -attr @name op_a[1] -hierPin u_alu op_a[1] -pin u_alu|g_add_opt.u_add a[1] -pin u_alu|g_mul_opt.u_mul a[1] -pin u_alu|result0_i I0[1] -pin u_alu|result0_i__0 I0[1] -pin u_alu|result0_i__1 I0[1]
load net u_alu|op_a[20] -attr @rip op_a[20] -attr @name op_a[20] -hierPin u_alu op_a[20] -pin u_alu|g_add_opt.u_add a[20] -pin u_alu|g_mul_opt.u_mul a[20] -pin u_alu|result0_i I0[20] -pin u_alu|result0_i__0 I0[20] -pin u_alu|result0_i__1 I0[20]
load net u_alu|op_a[21] -attr @rip op_a[21] -attr @name op_a[21] -hierPin u_alu op_a[21] -pin u_alu|g_add_opt.u_add a[21] -pin u_alu|g_mul_opt.u_mul a[21] -pin u_alu|result0_i I0[21] -pin u_alu|result0_i__0 I0[21] -pin u_alu|result0_i__1 I0[21]
load net u_alu|op_a[22] -attr @rip op_a[22] -attr @name op_a[22] -hierPin u_alu op_a[22] -pin u_alu|g_add_opt.u_add a[22] -pin u_alu|g_mul_opt.u_mul a[22] -pin u_alu|result0_i I0[22] -pin u_alu|result0_i__0 I0[22] -pin u_alu|result0_i__1 I0[22]
load net u_alu|op_a[23] -attr @rip op_a[23] -attr @name op_a[23] -hierPin u_alu op_a[23] -pin u_alu|g_add_opt.u_add a[23] -pin u_alu|g_mul_opt.u_mul a[23] -pin u_alu|result0_i I0[23] -pin u_alu|result0_i__0 I0[23] -pin u_alu|result0_i__1 I0[23]
load net u_alu|op_a[24] -attr @rip op_a[24] -attr @name op_a[24] -hierPin u_alu op_a[24] -pin u_alu|g_add_opt.u_add a[24] -pin u_alu|g_mul_opt.u_mul a[24] -pin u_alu|result0_i I0[24] -pin u_alu|result0_i__0 I0[24] -pin u_alu|result0_i__1 I0[24]
load net u_alu|op_a[25] -attr @rip op_a[25] -attr @name op_a[25] -hierPin u_alu op_a[25] -pin u_alu|g_add_opt.u_add a[25] -pin u_alu|g_mul_opt.u_mul a[25] -pin u_alu|result0_i I0[25] -pin u_alu|result0_i__0 I0[25] -pin u_alu|result0_i__1 I0[25]
load net u_alu|op_a[26] -attr @rip op_a[26] -attr @name op_a[26] -hierPin u_alu op_a[26] -pin u_alu|g_add_opt.u_add a[26] -pin u_alu|g_mul_opt.u_mul a[26] -pin u_alu|result0_i I0[26] -pin u_alu|result0_i__0 I0[26] -pin u_alu|result0_i__1 I0[26]
load net u_alu|op_a[27] -attr @rip op_a[27] -attr @name op_a[27] -hierPin u_alu op_a[27] -pin u_alu|g_add_opt.u_add a[27] -pin u_alu|g_mul_opt.u_mul a[27] -pin u_alu|result0_i I0[27] -pin u_alu|result0_i__0 I0[27] -pin u_alu|result0_i__1 I0[27]
load net u_alu|op_a[28] -attr @rip op_a[28] -attr @name op_a[28] -hierPin u_alu op_a[28] -pin u_alu|g_add_opt.u_add a[28] -pin u_alu|g_mul_opt.u_mul a[28] -pin u_alu|result0_i I0[28] -pin u_alu|result0_i__0 I0[28] -pin u_alu|result0_i__1 I0[28]
load net u_alu|op_a[29] -attr @rip op_a[29] -attr @name op_a[29] -hierPin u_alu op_a[29] -pin u_alu|g_add_opt.u_add a[29] -pin u_alu|g_mul_opt.u_mul a[29] -pin u_alu|result0_i I0[29] -pin u_alu|result0_i__0 I0[29] -pin u_alu|result0_i__1 I0[29]
load net u_alu|op_a[2] -attr @rip op_a[2] -attr @name op_a[2] -hierPin u_alu op_a[2] -pin u_alu|g_add_opt.u_add a[2] -pin u_alu|g_mul_opt.u_mul a[2] -pin u_alu|result0_i I0[2] -pin u_alu|result0_i__0 I0[2] -pin u_alu|result0_i__1 I0[2]
load net u_alu|op_a[30] -attr @rip op_a[30] -attr @name op_a[30] -hierPin u_alu op_a[30] -pin u_alu|g_add_opt.u_add a[30] -pin u_alu|g_mul_opt.u_mul a[30] -pin u_alu|result0_i I0[30] -pin u_alu|result0_i__0 I0[30] -pin u_alu|result0_i__1 I0[30]
load net u_alu|op_a[31] -attr @rip op_a[31] -attr @name op_a[31] -hierPin u_alu op_a[31] -pin u_alu|g_add_opt.u_add a[31] -pin u_alu|g_mul_opt.u_mul a[31] -pin u_alu|result0_i I0[31] -pin u_alu|result0_i__0 I0[31] -pin u_alu|result0_i__1 I0[31]
load net u_alu|op_a[3] -attr @rip op_a[3] -attr @name op_a[3] -hierPin u_alu op_a[3] -pin u_alu|g_add_opt.u_add a[3] -pin u_alu|g_mul_opt.u_mul a[3] -pin u_alu|result0_i I0[3] -pin u_alu|result0_i__0 I0[3] -pin u_alu|result0_i__1 I0[3]
load net u_alu|op_a[4] -attr @rip op_a[4] -attr @name op_a[4] -hierPin u_alu op_a[4] -pin u_alu|g_add_opt.u_add a[4] -pin u_alu|g_mul_opt.u_mul a[4] -pin u_alu|result0_i I0[4] -pin u_alu|result0_i__0 I0[4] -pin u_alu|result0_i__1 I0[4]
load net u_alu|op_a[5] -attr @rip op_a[5] -attr @name op_a[5] -hierPin u_alu op_a[5] -pin u_alu|g_add_opt.u_add a[5] -pin u_alu|g_mul_opt.u_mul a[5] -pin u_alu|result0_i I0[5] -pin u_alu|result0_i__0 I0[5] -pin u_alu|result0_i__1 I0[5]
load net u_alu|op_a[6] -attr @rip op_a[6] -attr @name op_a[6] -hierPin u_alu op_a[6] -pin u_alu|g_add_opt.u_add a[6] -pin u_alu|g_mul_opt.u_mul a[6] -pin u_alu|result0_i I0[6] -pin u_alu|result0_i__0 I0[6] -pin u_alu|result0_i__1 I0[6]
load net u_alu|op_a[7] -attr @rip op_a[7] -attr @name op_a[7] -hierPin u_alu op_a[7] -pin u_alu|g_add_opt.u_add a[7] -pin u_alu|g_mul_opt.u_mul a[7] -pin u_alu|result0_i I0[7] -pin u_alu|result0_i__0 I0[7] -pin u_alu|result0_i__1 I0[7]
load net u_alu|op_a[8] -attr @rip op_a[8] -attr @name op_a[8] -hierPin u_alu op_a[8] -pin u_alu|g_add_opt.u_add a[8] -pin u_alu|g_mul_opt.u_mul a[8] -pin u_alu|result0_i I0[8] -pin u_alu|result0_i__0 I0[8] -pin u_alu|result0_i__1 I0[8]
load net u_alu|op_a[9] -attr @rip op_a[9] -attr @name op_a[9] -hierPin u_alu op_a[9] -pin u_alu|g_add_opt.u_add a[9] -pin u_alu|g_mul_opt.u_mul a[9] -pin u_alu|result0_i I0[9] -pin u_alu|result0_i__0 I0[9] -pin u_alu|result0_i__1 I0[9]
load net u_alu|op_b[0] -attr @rip op_b[0] -attr @name op_b[0] -hierPin u_alu op_b[0] -pin u_alu|g_add_opt.u_add b[0] -pin u_alu|g_mul_opt.u_mul b[0] -pin u_alu|result0_i I1[0] -pin u_alu|result0_i__0 I1[0] -pin u_alu|result0_i__1 I1[0]
load net u_alu|op_b[10] -attr @rip op_b[10] -attr @name op_b[10] -hierPin u_alu op_b[10] -pin u_alu|g_add_opt.u_add b[10] -pin u_alu|g_mul_opt.u_mul b[10] -pin u_alu|result0_i I1[10] -pin u_alu|result0_i__0 I1[10] -pin u_alu|result0_i__1 I1[10]
load net u_alu|op_b[11] -attr @rip op_b[11] -attr @name op_b[11] -hierPin u_alu op_b[11] -pin u_alu|g_add_opt.u_add b[11] -pin u_alu|g_mul_opt.u_mul b[11] -pin u_alu|result0_i I1[11] -pin u_alu|result0_i__0 I1[11] -pin u_alu|result0_i__1 I1[11]
load net u_alu|op_b[12] -attr @rip op_b[12] -attr @name op_b[12] -hierPin u_alu op_b[12] -pin u_alu|g_add_opt.u_add b[12] -pin u_alu|g_mul_opt.u_mul b[12] -pin u_alu|result0_i I1[12] -pin u_alu|result0_i__0 I1[12] -pin u_alu|result0_i__1 I1[12]
load net u_alu|op_b[13] -attr @rip op_b[13] -attr @name op_b[13] -hierPin u_alu op_b[13] -pin u_alu|g_add_opt.u_add b[13] -pin u_alu|g_mul_opt.u_mul b[13] -pin u_alu|result0_i I1[13] -pin u_alu|result0_i__0 I1[13] -pin u_alu|result0_i__1 I1[13]
load net u_alu|op_b[14] -attr @rip op_b[14] -attr @name op_b[14] -hierPin u_alu op_b[14] -pin u_alu|g_add_opt.u_add b[14] -pin u_alu|g_mul_opt.u_mul b[14] -pin u_alu|result0_i I1[14] -pin u_alu|result0_i__0 I1[14] -pin u_alu|result0_i__1 I1[14]
load net u_alu|op_b[15] -attr @rip op_b[15] -attr @name op_b[15] -hierPin u_alu op_b[15] -pin u_alu|g_add_opt.u_add b[15] -pin u_alu|g_mul_opt.u_mul b[15] -pin u_alu|result0_i I1[15] -pin u_alu|result0_i__0 I1[15] -pin u_alu|result0_i__1 I1[15]
load net u_alu|op_b[16] -attr @rip op_b[16] -attr @name op_b[16] -hierPin u_alu op_b[16] -pin u_alu|g_add_opt.u_add b[16] -pin u_alu|g_mul_opt.u_mul b[16] -pin u_alu|result0_i I1[16] -pin u_alu|result0_i__0 I1[16] -pin u_alu|result0_i__1 I1[16]
load net u_alu|op_b[17] -attr @rip op_b[17] -attr @name op_b[17] -hierPin u_alu op_b[17] -pin u_alu|g_add_opt.u_add b[17] -pin u_alu|g_mul_opt.u_mul b[17] -pin u_alu|result0_i I1[17] -pin u_alu|result0_i__0 I1[17] -pin u_alu|result0_i__1 I1[17]
load net u_alu|op_b[18] -attr @rip op_b[18] -attr @name op_b[18] -hierPin u_alu op_b[18] -pin u_alu|g_add_opt.u_add b[18] -pin u_alu|g_mul_opt.u_mul b[18] -pin u_alu|result0_i I1[18] -pin u_alu|result0_i__0 I1[18] -pin u_alu|result0_i__1 I1[18]
load net u_alu|op_b[19] -attr @rip op_b[19] -attr @name op_b[19] -hierPin u_alu op_b[19] -pin u_alu|g_add_opt.u_add b[19] -pin u_alu|g_mul_opt.u_mul b[19] -pin u_alu|result0_i I1[19] -pin u_alu|result0_i__0 I1[19] -pin u_alu|result0_i__1 I1[19]
load net u_alu|op_b[1] -attr @rip op_b[1] -attr @name op_b[1] -hierPin u_alu op_b[1] -pin u_alu|g_add_opt.u_add b[1] -pin u_alu|g_mul_opt.u_mul b[1] -pin u_alu|result0_i I1[1] -pin u_alu|result0_i__0 I1[1] -pin u_alu|result0_i__1 I1[1]
load net u_alu|op_b[20] -attr @rip op_b[20] -attr @name op_b[20] -hierPin u_alu op_b[20] -pin u_alu|g_add_opt.u_add b[20] -pin u_alu|g_mul_opt.u_mul b[20] -pin u_alu|result0_i I1[20] -pin u_alu|result0_i__0 I1[20] -pin u_alu|result0_i__1 I1[20]
load net u_alu|op_b[21] -attr @rip op_b[21] -attr @name op_b[21] -hierPin u_alu op_b[21] -pin u_alu|g_add_opt.u_add b[21] -pin u_alu|g_mul_opt.u_mul b[21] -pin u_alu|result0_i I1[21] -pin u_alu|result0_i__0 I1[21] -pin u_alu|result0_i__1 I1[21]
load net u_alu|op_b[22] -attr @rip op_b[22] -attr @name op_b[22] -hierPin u_alu op_b[22] -pin u_alu|g_add_opt.u_add b[22] -pin u_alu|g_mul_opt.u_mul b[22] -pin u_alu|result0_i I1[22] -pin u_alu|result0_i__0 I1[22] -pin u_alu|result0_i__1 I1[22]
load net u_alu|op_b[23] -attr @rip op_b[23] -attr @name op_b[23] -hierPin u_alu op_b[23] -pin u_alu|g_add_opt.u_add b[23] -pin u_alu|g_mul_opt.u_mul b[23] -pin u_alu|result0_i I1[23] -pin u_alu|result0_i__0 I1[23] -pin u_alu|result0_i__1 I1[23]
load net u_alu|op_b[24] -attr @rip op_b[24] -attr @name op_b[24] -hierPin u_alu op_b[24] -pin u_alu|g_add_opt.u_add b[24] -pin u_alu|g_mul_opt.u_mul b[24] -pin u_alu|result0_i I1[24] -pin u_alu|result0_i__0 I1[24] -pin u_alu|result0_i__1 I1[24]
load net u_alu|op_b[25] -attr @rip op_b[25] -attr @name op_b[25] -hierPin u_alu op_b[25] -pin u_alu|g_add_opt.u_add b[25] -pin u_alu|g_mul_opt.u_mul b[25] -pin u_alu|result0_i I1[25] -pin u_alu|result0_i__0 I1[25] -pin u_alu|result0_i__1 I1[25]
load net u_alu|op_b[26] -attr @rip op_b[26] -attr @name op_b[26] -hierPin u_alu op_b[26] -pin u_alu|g_add_opt.u_add b[26] -pin u_alu|g_mul_opt.u_mul b[26] -pin u_alu|result0_i I1[26] -pin u_alu|result0_i__0 I1[26] -pin u_alu|result0_i__1 I1[26]
load net u_alu|op_b[27] -attr @rip op_b[27] -attr @name op_b[27] -hierPin u_alu op_b[27] -pin u_alu|g_add_opt.u_add b[27] -pin u_alu|g_mul_opt.u_mul b[27] -pin u_alu|result0_i I1[27] -pin u_alu|result0_i__0 I1[27] -pin u_alu|result0_i__1 I1[27]
load net u_alu|op_b[28] -attr @rip op_b[28] -attr @name op_b[28] -hierPin u_alu op_b[28] -pin u_alu|g_add_opt.u_add b[28] -pin u_alu|g_mul_opt.u_mul b[28] -pin u_alu|result0_i I1[28] -pin u_alu|result0_i__0 I1[28] -pin u_alu|result0_i__1 I1[28]
load net u_alu|op_b[29] -attr @rip op_b[29] -attr @name op_b[29] -hierPin u_alu op_b[29] -pin u_alu|g_add_opt.u_add b[29] -pin u_alu|g_mul_opt.u_mul b[29] -pin u_alu|result0_i I1[29] -pin u_alu|result0_i__0 I1[29] -pin u_alu|result0_i__1 I1[29]
load net u_alu|op_b[2] -attr @rip op_b[2] -attr @name op_b[2] -hierPin u_alu op_b[2] -pin u_alu|g_add_opt.u_add b[2] -pin u_alu|g_mul_opt.u_mul b[2] -pin u_alu|result0_i I1[2] -pin u_alu|result0_i__0 I1[2] -pin u_alu|result0_i__1 I1[2]
load net u_alu|op_b[30] -attr @rip op_b[30] -attr @name op_b[30] -hierPin u_alu op_b[30] -pin u_alu|g_add_opt.u_add b[30] -pin u_alu|g_mul_opt.u_mul b[30] -pin u_alu|result0_i I1[30] -pin u_alu|result0_i__0 I1[30] -pin u_alu|result0_i__1 I1[30]
load net u_alu|op_b[31] -attr @rip op_b[31] -attr @name op_b[31] -hierPin u_alu op_b[31] -pin u_alu|g_add_opt.u_add b[31] -pin u_alu|g_mul_opt.u_mul b[31] -pin u_alu|result0_i I1[31] -pin u_alu|result0_i__0 I1[31] -pin u_alu|result0_i__1 I1[31]
load net u_alu|op_b[3] -attr @rip op_b[3] -attr @name op_b[3] -hierPin u_alu op_b[3] -pin u_alu|g_add_opt.u_add b[3] -pin u_alu|g_mul_opt.u_mul b[3] -pin u_alu|result0_i I1[3] -pin u_alu|result0_i__0 I1[3] -pin u_alu|result0_i__1 I1[3]
load net u_alu|op_b[4] -attr @rip op_b[4] -attr @name op_b[4] -hierPin u_alu op_b[4] -pin u_alu|g_add_opt.u_add b[4] -pin u_alu|g_mul_opt.u_mul b[4] -pin u_alu|result0_i I1[4] -pin u_alu|result0_i__0 I1[4] -pin u_alu|result0_i__1 I1[4]
load net u_alu|op_b[5] -attr @rip op_b[5] -attr @name op_b[5] -hierPin u_alu op_b[5] -pin u_alu|g_add_opt.u_add b[5] -pin u_alu|g_mul_opt.u_mul b[5] -pin u_alu|result0_i I1[5] -pin u_alu|result0_i__0 I1[5] -pin u_alu|result0_i__1 I1[5]
load net u_alu|op_b[6] -attr @rip op_b[6] -attr @name op_b[6] -hierPin u_alu op_b[6] -pin u_alu|g_add_opt.u_add b[6] -pin u_alu|g_mul_opt.u_mul b[6] -pin u_alu|result0_i I1[6] -pin u_alu|result0_i__0 I1[6] -pin u_alu|result0_i__1 I1[6]
load net u_alu|op_b[7] -attr @rip op_b[7] -attr @name op_b[7] -hierPin u_alu op_b[7] -pin u_alu|g_add_opt.u_add b[7] -pin u_alu|g_mul_opt.u_mul b[7] -pin u_alu|result0_i I1[7] -pin u_alu|result0_i__0 I1[7] -pin u_alu|result0_i__1 I1[7]
load net u_alu|op_b[8] -attr @rip op_b[8] -attr @name op_b[8] -hierPin u_alu op_b[8] -pin u_alu|g_add_opt.u_add b[8] -pin u_alu|g_mul_opt.u_mul b[8] -pin u_alu|result0_i I1[8] -pin u_alu|result0_i__0 I1[8] -pin u_alu|result0_i__1 I1[8]
load net u_alu|op_b[9] -attr @rip op_b[9] -attr @name op_b[9] -hierPin u_alu op_b[9] -pin u_alu|g_add_opt.u_add b[9] -pin u_alu|g_mul_opt.u_mul b[9] -pin u_alu|result0_i I1[9] -pin u_alu|result0_i__0 I1[9] -pin u_alu|result0_i__1 I1[9]
load net u_alu|result0[0] -attr @rip O[0] -attr @name result0[0] -pin u_alu|result0_i__1 O[0] -pin u_alu|result_i I4[0]
load net u_alu|result0[10] -attr @rip O[10] -attr @name result0[10] -pin u_alu|result0_i__1 O[10] -pin u_alu|result_i I4[10]
load net u_alu|result0[11] -attr @rip O[11] -attr @name result0[11] -pin u_alu|result0_i__1 O[11] -pin u_alu|result_i I4[11]
load net u_alu|result0[12] -attr @rip O[12] -attr @name result0[12] -pin u_alu|result0_i__1 O[12] -pin u_alu|result_i I4[12]
load net u_alu|result0[13] -attr @rip O[13] -attr @name result0[13] -pin u_alu|result0_i__1 O[13] -pin u_alu|result_i I4[13]
load net u_alu|result0[14] -attr @rip O[14] -attr @name result0[14] -pin u_alu|result0_i__1 O[14] -pin u_alu|result_i I4[14]
load net u_alu|result0[15] -attr @rip O[15] -attr @name result0[15] -pin u_alu|result0_i__1 O[15] -pin u_alu|result_i I4[15]
load net u_alu|result0[16] -attr @rip O[16] -attr @name result0[16] -pin u_alu|result0_i__1 O[16] -pin u_alu|result_i I4[16]
load net u_alu|result0[17] -attr @rip O[17] -attr @name result0[17] -pin u_alu|result0_i__1 O[17] -pin u_alu|result_i I4[17]
load net u_alu|result0[18] -attr @rip O[18] -attr @name result0[18] -pin u_alu|result0_i__1 O[18] -pin u_alu|result_i I4[18]
load net u_alu|result0[19] -attr @rip O[19] -attr @name result0[19] -pin u_alu|result0_i__1 O[19] -pin u_alu|result_i I4[19]
load net u_alu|result0[1] -attr @rip O[1] -attr @name result0[1] -pin u_alu|result0_i__1 O[1] -pin u_alu|result_i I4[1]
load net u_alu|result0[20] -attr @rip O[20] -attr @name result0[20] -pin u_alu|result0_i__1 O[20] -pin u_alu|result_i I4[20]
load net u_alu|result0[21] -attr @rip O[21] -attr @name result0[21] -pin u_alu|result0_i__1 O[21] -pin u_alu|result_i I4[21]
load net u_alu|result0[22] -attr @rip O[22] -attr @name result0[22] -pin u_alu|result0_i__1 O[22] -pin u_alu|result_i I4[22]
load net u_alu|result0[23] -attr @rip O[23] -attr @name result0[23] -pin u_alu|result0_i__1 O[23] -pin u_alu|result_i I4[23]
load net u_alu|result0[24] -attr @rip O[24] -attr @name result0[24] -pin u_alu|result0_i__1 O[24] -pin u_alu|result_i I4[24]
load net u_alu|result0[25] -attr @rip O[25] -attr @name result0[25] -pin u_alu|result0_i__1 O[25] -pin u_alu|result_i I4[25]
load net u_alu|result0[26] -attr @rip O[26] -attr @name result0[26] -pin u_alu|result0_i__1 O[26] -pin u_alu|result_i I4[26]
load net u_alu|result0[27] -attr @rip O[27] -attr @name result0[27] -pin u_alu|result0_i__1 O[27] -pin u_alu|result_i I4[27]
load net u_alu|result0[28] -attr @rip O[28] -attr @name result0[28] -pin u_alu|result0_i__1 O[28] -pin u_alu|result_i I4[28]
load net u_alu|result0[29] -attr @rip O[29] -attr @name result0[29] -pin u_alu|result0_i__1 O[29] -pin u_alu|result_i I4[29]
load net u_alu|result0[2] -attr @rip O[2] -attr @name result0[2] -pin u_alu|result0_i__1 O[2] -pin u_alu|result_i I4[2]
load net u_alu|result0[30] -attr @rip O[30] -attr @name result0[30] -pin u_alu|result0_i__1 O[30] -pin u_alu|result_i I4[30]
load net u_alu|result0[31] -attr @rip O[31] -attr @name result0[31] -pin u_alu|result0_i__1 O[31] -pin u_alu|result_i I4[31]
load net u_alu|result0[3] -attr @rip O[3] -attr @name result0[3] -pin u_alu|result0_i__1 O[3] -pin u_alu|result_i I4[3]
load net u_alu|result0[4] -attr @rip O[4] -attr @name result0[4] -pin u_alu|result0_i__1 O[4] -pin u_alu|result_i I4[4]
load net u_alu|result0[5] -attr @rip O[5] -attr @name result0[5] -pin u_alu|result0_i__1 O[5] -pin u_alu|result_i I4[5]
load net u_alu|result0[6] -attr @rip O[6] -attr @name result0[6] -pin u_alu|result0_i__1 O[6] -pin u_alu|result_i I4[6]
load net u_alu|result0[7] -attr @rip O[7] -attr @name result0[7] -pin u_alu|result0_i__1 O[7] -pin u_alu|result_i I4[7]
load net u_alu|result0[8] -attr @rip O[8] -attr @name result0[8] -pin u_alu|result0_i__1 O[8] -pin u_alu|result_i I4[8]
load net u_alu|result0[9] -attr @rip O[9] -attr @name result0[9] -pin u_alu|result0_i__1 O[9] -pin u_alu|result_i I4[9]
load net u_alu|result0_i__0_n_0 -attr @rip O[31] -attr @name result0_i__0_n_0 -pin u_alu|result0_i__0 O[31] -pin u_alu|result_i I3[31]
load net u_alu|result0_i__0_n_1 -attr @rip O[30] -attr @name result0_i__0_n_1 -pin u_alu|result0_i__0 O[30] -pin u_alu|result_i I3[30]
load net u_alu|result0_i__0_n_10 -attr @rip O[21] -attr @name result0_i__0_n_10 -pin u_alu|result0_i__0 O[21] -pin u_alu|result_i I3[21]
load net u_alu|result0_i__0_n_11 -attr @rip O[20] -attr @name result0_i__0_n_11 -pin u_alu|result0_i__0 O[20] -pin u_alu|result_i I3[20]
load net u_alu|result0_i__0_n_12 -attr @rip O[19] -attr @name result0_i__0_n_12 -pin u_alu|result0_i__0 O[19] -pin u_alu|result_i I3[19]
load net u_alu|result0_i__0_n_13 -attr @rip O[18] -attr @name result0_i__0_n_13 -pin u_alu|result0_i__0 O[18] -pin u_alu|result_i I3[18]
load net u_alu|result0_i__0_n_14 -attr @rip O[17] -attr @name result0_i__0_n_14 -pin u_alu|result0_i__0 O[17] -pin u_alu|result_i I3[17]
load net u_alu|result0_i__0_n_15 -attr @rip O[16] -attr @name result0_i__0_n_15 -pin u_alu|result0_i__0 O[16] -pin u_alu|result_i I3[16]
load net u_alu|result0_i__0_n_16 -attr @rip O[15] -attr @name result0_i__0_n_16 -pin u_alu|result0_i__0 O[15] -pin u_alu|result_i I3[15]
load net u_alu|result0_i__0_n_17 -attr @rip O[14] -attr @name result0_i__0_n_17 -pin u_alu|result0_i__0 O[14] -pin u_alu|result_i I3[14]
load net u_alu|result0_i__0_n_18 -attr @rip O[13] -attr @name result0_i__0_n_18 -pin u_alu|result0_i__0 O[13] -pin u_alu|result_i I3[13]
load net u_alu|result0_i__0_n_19 -attr @rip O[12] -attr @name result0_i__0_n_19 -pin u_alu|result0_i__0 O[12] -pin u_alu|result_i I3[12]
load net u_alu|result0_i__0_n_2 -attr @rip O[29] -attr @name result0_i__0_n_2 -pin u_alu|result0_i__0 O[29] -pin u_alu|result_i I3[29]
load net u_alu|result0_i__0_n_20 -attr @rip O[11] -attr @name result0_i__0_n_20 -pin u_alu|result0_i__0 O[11] -pin u_alu|result_i I3[11]
load net u_alu|result0_i__0_n_21 -attr @rip O[10] -attr @name result0_i__0_n_21 -pin u_alu|result0_i__0 O[10] -pin u_alu|result_i I3[10]
load net u_alu|result0_i__0_n_22 -attr @rip O[9] -attr @name result0_i__0_n_22 -pin u_alu|result0_i__0 O[9] -pin u_alu|result_i I3[9]
load net u_alu|result0_i__0_n_23 -attr @rip O[8] -attr @name result0_i__0_n_23 -pin u_alu|result0_i__0 O[8] -pin u_alu|result_i I3[8]
load net u_alu|result0_i__0_n_24 -attr @rip O[7] -attr @name result0_i__0_n_24 -pin u_alu|result0_i__0 O[7] -pin u_alu|result_i I3[7]
load net u_alu|result0_i__0_n_25 -attr @rip O[6] -attr @name result0_i__0_n_25 -pin u_alu|result0_i__0 O[6] -pin u_alu|result_i I3[6]
load net u_alu|result0_i__0_n_26 -attr @rip O[5] -attr @name result0_i__0_n_26 -pin u_alu|result0_i__0 O[5] -pin u_alu|result_i I3[5]
load net u_alu|result0_i__0_n_27 -attr @rip O[4] -attr @name result0_i__0_n_27 -pin u_alu|result0_i__0 O[4] -pin u_alu|result_i I3[4]
load net u_alu|result0_i__0_n_28 -attr @rip O[3] -attr @name result0_i__0_n_28 -pin u_alu|result0_i__0 O[3] -pin u_alu|result_i I3[3]
load net u_alu|result0_i__0_n_29 -attr @rip O[2] -attr @name result0_i__0_n_29 -pin u_alu|result0_i__0 O[2] -pin u_alu|result_i I3[2]
load net u_alu|result0_i__0_n_3 -attr @rip O[28] -attr @name result0_i__0_n_3 -pin u_alu|result0_i__0 O[28] -pin u_alu|result_i I3[28]
load net u_alu|result0_i__0_n_30 -attr @rip O[1] -attr @name result0_i__0_n_30 -pin u_alu|result0_i__0 O[1] -pin u_alu|result_i I3[1]
load net u_alu|result0_i__0_n_31 -attr @rip O[0] -attr @name result0_i__0_n_31 -pin u_alu|result0_i__0 O[0] -pin u_alu|result_i I3[0]
load net u_alu|result0_i__0_n_4 -attr @rip O[27] -attr @name result0_i__0_n_4 -pin u_alu|result0_i__0 O[27] -pin u_alu|result_i I3[27]
load net u_alu|result0_i__0_n_5 -attr @rip O[26] -attr @name result0_i__0_n_5 -pin u_alu|result0_i__0 O[26] -pin u_alu|result_i I3[26]
load net u_alu|result0_i__0_n_6 -attr @rip O[25] -attr @name result0_i__0_n_6 -pin u_alu|result0_i__0 O[25] -pin u_alu|result_i I3[25]
load net u_alu|result0_i__0_n_7 -attr @rip O[24] -attr @name result0_i__0_n_7 -pin u_alu|result0_i__0 O[24] -pin u_alu|result_i I3[24]
load net u_alu|result0_i__0_n_8 -attr @rip O[23] -attr @name result0_i__0_n_8 -pin u_alu|result0_i__0 O[23] -pin u_alu|result_i I3[23]
load net u_alu|result0_i__0_n_9 -attr @rip O[22] -attr @name result0_i__0_n_9 -pin u_alu|result0_i__0 O[22] -pin u_alu|result_i I3[22]
load net u_alu|result0_i_n_0 -attr @rip O[31] -attr @name result0_i_n_0 -pin u_alu|result0_i O[31] -pin u_alu|result_i I2[31]
load net u_alu|result0_i_n_1 -attr @rip O[30] -attr @name result0_i_n_1 -pin u_alu|result0_i O[30] -pin u_alu|result_i I2[30]
load net u_alu|result0_i_n_10 -attr @rip O[21] -attr @name result0_i_n_10 -pin u_alu|result0_i O[21] -pin u_alu|result_i I2[21]
load net u_alu|result0_i_n_11 -attr @rip O[20] -attr @name result0_i_n_11 -pin u_alu|result0_i O[20] -pin u_alu|result_i I2[20]
load net u_alu|result0_i_n_12 -attr @rip O[19] -attr @name result0_i_n_12 -pin u_alu|result0_i O[19] -pin u_alu|result_i I2[19]
load net u_alu|result0_i_n_13 -attr @rip O[18] -attr @name result0_i_n_13 -pin u_alu|result0_i O[18] -pin u_alu|result_i I2[18]
load net u_alu|result0_i_n_14 -attr @rip O[17] -attr @name result0_i_n_14 -pin u_alu|result0_i O[17] -pin u_alu|result_i I2[17]
load net u_alu|result0_i_n_15 -attr @rip O[16] -attr @name result0_i_n_15 -pin u_alu|result0_i O[16] -pin u_alu|result_i I2[16]
load net u_alu|result0_i_n_16 -attr @rip O[15] -attr @name result0_i_n_16 -pin u_alu|result0_i O[15] -pin u_alu|result_i I2[15]
load net u_alu|result0_i_n_17 -attr @rip O[14] -attr @name result0_i_n_17 -pin u_alu|result0_i O[14] -pin u_alu|result_i I2[14]
load net u_alu|result0_i_n_18 -attr @rip O[13] -attr @name result0_i_n_18 -pin u_alu|result0_i O[13] -pin u_alu|result_i I2[13]
load net u_alu|result0_i_n_19 -attr @rip O[12] -attr @name result0_i_n_19 -pin u_alu|result0_i O[12] -pin u_alu|result_i I2[12]
load net u_alu|result0_i_n_2 -attr @rip O[29] -attr @name result0_i_n_2 -pin u_alu|result0_i O[29] -pin u_alu|result_i I2[29]
load net u_alu|result0_i_n_20 -attr @rip O[11] -attr @name result0_i_n_20 -pin u_alu|result0_i O[11] -pin u_alu|result_i I2[11]
load net u_alu|result0_i_n_21 -attr @rip O[10] -attr @name result0_i_n_21 -pin u_alu|result0_i O[10] -pin u_alu|result_i I2[10]
load net u_alu|result0_i_n_22 -attr @rip O[9] -attr @name result0_i_n_22 -pin u_alu|result0_i O[9] -pin u_alu|result_i I2[9]
load net u_alu|result0_i_n_23 -attr @rip O[8] -attr @name result0_i_n_23 -pin u_alu|result0_i O[8] -pin u_alu|result_i I2[8]
load net u_alu|result0_i_n_24 -attr @rip O[7] -attr @name result0_i_n_24 -pin u_alu|result0_i O[7] -pin u_alu|result_i I2[7]
load net u_alu|result0_i_n_25 -attr @rip O[6] -attr @name result0_i_n_25 -pin u_alu|result0_i O[6] -pin u_alu|result_i I2[6]
load net u_alu|result0_i_n_26 -attr @rip O[5] -attr @name result0_i_n_26 -pin u_alu|result0_i O[5] -pin u_alu|result_i I2[5]
load net u_alu|result0_i_n_27 -attr @rip O[4] -attr @name result0_i_n_27 -pin u_alu|result0_i O[4] -pin u_alu|result_i I2[4]
load net u_alu|result0_i_n_28 -attr @rip O[3] -attr @name result0_i_n_28 -pin u_alu|result0_i O[3] -pin u_alu|result_i I2[3]
load net u_alu|result0_i_n_29 -attr @rip O[2] -attr @name result0_i_n_29 -pin u_alu|result0_i O[2] -pin u_alu|result_i I2[2]
load net u_alu|result0_i_n_3 -attr @rip O[28] -attr @name result0_i_n_3 -pin u_alu|result0_i O[28] -pin u_alu|result_i I2[28]
load net u_alu|result0_i_n_30 -attr @rip O[1] -attr @name result0_i_n_30 -pin u_alu|result0_i O[1] -pin u_alu|result_i I2[1]
load net u_alu|result0_i_n_31 -attr @rip O[0] -attr @name result0_i_n_31 -pin u_alu|result0_i O[0] -pin u_alu|result_i I2[0]
load net u_alu|result0_i_n_4 -attr @rip O[27] -attr @name result0_i_n_4 -pin u_alu|result0_i O[27] -pin u_alu|result_i I2[27]
load net u_alu|result0_i_n_5 -attr @rip O[26] -attr @name result0_i_n_5 -pin u_alu|result0_i O[26] -pin u_alu|result_i I2[26]
load net u_alu|result0_i_n_6 -attr @rip O[25] -attr @name result0_i_n_6 -pin u_alu|result0_i O[25] -pin u_alu|result_i I2[25]
load net u_alu|result0_i_n_7 -attr @rip O[24] -attr @name result0_i_n_7 -pin u_alu|result0_i O[24] -pin u_alu|result_i I2[24]
load net u_alu|result0_i_n_8 -attr @rip O[23] -attr @name result0_i_n_8 -pin u_alu|result0_i O[23] -pin u_alu|result_i I2[23]
load net u_alu|result0_i_n_9 -attr @rip O[22] -attr @name result0_i_n_9 -pin u_alu|result0_i O[22] -pin u_alu|result_i I2[22]
load net u_alu|result[0] -attr @rip O[0] -attr @name result[0] -hierPin u_alu result[0] -pin u_alu|result_i O[0] -pin u_alu|zero_i I0[0]
load net u_alu|result[10] -attr @rip O[10] -attr @name result[10] -hierPin u_alu result[10] -pin u_alu|result_i O[10] -pin u_alu|zero_i I0[10]
load net u_alu|result[11] -attr @rip O[11] -attr @name result[11] -hierPin u_alu result[11] -pin u_alu|result_i O[11] -pin u_alu|zero_i I0[11]
load net u_alu|result[12] -attr @rip O[12] -attr @name result[12] -hierPin u_alu result[12] -pin u_alu|result_i O[12] -pin u_alu|zero_i I0[12]
load net u_alu|result[13] -attr @rip O[13] -attr @name result[13] -hierPin u_alu result[13] -pin u_alu|result_i O[13] -pin u_alu|zero_i I0[13]
load net u_alu|result[14] -attr @rip O[14] -attr @name result[14] -hierPin u_alu result[14] -pin u_alu|result_i O[14] -pin u_alu|zero_i I0[14]
load net u_alu|result[15] -attr @rip O[15] -attr @name result[15] -hierPin u_alu result[15] -pin u_alu|result_i O[15] -pin u_alu|zero_i I0[15]
load net u_alu|result[16] -attr @rip O[16] -attr @name result[16] -hierPin u_alu result[16] -pin u_alu|result_i O[16] -pin u_alu|zero_i I0[16]
load net u_alu|result[17] -attr @rip O[17] -attr @name result[17] -hierPin u_alu result[17] -pin u_alu|result_i O[17] -pin u_alu|zero_i I0[17]
load net u_alu|result[18] -attr @rip O[18] -attr @name result[18] -hierPin u_alu result[18] -pin u_alu|result_i O[18] -pin u_alu|zero_i I0[18]
load net u_alu|result[19] -attr @rip O[19] -attr @name result[19] -hierPin u_alu result[19] -pin u_alu|result_i O[19] -pin u_alu|zero_i I0[19]
load net u_alu|result[1] -attr @rip O[1] -attr @name result[1] -hierPin u_alu result[1] -pin u_alu|result_i O[1] -pin u_alu|zero_i I0[1]
load net u_alu|result[20] -attr @rip O[20] -attr @name result[20] -hierPin u_alu result[20] -pin u_alu|result_i O[20] -pin u_alu|zero_i I0[20]
load net u_alu|result[21] -attr @rip O[21] -attr @name result[21] -hierPin u_alu result[21] -pin u_alu|result_i O[21] -pin u_alu|zero_i I0[21]
load net u_alu|result[22] -attr @rip O[22] -attr @name result[22] -hierPin u_alu result[22] -pin u_alu|result_i O[22] -pin u_alu|zero_i I0[22]
load net u_alu|result[23] -attr @rip O[23] -attr @name result[23] -hierPin u_alu result[23] -pin u_alu|result_i O[23] -pin u_alu|zero_i I0[23]
load net u_alu|result[24] -attr @rip O[24] -attr @name result[24] -hierPin u_alu result[24] -pin u_alu|result_i O[24] -pin u_alu|zero_i I0[24]
load net u_alu|result[25] -attr @rip O[25] -attr @name result[25] -hierPin u_alu result[25] -pin u_alu|result_i O[25] -pin u_alu|zero_i I0[25]
load net u_alu|result[26] -attr @rip O[26] -attr @name result[26] -hierPin u_alu result[26] -pin u_alu|result_i O[26] -pin u_alu|zero_i I0[26]
load net u_alu|result[27] -attr @rip O[27] -attr @name result[27] -hierPin u_alu result[27] -pin u_alu|result_i O[27] -pin u_alu|zero_i I0[27]
load net u_alu|result[28] -attr @rip O[28] -attr @name result[28] -hierPin u_alu result[28] -pin u_alu|result_i O[28] -pin u_alu|zero_i I0[28]
load net u_alu|result[29] -attr @rip O[29] -attr @name result[29] -hierPin u_alu result[29] -pin u_alu|result_i O[29] -pin u_alu|zero_i I0[29]
load net u_alu|result[2] -attr @rip O[2] -attr @name result[2] -hierPin u_alu result[2] -pin u_alu|result_i O[2] -pin u_alu|zero_i I0[2]
load net u_alu|result[30] -attr @rip O[30] -attr @name result[30] -hierPin u_alu result[30] -pin u_alu|result_i O[30] -pin u_alu|zero_i I0[30]
load net u_alu|result[31] -attr @rip O[31] -attr @name result[31] -hierPin u_alu result[31] -pin u_alu|result_i O[31] -pin u_alu|zero_i I0[31]
load net u_alu|result[3] -attr @rip O[3] -attr @name result[3] -hierPin u_alu result[3] -pin u_alu|result_i O[3] -pin u_alu|zero_i I0[3]
load net u_alu|result[4] -attr @rip O[4] -attr @name result[4] -hierPin u_alu result[4] -pin u_alu|result_i O[4] -pin u_alu|zero_i I0[4]
load net u_alu|result[5] -attr @rip O[5] -attr @name result[5] -hierPin u_alu result[5] -pin u_alu|result_i O[5] -pin u_alu|zero_i I0[5]
load net u_alu|result[6] -attr @rip O[6] -attr @name result[6] -hierPin u_alu result[6] -pin u_alu|result_i O[6] -pin u_alu|zero_i I0[6]
load net u_alu|result[7] -attr @rip O[7] -attr @name result[7] -hierPin u_alu result[7] -pin u_alu|result_i O[7] -pin u_alu|zero_i I0[7]
load net u_alu|result[8] -attr @rip O[8] -attr @name result[8] -hierPin u_alu result[8] -pin u_alu|result_i O[8] -pin u_alu|zero_i I0[8]
load net u_alu|result[9] -attr @rip O[9] -attr @name result[9] -hierPin u_alu result[9] -pin u_alu|result_i O[9] -pin u_alu|zero_i I0[9]
load net u_alu|sum_opt[0] -attr @rip sum[0] -attr @name sum_opt[0] -pin u_alu|g_add_opt.u_add sum[0] -pin u_alu|result_i I0[0] -pin u_alu|result_i I1[0]
load net u_alu|sum_opt[10] -attr @rip sum[10] -attr @name sum_opt[10] -pin u_alu|g_add_opt.u_add sum[10] -pin u_alu|result_i I0[10] -pin u_alu|result_i I1[10]
load net u_alu|sum_opt[11] -attr @rip sum[11] -attr @name sum_opt[11] -pin u_alu|g_add_opt.u_add sum[11] -pin u_alu|result_i I0[11] -pin u_alu|result_i I1[11]
load net u_alu|sum_opt[12] -attr @rip sum[12] -attr @name sum_opt[12] -pin u_alu|g_add_opt.u_add sum[12] -pin u_alu|result_i I0[12] -pin u_alu|result_i I1[12]
load net u_alu|sum_opt[13] -attr @rip sum[13] -attr @name sum_opt[13] -pin u_alu|g_add_opt.u_add sum[13] -pin u_alu|result_i I0[13] -pin u_alu|result_i I1[13]
load net u_alu|sum_opt[14] -attr @rip sum[14] -attr @name sum_opt[14] -pin u_alu|g_add_opt.u_add sum[14] -pin u_alu|result_i I0[14] -pin u_alu|result_i I1[14]
load net u_alu|sum_opt[15] -attr @rip sum[15] -attr @name sum_opt[15] -pin u_alu|g_add_opt.u_add sum[15] -pin u_alu|result_i I0[15] -pin u_alu|result_i I1[15]
load net u_alu|sum_opt[16] -attr @rip sum[16] -attr @name sum_opt[16] -pin u_alu|g_add_opt.u_add sum[16] -pin u_alu|result_i I0[16] -pin u_alu|result_i I1[16]
load net u_alu|sum_opt[17] -attr @rip sum[17] -attr @name sum_opt[17] -pin u_alu|g_add_opt.u_add sum[17] -pin u_alu|result_i I0[17] -pin u_alu|result_i I1[17]
load net u_alu|sum_opt[18] -attr @rip sum[18] -attr @name sum_opt[18] -pin u_alu|g_add_opt.u_add sum[18] -pin u_alu|result_i I0[18] -pin u_alu|result_i I1[18]
load net u_alu|sum_opt[19] -attr @rip sum[19] -attr @name sum_opt[19] -pin u_alu|g_add_opt.u_add sum[19] -pin u_alu|result_i I0[19] -pin u_alu|result_i I1[19]
load net u_alu|sum_opt[1] -attr @rip sum[1] -attr @name sum_opt[1] -pin u_alu|g_add_opt.u_add sum[1] -pin u_alu|result_i I0[1] -pin u_alu|result_i I1[1]
load net u_alu|sum_opt[20] -attr @rip sum[20] -attr @name sum_opt[20] -pin u_alu|g_add_opt.u_add sum[20] -pin u_alu|result_i I0[20] -pin u_alu|result_i I1[20]
load net u_alu|sum_opt[21] -attr @rip sum[21] -attr @name sum_opt[21] -pin u_alu|g_add_opt.u_add sum[21] -pin u_alu|result_i I0[21] -pin u_alu|result_i I1[21]
load net u_alu|sum_opt[22] -attr @rip sum[22] -attr @name sum_opt[22] -pin u_alu|g_add_opt.u_add sum[22] -pin u_alu|result_i I0[22] -pin u_alu|result_i I1[22]
load net u_alu|sum_opt[23] -attr @rip sum[23] -attr @name sum_opt[23] -pin u_alu|g_add_opt.u_add sum[23] -pin u_alu|result_i I0[23] -pin u_alu|result_i I1[23]
load net u_alu|sum_opt[24] -attr @rip sum[24] -attr @name sum_opt[24] -pin u_alu|g_add_opt.u_add sum[24] -pin u_alu|result_i I0[24] -pin u_alu|result_i I1[24]
load net u_alu|sum_opt[25] -attr @rip sum[25] -attr @name sum_opt[25] -pin u_alu|g_add_opt.u_add sum[25] -pin u_alu|result_i I0[25] -pin u_alu|result_i I1[25]
load net u_alu|sum_opt[26] -attr @rip sum[26] -attr @name sum_opt[26] -pin u_alu|g_add_opt.u_add sum[26] -pin u_alu|result_i I0[26] -pin u_alu|result_i I1[26]
load net u_alu|sum_opt[27] -attr @rip sum[27] -attr @name sum_opt[27] -pin u_alu|g_add_opt.u_add sum[27] -pin u_alu|result_i I0[27] -pin u_alu|result_i I1[27]
load net u_alu|sum_opt[28] -attr @rip sum[28] -attr @name sum_opt[28] -pin u_alu|g_add_opt.u_add sum[28] -pin u_alu|result_i I0[28] -pin u_alu|result_i I1[28]
load net u_alu|sum_opt[29] -attr @rip sum[29] -attr @name sum_opt[29] -pin u_alu|g_add_opt.u_add sum[29] -pin u_alu|result_i I0[29] -pin u_alu|result_i I1[29]
load net u_alu|sum_opt[2] -attr @rip sum[2] -attr @name sum_opt[2] -pin u_alu|g_add_opt.u_add sum[2] -pin u_alu|result_i I0[2] -pin u_alu|result_i I1[2]
load net u_alu|sum_opt[30] -attr @rip sum[30] -attr @name sum_opt[30] -pin u_alu|g_add_opt.u_add sum[30] -pin u_alu|result_i I0[30] -pin u_alu|result_i I1[30]
load net u_alu|sum_opt[31] -attr @rip sum[31] -attr @name sum_opt[31] -pin u_alu|g_add_opt.u_add sum[31] -pin u_alu|result_i I0[31] -pin u_alu|result_i I1[31]
load net u_alu|sum_opt[3] -attr @rip sum[3] -attr @name sum_opt[3] -pin u_alu|g_add_opt.u_add sum[3] -pin u_alu|result_i I0[3] -pin u_alu|result_i I1[3]
load net u_alu|sum_opt[4] -attr @rip sum[4] -attr @name sum_opt[4] -pin u_alu|g_add_opt.u_add sum[4] -pin u_alu|result_i I0[4] -pin u_alu|result_i I1[4]
load net u_alu|sum_opt[5] -attr @rip sum[5] -attr @name sum_opt[5] -pin u_alu|g_add_opt.u_add sum[5] -pin u_alu|result_i I0[5] -pin u_alu|result_i I1[5]
load net u_alu|sum_opt[6] -attr @rip sum[6] -attr @name sum_opt[6] -pin u_alu|g_add_opt.u_add sum[6] -pin u_alu|result_i I0[6] -pin u_alu|result_i I1[6]
load net u_alu|sum_opt[7] -attr @rip sum[7] -attr @name sum_opt[7] -pin u_alu|g_add_opt.u_add sum[7] -pin u_alu|result_i I0[7] -pin u_alu|result_i I1[7]
load net u_alu|sum_opt[8] -attr @rip sum[8] -attr @name sum_opt[8] -pin u_alu|g_add_opt.u_add sum[8] -pin u_alu|result_i I0[8] -pin u_alu|result_i I1[8]
load net u_alu|sum_opt[9] -attr @rip sum[9] -attr @name sum_opt[9] -pin u_alu|g_add_opt.u_add sum[9] -pin u_alu|result_i I0[9] -pin u_alu|result_i I1[9]
load net u_alu|zero -attr @name zero -hierPin u_alu zero -pin u_alu|zero_i O
netloc u_alu|zero 1 4 1 NJ 158
load netBundle @u_alu|alu_ctrl 4 u_alu|alu_ctrl[3] u_alu|alu_ctrl[2] u_alu|alu_ctrl[1] u_alu|alu_ctrl[0] -autobundled
netbloc @u_alu|alu_ctrl 1 0 3 190 258 NJ 258 N
load netBundle @u_alu|op_a 32 u_alu|op_a[31] u_alu|op_a[30] u_alu|op_a[29] u_alu|op_a[28] u_alu|op_a[27] u_alu|op_a[26] u_alu|op_a[25] u_alu|op_a[24] u_alu|op_a[23] u_alu|op_a[22] u_alu|op_a[21] u_alu|op_a[20] u_alu|op_a[19] u_alu|op_a[18] u_alu|op_a[17] u_alu|op_a[16] u_alu|op_a[15] u_alu|op_a[14] u_alu|op_a[13] u_alu|op_a[12] u_alu|op_a[11] u_alu|op_a[10] u_alu|op_a[9] u_alu|op_a[8] u_alu|op_a[7] u_alu|op_a[6] u_alu|op_a[5] u_alu|op_a[4] u_alu|op_a[3] u_alu|op_a[2] u_alu|op_a[1] u_alu|op_a[0] -autobundled
netbloc @u_alu|op_a 1 0 2 NJ 428 460
load netBundle @u_alu|op_b 32 u_alu|op_b[31] u_alu|op_b[30] u_alu|op_b[29] u_alu|op_b[28] u_alu|op_b[27] u_alu|op_b[26] u_alu|op_b[25] u_alu|op_b[24] u_alu|op_b[23] u_alu|op_b[22] u_alu|op_b[21] u_alu|op_b[20] u_alu|op_b[19] u_alu|op_b[18] u_alu|op_b[17] u_alu|op_b[16] u_alu|op_b[15] u_alu|op_b[14] u_alu|op_b[13] u_alu|op_b[12] u_alu|op_b[11] u_alu|op_b[10] u_alu|op_b[9] u_alu|op_b[8] u_alu|op_b[7] u_alu|op_b[6] u_alu|op_b[5] u_alu|op_b[4] u_alu|op_b[3] u_alu|op_b[2] u_alu|op_b[1] u_alu|op_b[0] -autobundled
netbloc @u_alu|op_b 1 0 2 NJ 448 440
load netBundle @u_alu|sum_opt 32 u_alu|sum_opt[31] u_alu|sum_opt[30] u_alu|sum_opt[29] u_alu|sum_opt[28] u_alu|sum_opt[27] u_alu|sum_opt[26] u_alu|sum_opt[25] u_alu|sum_opt[24] u_alu|sum_opt[23] u_alu|sum_opt[22] u_alu|sum_opt[21] u_alu|sum_opt[20] u_alu|sum_opt[19] u_alu|sum_opt[18] u_alu|sum_opt[17] u_alu|sum_opt[16] u_alu|sum_opt[15] u_alu|sum_opt[14] u_alu|sum_opt[13] u_alu|sum_opt[12] u_alu|sum_opt[11] u_alu|sum_opt[10] u_alu|sum_opt[9] u_alu|sum_opt[8] u_alu|sum_opt[7] u_alu|sum_opt[6] u_alu|sum_opt[5] u_alu|sum_opt[4] u_alu|sum_opt[3] u_alu|sum_opt[2] u_alu|sum_opt[1] u_alu|sum_opt[0] -autobundled
netbloc @u_alu|sum_opt 1 2 1 730 88n
load netBundle @u_alu|mul_opt 32 u_alu|mul_opt[31] u_alu|mul_opt[30] u_alu|mul_opt[29] u_alu|mul_opt[28] u_alu|mul_opt[27] u_alu|mul_opt[26] u_alu|mul_opt[25] u_alu|mul_opt[24] u_alu|mul_opt[23] u_alu|mul_opt[22] u_alu|mul_opt[21] u_alu|mul_opt[20] u_alu|mul_opt[19] u_alu|mul_opt[18] u_alu|mul_opt[17] u_alu|mul_opt[16] u_alu|mul_opt[15] u_alu|mul_opt[14] u_alu|mul_opt[13] u_alu|mul_opt[12] u_alu|mul_opt[11] u_alu|mul_opt[10] u_alu|mul_opt[9] u_alu|mul_opt[8] u_alu|mul_opt[7] u_alu|mul_opt[6] u_alu|mul_opt[5] u_alu|mul_opt[4] u_alu|mul_opt[3] u_alu|mul_opt[2] u_alu|mul_opt[1] u_alu|mul_opt[0] -autobundled
netbloc @u_alu|mul_opt 1 2 1 770 188n
load netBundle @u_alu|result0_i_n_ 32 u_alu|result0_i_n_0 u_alu|result0_i_n_1 u_alu|result0_i_n_2 u_alu|result0_i_n_3 u_alu|result0_i_n_4 u_alu|result0_i_n_5 u_alu|result0_i_n_6 u_alu|result0_i_n_7 u_alu|result0_i_n_8 u_alu|result0_i_n_9 u_alu|result0_i_n_10 u_alu|result0_i_n_11 u_alu|result0_i_n_12 u_alu|result0_i_n_13 u_alu|result0_i_n_14 u_alu|result0_i_n_15 u_alu|result0_i_n_16 u_alu|result0_i_n_17 u_alu|result0_i_n_18 u_alu|result0_i_n_19 u_alu|result0_i_n_20 u_alu|result0_i_n_21 u_alu|result0_i_n_22 u_alu|result0_i_n_23 u_alu|result0_i_n_24 u_alu|result0_i_n_25 u_alu|result0_i_n_26 u_alu|result0_i_n_27 u_alu|result0_i_n_28 u_alu|result0_i_n_29 u_alu|result0_i_n_30 u_alu|result0_i_n_31 -autobundled
netbloc @u_alu|result0_i_n_ 1 2 1 790 68n
load netBundle @u_alu|result0_i__0_n_ 32 u_alu|result0_i__0_n_0 u_alu|result0_i__0_n_1 u_alu|result0_i__0_n_2 u_alu|result0_i__0_n_3 u_alu|result0_i__0_n_4 u_alu|result0_i__0_n_5 u_alu|result0_i__0_n_6 u_alu|result0_i__0_n_7 u_alu|result0_i__0_n_8 u_alu|result0_i__0_n_9 u_alu|result0_i__0_n_10 u_alu|result0_i__0_n_11 u_alu|result0_i__0_n_12 u_alu|result0_i__0_n_13 u_alu|result0_i__0_n_14 u_alu|result0_i__0_n_15 u_alu|result0_i__0_n_16 u_alu|result0_i__0_n_17 u_alu|result0_i__0_n_18 u_alu|result0_i__0_n_19 u_alu|result0_i__0_n_20 u_alu|result0_i__0_n_21 u_alu|result0_i__0_n_22 u_alu|result0_i__0_n_23 u_alu|result0_i__0_n_24 u_alu|result0_i__0_n_25 u_alu|result0_i__0_n_26 u_alu|result0_i__0_n_27 u_alu|result0_i__0_n_28 u_alu|result0_i__0_n_29 u_alu|result0_i__0_n_30 u_alu|result0_i__0_n_31 -autobundled
netbloc @u_alu|result0_i__0_n_ 1 2 1 710 138n
load netBundle @u_alu|result0 32 u_alu|result0[31] u_alu|result0[30] u_alu|result0[29] u_alu|result0[28] u_alu|result0[27] u_alu|result0[26] u_alu|result0[25] u_alu|result0[24] u_alu|result0[23] u_alu|result0[22] u_alu|result0[21] u_alu|result0[20] u_alu|result0[19] u_alu|result0[18] u_alu|result0[17] u_alu|result0[16] u_alu|result0[15] u_alu|result0[14] u_alu|result0[13] u_alu|result0[12] u_alu|result0[11] u_alu|result0[10] u_alu|result0[9] u_alu|result0[8] u_alu|result0[7] u_alu|result0[6] u_alu|result0[5] u_alu|result0[4] u_alu|result0[3] u_alu|result0[2] u_alu|result0[1] u_alu|result0[0] -autobundled
netbloc @u_alu|result0 1 2 1 750 168n
load netBundle @u_alu|result 32 u_alu|result[31] u_alu|result[30] u_alu|result[29] u_alu|result[28] u_alu|result[27] u_alu|result[26] u_alu|result[25] u_alu|result[24] u_alu|result[23] u_alu|result[22] u_alu|result[21] u_alu|result[20] u_alu|result[19] u_alu|result[18] u_alu|result[17] u_alu|result[16] u_alu|result[15] u_alu|result[14] u_alu|result[13] u_alu|result[12] u_alu|result[11] u_alu|result[10] u_alu|result[9] u_alu|result[8] u_alu|result[7] u_alu|result[6] u_alu|result[5] u_alu|result[4] u_alu|result[3] u_alu|result[2] u_alu|result[1] u_alu|result[0] -autobundled
netbloc @u_alu|result 1 3 2 1050 108 NJ
load netBundle @alu_ctrl 4 alu_ctrl[3] alu_ctrl[2] alu_ctrl[1] alu_ctrl[0] -autobundled
netbloc @alu_ctrl 1 0 1 60J 50n
load netBundle @op_a 32 op_a[31] op_a[30] op_a[29] op_a[28] op_a[27] op_a[26] op_a[25] op_a[24] op_a[23] op_a[22] op_a[21] op_a[20] op_a[19] op_a[18] op_a[17] op_a[16] op_a[15] op_a[14] op_a[13] op_a[12] op_a[11] op_a[10] op_a[9] op_a[8] op_a[7] op_a[6] op_a[5] op_a[4] op_a[3] op_a[2] op_a[1] op_a[0] -autobundled
netbloc @op_a 1 0 1 40J 80n
load netBundle @op_b 32 op_b[31] op_b[30] op_b[29] op_b[28] op_b[27] op_b[26] op_b[25] op_b[24] op_b[23] op_b[22] op_b[21] op_b[20] op_b[19] op_b[18] op_b[17] op_b[16] op_b[15] op_b[14] op_b[13] op_b[12] op_b[11] op_b[10] op_b[9] op_b[8] op_b[7] op_b[6] op_b[5] op_b[4] op_b[3] op_b[2] op_b[1] op_b[0] -autobundled
netbloc @op_b 1 0 1 20J 110n
load netBundle @result 32 result[31] result[30] result[29] result[28] result[27] result[26] result[25] result[24] result[23] result[22] result[21] result[20] result[19] result[18] result[17] result[16] result[15] result[14] result[13] result[12] result[11] result[10] result[9] result[8] result[7] result[6] result[5] result[4] result[3] result[2] result[1] result[0] -autobundled
netbloc @result 1 1 1 1340 80n
levelinfo -pg 1 0 160 1360
levelinfo -hier u_alu * 340 540 930 1130 *
pagesize -pg 1 -db -bbox -sgen -130 -10 1480 540
pagesize -hier u_alu -db -bbox -sgen 160 28 1240 508
show
zoom 1.00236
scrollpos -247 -275
#
# initialize ictrl to current module top_alu_opt work:top_alu_opt:NOFILE
ictrl init topinfo |
