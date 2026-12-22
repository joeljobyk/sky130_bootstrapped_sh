v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -350 -370 -350 -270 {lab=#net1}
N -170 -370 -170 -270 {lab=#net2}
N -350 -530 -350 -470 {lab=ntail}
N -350 -530 -170 -530 {lab=ntail}
N -170 -530 -170 -470 {lab=ntail}
N -350 -210 -350 -120 {lab=GND}
N -350 -120 -170 -120 {lab=GND}
N -170 -210 -170 -120 {lab=GND}
N -690 -720 -690 -630 {lab=VDD}
N -690 -720 310 -720 {lab=VDD}
N 310 -720 310 -640 {lab=VDD}
N -260 -720 -260 -640 {lab=VDD}
N -690 -120 -350 -120 {lab=GND}
N 310 -580 310 -360 {lab=VOUT}
N 310 -360 310 -320 {lab=VOUT}
N 310 -320 310 -270 {lab=VOUT}
N -170 -120 310 -120 {lab=GND}
N 310 -210 310 -120 {lab=GND}
N 110 -240 270 -240 {lab=#net2}
N -310 -240 -210 -240 {lab=#net1}
N -350 -310 -270 -310 {lab=#net1}
N -270 -310 -270 -240 {lab=#net1}
N -170 -300 60 -300 {lab=#net2}
N 60 -300 60 -240 {lab=#net2}
N 60 -240 110 -240 {lab=#net2}
N -30 -400 60 -400 {lab=#net3}
N -350 -410 -350 -370 {lab=#net1}
N -170 -410 -170 -370 {lab=#net2}
N 120 -400 310 -400 {lab=VOUT}
N -350 -430 -350 -410 {lab=#net1}
N -170 -430 -170 -410 {lab=#net2}
N -650 -600 -600 -600 {lab=Vbias}
N -600 -600 -600 -530 {lab=Vbias}
N -690 -530 -600 -530 {lab=Vbias}
N -360 -610 -300 -610 {lab=Vbias}
N 210 -610 270 -610 {lab=Vbias}
N -440 -460 -390 -460 {lab=VOUT}
N -40 -460 10 -460 {lab=Vsample}
N -410 -240 -350 -240 {lab=GND}
N -410 -240 -410 -120 {lab=GND}
N -170 -240 -130 -240 {lab=GND}
N -130 -240 -130 -120 {lab=GND}
N -260 -580 -260 -530 {lab=ntail}
N 310 -400 650 -400 {lab=VOUT}
N 310 -240 360 -240 {lab=GND}
N 360 -240 360 -120 {lab=GND}
N -690 -570 -690 -400 {lab=Vbias}
N -690 -340 -690 -120 {lab=GND}
N -130 -460 -40 -460 {lab=Vsample}
N -170 -400 -90 -400 {lab=#net2}
N 310 -120 360 -120 {lab=GND}
N -60 -380 -60 -360 {lab=GND}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} -370 -460 0 0 {name=M1
W=32
L=0.5
body=ntail
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} -150 -460 0 1 {name=M2
W=32
L=0.5
body=ntail
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -330 -240 0 1 {name=M3
W=10
L=1
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -190 -240 0 0 {name=M4
W=10
L=1
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} -280 -610 0 0 {name=M5
W=12
L=1.0
body=VDD
nf=1
mult=5
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} -670 -600 0 1 {name=M6
W=12
L=1.0
body=VDD
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 290 -610 0 0 {name=M7
W=12
L=1
body=VDD
nf=1
mult=22
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 290 -240 0 0 {name=M8
W=80
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {lab_pin.sym} -130 -720 1 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -600 -530 0 1 {name=p2 sig_type=std_logic lab=Vbias}
C {lab_pin.sym} -360 -610 0 0 {name=p3 sig_type=std_logic lab=Vbias}
C {lab_pin.sym} 210 -610 0 0 {name=p4 sig_type=std_logic lab=Vbias}
C {opin.sym} 650 -400 0 0 {name=p5 lab=VOUT}
C {lab_pin.sym} -440 -460 0 0 {name=p6 sig_type=std_logic lab=VOUT
}
C {lab_pin.sym} 10 -460 0 1 {name=p8 sig_type=std_logic lab=Vsample}
C {isource.sym} -690 -370 0 0 {name=Iref value=20u}
C {sky130_fd_pr/res_high_po_0p69.sym} -60 -400 1 1 {name=R3
L=1.24
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {sky130_fd_pr/cap_mim_m3_1.sym} 90 -400 3 1 {name=C3 model=cap_mim_m3_1 W=20.7 L=20.7 MF=4 spiceprefix=X
}
C {lab_pin.sym} -210 -530 0 0 {name=p7 sig_type=std_logic lab=ntail}
C {ipin.sym} -910 -650 0 0 {name=p9 lab=VDD}
C {ipin.sym} -910 -600 0 0 {name=p10 lab=Vsample}
C {ipin.sym} -910 -550 0 0 {name=p11 lab=GND}
C {lab_pin.sym} 20 -120 1 1 {name=p12 sig_type=std_logic lab=GND}
C {lab_pin.sym} -60 -360 2 1 {name=p13 sig_type=std_logic lab=GND}
