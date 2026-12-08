v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 240 -250 830 210 {flags=graph
y1=0.74
y2=0.747
ypos1=0
ypos2=2
divy=10
subdivy=0.05
x1=4.5
x2=5.5
divx=5
subdivx=1
node=VREF
color=4

unitx=1
dataset=-1}
B 2 120 -760 710 -300 {flags=graph
y1=0.6
y2=0.8
ypos1=0
ypos2=2
divy=10
subdivy=0.05
x1=0
x2=85
divx=5
subdivx=1
node=VREF
color=4

unitx=1
dataset=-1}
N 40 0 70 0 {lab=VREF}
N -10 -90 -10 -70 {lab=S}
C {devices/code_shown.sym} -580 -370 0 0 {name=NGSPICE only_toplevel=true
value="
vs s 0 5
.temp 27
.control
save all
*dc vs 4.5 5.5 0.01
dc temp 0 85 5
write voltage_ref_bench.raw
.endc
"}
C {devices/code_shown.sym} -1130 -60 0 0 {name=MODELS only_toplevel=true
format="tcleval( @value )"
value="
.include /foss/designs/charger/xschem/extracted/voltage_ref_f.spice
.include $::180MCU_MODELS/design.ngspice
.lib $::180MCU_MODELS/sm141064.ngspice typical
.lib $::180MCU_MODELS/sm141064.ngspice res_typical
.lib $::180MCU_MODELS/sm141064.ngspice diode_typical
"}
C {devices/launcher.sym} 175 285 0 0 {name=h1
descr="Click left mouse button here with control key
pressed to load/unload waveforms in graph."
tclcommand="
xschem raw_read $netlist_dir/[file tail [file rootname [xschem get current_name]]].raw
"
}
C {devices/lab_pin.sym} 70 0 2 0 {name=l53 sig_type=std_logic lab=VREF}
C {gnd.sym} -10 70 0 0 {name=l52 lab=GND}
C {devices/lab_pin.sym} -10 -90 1 0 {name=l1 sig_type=std_logic lab=S}
C {voltage_ref.sym} 100 0 0 0 {name=x1}
