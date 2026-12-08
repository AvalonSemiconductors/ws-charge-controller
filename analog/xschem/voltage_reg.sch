v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -110 -110 -110 -0 {lab=OPPLUS}
N -110 -0 -60 -0 {lab=OPPLUS}
N -110 0 -110 140 {lab=OPPLUS}
N -130 200 -110 200 {lab=VSS}
N -130 170 -130 200 {lab=VSS}
N 220 40 220 70 {lab=OUT}
N 160 -170 160 50 {lab=OUT}
N 160 50 160 140 {lab=OUT}
N -40 -320 -10 -320 {lab=VDD}
N -40 -290 -10 -290 {lab=VSS}
N -120 20 -120 30 {lab=OPMINUS}
N 80 10 180 10 {lab=OPOUT}
N 160 70 220 70 {lab=OUT}
N 80 10 80 20 {lab=OPOUT}
N -110 -230 160 -230 {lab=OUT}
N 160 -230 160 -170 {lab=OUT}
N -280 -170 -280 -110 {lab=OPPLUS}
N -280 -110 -110 -110 {lab=OPPLUS}
N -280 -250 -280 -230 {lab=VDD}
N -280 -200 -270 -200 {lab=VDD}
N -270 -230 -270 -200 {lab=VDD}
N -280 -230 -270 -230 {lab=VDD}
N -660 -10 -660 0 {lab=#net1}
N -660 30 -650 30 {lab=VSS}
N -650 30 -650 60 {lab=VSS}
N -660 60 -650 60 {lab=VSS}
N -490 -10 -490 0 {lab=#net2}
N -490 30 -480 30 {lab=VSS}
N -480 30 -480 60 {lab=VSS}
N -490 60 -480 60 {lab=VSS}
N -660 -0 -530 -0 {lab=#net1}
N -530 -40 -530 -0 {lab=#net1}
N -530 0 -530 30 {lab=#net1}
N -660 -40 -650 -40 {lab=VDD}
N -650 -70 -650 -40 {lab=VDD}
N -660 -70 -650 -70 {lab=VDD}
N -490 -40 -480 -40 {lab=VDD}
N -480 -70 -480 -40 {lab=VDD}
N -490 -70 -480 -70 {lab=VDD}
N -700 -40 -700 30 {lab=ENABLE}
N -490 -10 -320 -10 {lab=#net2}
N -320 -200 -320 -10 {lab=#net2}
N -530 -300 -530 -40 {lab=#net1}
N -530 -300 -150 -300 {lab=#net1}
N -150 -300 -150 -200 {lab=#net1}
N -120 20 -60 20 {lab=OPMINUS}
N -220 20 -120 20 {lab=OPMINUS}
C {lab_pin.sym} -20 -60 1 0 {name=p23 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -20 80 3 0 {name=p44 sig_type=std_logic lab=VSS}
C {voltage_ref.sym} -160 20 0 0 {name=x2}
C {lab_pin.sym} -270 -50 1 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -270 90 3 0 {name=p2 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k_6p0.sym} -110 -140 0 0 {name=R2
W=1e-6
L=7.88e-5
model=ppolyf_u_1k_6p0
spiceprefix=X
m=1}
C {lab_pin.sym} -130 -140 0 0 {name=p3 sig_type=std_logic lab=VSS}
C {symbols/ppolyf_u_1k_6p0.sym} -110 170 0 0 {name=R1
W=1e-6
L=2.33e-5
model=ppolyf_u_1k_6p0
spiceprefix=X
m=1}
C {lab_pin.sym} -130 170 0 0 {name=p4 sig_type=std_logic lab=VSS}
C {ipin.sym} 220 70 2 0 {name=p16 lab=OUT}
C {symbols/pfet_06v0.sym} 200 10 0 0 {name=M1
L=0.55u
W=75u
nf=1
m=50
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_06v0
spiceprefix=X
}
C {lab_pin.sym} 220 10 2 0 {name=p5 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 220 -20 1 0 {name=p6 sig_type=std_logic lab=VDD}
C {symbols/cap_mim_2f0fF.sym} 160 170 0 0 {name=C1
W=1e-5
L=1e-65
model=cap_mim_2f0fF
spiceprefix=X
m=1}
C {lab_pin.sym} 160 200 3 0 {name=p7 sig_type=std_logic lab=VSS}
C {iopin.sym} -40 -320 2 0 {name=p8 lab=VDD}
C {lab_pin.sym} -10 -320 2 0 {name=p9 sig_type=std_logic lab=VDD}
C {iopin.sym} -40 -290 2 0 {name=p10 lab=VSS}
C {lab_pin.sym} -10 -290 2 0 {name=p11 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 80 20 2 0 {name=p12 sig_type=std_logic lab=OPOUT}
C {lab_pin.sym} -110 -100 0 0 {name=p13 sig_type=std_logic lab=OPPLUS}
C {lab_pin.sym} -120 30 0 0 {name=p14 sig_type=std_logic lab=OPMINUS}
C {symbols/pfet_06v0.sym} -130 -200 0 0 {name=M2
L=0.55u
W=16u
nf=4
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_06v0
spiceprefix=X
}
C {lab_pin.sym} -110 -200 2 0 {name=p15 sig_type=std_logic lab=VDD}
C {symbols/pfet_06v0.sym} -300 -200 0 0 {name=M3
L=0.55u
W=16u
nf=4
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_06v0
spiceprefix=X
}
C {lab_pin.sym} -280 -250 1 0 {name=p17 sig_type=std_logic lab=VDD}
C {symbols/pfet_06v0.sym} -680 -40 0 0 {name=M4
L=0.55u
W=1u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_06v0
spiceprefix=X
}
C {symbols/nfet_06v0.sym} -680 30 0 0 {name=M5
L=0.70u
W=1u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_06v0
spiceprefix=X
}
C {lab_pin.sym} -660 60 3 0 {name=p18 sig_type=std_logic lab=VSS}
C {symbols/pfet_06v0.sym} -510 -40 0 0 {name=M6
L=0.55u
W=1u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_06v0
spiceprefix=X
}
C {symbols/nfet_06v0.sym} -510 30 0 0 {name=M7
L=0.70u
W=1u
nf=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_06v0
spiceprefix=X
}
C {lab_pin.sym} -490 60 3 0 {name=p19 sig_type=std_logic lab=VSS}
C {lab_pin.sym} -660 -70 1 0 {name=p20 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -490 -70 1 0 {name=p21 sig_type=std_logic lab=VDD}
C {ipin.sym} -700 -10 0 0 {name=p22 lab=ENABLE}
C {opamp_medium.sym} 90 10 0 0 {name=x1}
