v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 460 -170 1050 290 {flags=graph
y1=3
y2=3.6
ypos1=0
ypos2=2
divy=10
subdivy=0.05
x1=4.25
x2=5.75
divx=5
subdivx=1
node=OUT
color=4

unitx=1
dataset=-1}
B 2 -250 -560 340 -100 {flags=graph
y1=-1
y2=0
ypos1=0
ypos2=2
divy=10
subdivy=0.05
x1=4.25
x2=5.75
divx=5
subdivx=1
node=i(vs)
color=4

unitx=1
dataset=-1}
B 2 460 -640 1050 -180 {flags=graph
y1=0
y2=1
ypos1=0
ypos2=2
divy=10
subdivy=0.05
x1=4.25
x2=5.75
divx=5
subdivx=1
node=x1.OPPLUS
color=6

unitx=1
dataset=-1}
N 210 10 220 10 {lab=OUT}
N -220 -60 -220 0 {lab=S}
N 210 10 210 60 {lab=OUT}
N 210 120 350 120 {lab=GND}
N 210 60 350 60 {lab=OUT}
N -220 -0 -90 0 {lab=S}
N -150 40 -90 40 {lab=S}
N -150 -0 -150 40 {lab=S}
C {lab_pin.sym} 220 10 2 0 {name=p5 sig_type=std_logic lab=OUT}
C {devices/launcher.sym} -45 345 0 0 {name=h1
descr="Click left mouse button here with control key
pressed to load/unload waveforms in graph."
tclcommand="
xschem raw_read $netlist_dir/[file tail [file rootname [xschem get current_name]]].raw
"
}
C {lab_pin.sym} -220 -60 2 0 {name=p1 sig_type=std_logic lab=S}
C {gnd.sym} 210 120 0 0 {name=l1 lab=GND}
C {capa.sym} 350 90 0 0 {name=C1
m=1
value=0.1u
footprint=1206
device="ceramic capacitor"}
C {devices/code_shown.sym} -730 -190 0 0 {name=NGSPICE only_toplevel=true
value="
vs s 0 5
.temp 27
.control
save all
dc vs 4 6 0.05
write voltage_reg_bench.raw
.endc
"}
C {devices/code_shown.sym} -1280 120 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include /run/media/veracrypt1/ws-charge-controller/analog/xschem/extracted/voltage_reg_f.spice
*.include /foss/designs/charger/xschem/extracted/voltage_reg_f.spice
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice res_typical
.lib $::180MCU_MODELS/sm141064.ngspice diode_typical
.lib $::180MCU_MODELS/sm141064.ngspice mimcap_typical
.lib $::180MCU_MODELS/sm141064.ngspice cap_mim
"}
C {gnd.sym} -90 20 1 0 {name=l2 lab=GND}
C {res.sym} 210 90 0 0 {name=R1
value=100
footprint=1206
device=resistor
m=1}
C {extracted/voltage_reg_f.sym} 60 10 0 0 {name=x1}
