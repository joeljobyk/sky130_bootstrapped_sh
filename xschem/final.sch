v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 60 -30 120 -30 {lab=#net1}
N 120 -30 120 -10 {lab=#net1}
N 120 -10 120 0 {lab=#net1}
N 120 0 210 -0 {lab=#net1}
N -270 30 -240 30 {lab=0}
N -270 90 180 90 {lab=0}
N 180 20 180 70 {lab=0}
N 180 20 210 20 {lab=0}
N -210 310 -210 320 {lab=0}
N -210 320 -210 360 {lab=0}
N -210 210 -210 250 {lab=VDD1}
N -100 310 -100 320 {lab=0}
N -100 320 -100 360 {lab=0}
N -100 210 -100 250 {lab=CLK}
N 120 310 120 320 {lab=0}
N 120 320 120 360 {lab=0}
N 120 210 120 250 {lab=VIN}
N -300 210 -300 270 {lab=VDD}
N -300 330 -300 360 {lab=0}
N -270 30 -270 70 {lab=0}
N 510 -20 550 -20 {lab=VOUT}
N 190 -20 210 -20 {lab=VDD}
N -270 -30 -240 -30 {lab=VDD1}
N -320 -10 -240 -10 {lab=CLK}
N -350 -10 -320 -10 {lab=CLK}
N -290 10 -240 10 {lab=VIN}
N 550 -20 720 -20 {lab=VOUT}
N -270 70 -270 90 {lab=0}
N 180 70 180 90 {lab=0}
N 180 90 660 90 {lab=0}
N 660 60 660 90 {lab=0}
N 580 60 580 90 {lab=0}
N 580 -20 580 -0 {lab=VOUT}
N 660 -20 660 -0 {lab=VOUT}
C {boot_sh_1v8.sym} -90 0 0 0 {name=}
C {buff_block.sym} 360 0 0 0 {name=x2}
C {vsource.sym} -210 280 0 0 {name=VDD1 value=1.8 savecurrent=false}
C {lab_pin.sym} -210 210 0 0 {name=p1 sig_type=std_logic lab=VDD1}
C {gnd.sym} -210 360 0 0 {name=l1 lab=0}
C {vsource.sym} -100 280 0 0 {name=VCLK value="PULSE(0 1.8 0 1n 1n 500n 1u)" savecurrent=false}
C {gnd.sym} -100 360 0 0 {name=l2 lab=0}
C {lab_pin.sym} -100 210 0 0 {name=p2 sig_type=std_logic lab=CLK}
C {vsource.sym} 120 280 0 0 {name=VVIN1 value="SIN(0.8 0.6 100k)" savecurrent=false}
C {lab_pin.sym} 120 210 0 0 {name=p3 sig_type=std_logic lab=VIN}
C {gnd.sym} 120 360 0 0 {name=l3 lab=0}
C {vsource.sym} -300 300 0 0 {name=V1 value=3.3 savecurrent=false}
C {lab_pin.sym} -300 210 0 0 {name=p28 sig_type=std_logic lab=VDD}
C {gnd.sym} -300 360 0 0 {name=l7 lab=0}
C {gnd.sym} -30 90 0 0 {name=l4 lab=0}
C {lab_pin.sym} 190 -20 0 0 {name=p4 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -270 -30 0 0 {name=p5 sig_type=std_logic lab=VDD1}
C {lab_pin.sym} -350 -10 0 0 {name=p6 sig_type=std_logic lab=CLK}
C {lab_pin.sym} -290 10 0 0 {name=p7 sig_type=std_logic lab=VIN}
C {opin.sym} 720 -20 0 0 {name=p8 lab=VOUT}
C {capa.sym} 580 30 0 0 {name=C1
m=1
value=10p
footprint=1206
device="ceramic capacitor"}
C {res.sym} 660 30 0 0 {name=R1
value=100k
footprint=1206
device=resistor
m=1}
