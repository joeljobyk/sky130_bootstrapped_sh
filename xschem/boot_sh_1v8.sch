v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -440 -120 -390 -120 {lab=VIN}
N -390 -120 -390 -110 {lab=VIN}
N -390 -110 -390 30 {lab=VIN}
N -450 30 -390 30 {lab=VIN}
N -510 -120 -500 -120 {lab=#net1}
N -530 -120 -510 -120 {lab=#net1}
N -540 -120 -530 -120 {lab=#net1}
N -550 -120 -540 -120 {lab=#net1}
N -550 -120 -550 30 {lab=#net1}
N -550 30 -510 30 {lab=#net1}
N -940 -150 -940 -120 {lab=#net1}
N -940 -120 -720 -120 {lab=#net1}
N -720 -150 -720 -120 {lab=#net1}
N -940 -250 -940 -210 {lab=vir}
N -940 -250 -720 -250 {lab=vir}
N -720 -250 -720 -210 {lab=vir}
N -830 -120 -830 -50 {lab=#net1}
N -830 -50 -550 -50 {lab=#net1}
N -830 -350 -830 -250 {lab=vir}
N -800 -390 -700 -390 {lab=#net2}
N -1190 -640 -1190 -590 {lab=VDD1}
N -1190 -640 -700 -640 {lab=VDD1}
N -700 -640 -700 -590 {lab=VDD1}
N -1190 -390 -860 -390 {lab=#net3}
N -1190 -530 -1190 -390 {lab=#net3}
N -1150 -560 -780 -560 {lab=#net2}
N -780 -560 -780 -390 {lab=#net2}
N -1290 -560 -1190 -560 {lab=#net3}
N -1290 -560 -1290 -390 {lab=#net3}
N -1290 -390 -1190 -390 {lab=#net3}
N -830 -470 -830 -390 {lab=#net3}
N -930 -470 -830 -470 {lab=#net3}
N -930 -470 -930 -390 {lab=#net3}
N -750 -560 -700 -560 {lab=VDD1}
N -750 -640 -750 -560 {lab=VDD1}
N -390 -50 -220 -50 {lab=VIN}
N -700 -390 -190 -390 {lab=#net2}
N -190 -390 -190 -90 {lab=#net2}
N -190 -390 -20 -390 {lab=#net2}
N 40 -390 210 -390 {lab=#net4}
N -1290 -50 -830 -50 {lab=#net1}
N -1290 -50 -1290 -20 {lab=#net1}
N -1290 -20 -1290 80 {lab=#net1}
N -1290 140 -1290 230 {lab=#net5}
N -1290 230 420 230 {lab=#net5}
N 420 -390 420 230 {lab=#net5}
N 270 -390 420 -390 {lab=#net5}
N -700 -640 10 -640 {lab=VDD1}
N 10 -640 10 -430 {lab=VDD1}
N -1490 -390 -1490 -130 {lab=CLK_bar}
N -1490 -70 -1490 220 {lab=#net5}
N -1490 220 -1490 230 {lab=#net5}
N -1490 230 -1290 230 {lab=#net5}
N -1490 -640 -1490 -450 {lab=VDD1}
N -1490 -640 -1190 -640 {lab=VDD1}
N -160 -50 650 -50 {lab=Vsample}
N 40 -50 40 20 {lab=Vsample}
N 40 80 40 140 {lab=Vsample}
N 40 140 210 140 {lab=Vsample}
N 210 -50 210 140 {lab=Vsample}
N -1620 -420 -1530 -420 {lab=CLK}
N -1620 -420 -1620 -100 {lab=CLK}
N -1620 -100 -1530 -100 {lab=CLK}
N -1700 -260 -1620 -260 {lab=CLK}
N -1490 -260 -1410 -260 {lab=CLK_bar}
N -1490 -420 -1450 -420 {lab=VDD1}
N -1450 -480 -1450 -420 {lab=VDD1}
N -940 -180 -880 -180 {lab=VDD1}
N -1040 -180 -980 -180 {lab=CLK_bar}
N -1350 110 -1330 110 {lab=CLK_bar}
N -680 -180 -650 -180 {lab=CLK}
N -660 -560 -630 -560 {lab=CLK}
N -470 -200 -470 -160 {lab=CLK_bar}
N -480 70 -480 120 {lab=CLK}
N -190 -50 -190 230 {lab=#net5}
N 10 -390 10 -130 {lab=#net5}
N 10 -130 420 -130 {lab=#net5}
N 240 -350 240 -310 {lab=CLK_bar}
N -40 50 -0 50 {lab=CLK_bar}
N -310 -50 -310 -10 {lab=VIN}
N -1490 -480 -1450 -480 {lab=VDD1}
N -1290 -390 -1290 -210 {lab=#net3}
N -1290 -150 -1290 -50 {lab=#net1}
N 310 -50 310 50 {lab=Vsample}
N 310 110 310 230 {lab=#net5}
N -470 -120 -470 -70 {lab=VDD1}
N -470 -70 -470 -50 {lab=VDD1}
N 40 50 90 50 {lab=#net5}
N 90 50 90 230 {lab=#net5}
N -830 -300 -790 -300 {lab=vir}
N -700 -530 -700 -490 {lab=vir}
C {sky130_fd_pr/nfet3_01v8.sym} -480 50 1 1 {name=NM18
W=6
L=0.15
body=GND
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} -470 -140 1 0 {name=PM5
W=12
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet3_01v8.sym} -700 -180 0 1 {name=NM15
W=2
L=0.15
body=GND
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} -960 -180 0 0 {name=PM3
W=3
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5_nf.sym} -830 -370 3 0 {name=PM2
W=8
L=0.5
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
C {sky130_fd_pr/pfet_g5v0d10v5_nf.sym} -680 -560 0 1 {name=PM1
W=3
L=0.5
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
C {sky130_fd_pr/pfet_g5v0d10v5_nf.sym} -1170 -560 0 1 {name=PM0
W=12
L=0.5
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -190 -70 1 0 {name=NM16
W=10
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 10 -410 3 1 {name=NM17
W=6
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
C {sky130_fd_pr/nfet3_01v8.sym} 240 -370 3 0 {name=NM19
W=4
L=0.15
body=GND
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet3_01v8.sym} -1310 110 0 0 {name=NM14
W=6
L=0.15
body=GND
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} -1510 -420 0 0 {name=XMP
W=2
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet3_01v8.sym} -1510 -100 0 0 {name=XMN
W=1
L=0.15
body=GND
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 20 50 0 0 {name=NM_dum
W=5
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
C {lab_pin.sym} -1700 -260 0 0 {name=p4 sig_type=std_logic lab=CLK}
C {lab_pin.sym} -1410 -260 0 1 {name=p5 sig_type=std_logic lab=CLK_bar}
C {lab_pin.sym} -1040 -180 0 0 {name=p6 sig_type=std_logic lab=CLK_bar}
C {lab_pin.sym} -880 -180 0 1 {name=p7 sig_type=std_logic lab=VDD1
}
C {lab_pin.sym} -1350 110 0 0 {name=p8 sig_type=std_logic lab=CLK_bar}
C {lab_pin.sym} -650 -180 0 1 {name=p9 sig_type=std_logic lab=CLK}
C {lab_pin.sym} -630 -560 0 1 {name=p10 sig_type=std_logic lab=CLK}
C {lab_pin.sym} -470 -200 1 0 {name=p11 sig_type=std_logic lab=CLK_bar}
C {lab_pin.sym} -480 120 1 1 {name=p12 sig_type=std_logic lab=CLK}
C {lab_pin.sym} 240 -310 1 1 {name=p13 sig_type=std_logic lab=CLK_bar}
C {lab_pin.sym} -40 50 2 1 {name=p14 sig_type=std_logic lab=CLK_bar}
C {lab_pin.sym} -990 -640 1 0 {name=p15 sig_type=std_logic lab=VDD1}
C {opin.sym} 650 -50 0 0 {name=p16 lab=Vsample}
C {lab_pin.sym} -310 -10 1 1 {name=p17 sig_type=std_logic lab=VIN}
C {capa.sym} -1290 -180 0 0 {name=C1
m=1
value=1.0p
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 310 80 0 0 {name=C2
m=1
value=1.0p
footprint=1206
device="ceramic capacitor"}
C {lab_pin.sym} -470 -50 0 1 {name=p18 sig_type=std_logic lab=VDD1}
C {lab_pin.sym} -700 -490 0 1 {name=p19 sig_type=std_logic lab=vir}
C {lab_pin.sym} -790 -300 0 1 {name=p20 sig_type=std_logic lab=vir}
C {ipin.sym} -2020 -660 0 0 {name=p1 lab=VDD1}
C {ipin.sym} -2020 -610 0 0 {name=p2 lab=CLK}
C {ipin.sym} -2020 -560 0 0 {name=p3 lab=VIN}
C {ipin.sym} -2020 -510 0 0 {name=p21 lab=GND}
C {lab_pin.sym} -750 230 1 1 {name=p23 sig_type=std_logic lab=GND}
