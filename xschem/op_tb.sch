v {xschem version=3.4.6 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
B 2 100 -1570 900 -1170 {flags=graph
y1=-33
y2=42
ypos1=0
ypos2=2
divy=5
subdivy=4
unity=1
x1=-1
x2=13
divx=5
subdivx=8
xlabmag=1.0
ylabmag=1.0


dataset=-1
unitx=1
logx=1
logy=0
rawfile=$netlist_dir/op_tb.raw
autoload=1
color=4
node="\\"vout db20()\\""
sim_type=ac}
B 2 100 -1170 900 -770 {flags=graph
y1=-1.4
y2=180
ypos1=0
ypos2=2
divy=5
subdivy=4
unity=1
x1=-1
x2=13
divx=5
subdivx=8
xlabmag=1.0
ylabmag=1.0


dataset=-1
unitx=1
logx=1
logy=0
color=4
node=\\"ph(vout)\\"
rawfile=$netlist_dir/op_tb.raw}
N 100 -290 100 -270 {
lab=GND}
N 100 -390 100 -350 {
lab=VSS}
N 180 -290 180 -270 {
lab=GND}
N 100 -270 100 -250 {
lab=GND}
N 180 -390 180 -350 {
lab=VDD}
N 100 -270 180 -270 {
lab=GND}
N 450 -400 490 -400 {
lab=#net1}
N 270 -450 270 -290 {
lab=#net1}
N 270 -450 450 -450 {
lab=#net1}
N 270 -230 270 -210 {
lab=GND}
N 450 -230 450 -210 {
lab=GND}
N 450 -310 530 -310 {
lab=#net2}
N 450 -310 450 -290 {
lab=#net2}
N 450 -360 490 -360 {
lab=GND}
N 450 -360 450 -340 {
lab=GND}
N 370 -350 370 -310 {
lab=#net2}
N 530 -350 530 -310 {
lab=#net2}
N 450 -450 450 -400 {
lab=#net1}
N 530 -490 530 -410 {
lab=Vn}
N 370 -490 370 -410 {
lab=Vp}
N 370 -310 450 -310 {
lab=#net2}
N 410 -360 450 -360 {
lab=GND}
N 410 -400 450 -400 {
lab=#net1}
N 630 -580 630 -560 {lab=VSS}
N 630 -690 630 -680 {lab=VDD}
N 630 -700 630 -690 {lab=VDD}
N 520 -660 540 -660 {lab=Vp}
N 520 -600 540 -600 {lab=Vn}
N 750 -630 770 -630 {lab=vout}
C {devices/launcher.sym} 890 -470 0 0 {name=h15
descr="Annotate OP" 
tclcommand="set show_hidden_texts 1; xschem annotate_op"
}
C {devices/launcher.sym} 890 -520 0 0 {name=h3
descr="Netlist & sim" 
tclcommand="xschem netlist; xschem simulate"}
C {devices/simulator_commands_shown.sym} 1045 -982.5 0 0 {name=COMMANDS1
simulator=ngspice
only_toplevel=false 
value="
.param vdd=1.8
.param vcm=0.9
.include ../sizing_op.spice
*.include ../sizing_ota-5t-buf.spice
.control
save all
op
remzerovec
write op_tb.raw
set appendwrite
*set wr_singlescale
*set wr_vecnames
option numdgt=3

*tran 0.1n 100n
*plot Vn
*meas tran ave_v avg vdd
*meas tran ave_i avg i(v1)
*let average_power=(-ave_i*ave_v)
*print average_power
*write op5_tb.raw

ac dec 100 0.1 10e12
*remzerovec
write op_tb.raw
meas ac GBW when vdb(vout)=0
meas ac vout0dbphaserad find vp(vout) when vdb(vout)=0
let vout0dbphasedeg='vout0dbphaserad/pi*180'
print vout0dbphasedeg
let phase_margin='vout0dbphasedeg+180'
print phase_margin
meas ac gain_max max vdb(vout)
*meas ac gain_margin find vdb(out) when vp(out)='-pi'
*meas ac '-3db_voutbw' when vdb(out)='gain_max-3'
let phase='vp(vout)/pi*180'
plot phase vdb(vout)
*wrdata op5_tb.txt vdb(out) phase
*write op5_vdb_vp.raw vdb(out) phase
unset appendwrite
set altshow
show >> op_tb.lis
.endc
"}
C {sky130_fd_pr/corner.sym} 825 -725 0 0 {name=CORNER only_toplevel=false corner=tt}
C {op.sym} 330 -520 0 0 {name=x1}
C {devices/vsource.sym} 100 -320 0 0 {name=V0 value=0 savecurrent=false}
C {devices/gnd.sym} 100 -250 0 0 {name=l3 lab=GND}
C {devices/vsource.sym} 180 -320 0 0 {name=V2 value=\{vdd\} savecurrent=false}
C {devices/lab_wire.sym} 100 -390 0 0 {name=p1 sig_type=std_logic lab=VSS}
C {devices/vcvs.sym} 370 -380 0 1 {name=E1 value=0.5}
C {devices/vcvs.sym} 530 -380 0 0 {name=E2 value=-0.5}
C {devices/vsource.sym} 270 -260 0 0 {name=Vdm value="dc 0 ac 1" savecurrent=false}
C {devices/vsource.sym} 450 -260 0 0 {name=Vcm value=\{vcm\} savecurrent=false}
C {devices/gnd.sym} 270 -210 0 0 {name=l5 lab=GND}
C {devices/gnd.sym} 450 -210 0 0 {name=l6 lab=GND}
C {devices/gnd.sym} 450 -340 0 0 {name=l7 lab=GND}
C {devices/lab_wire.sym} 370 -490 0 0 {name=p12 sig_type=std_logic lab=Vp}
C {devices/lab_wire.sym} 530 -490 0 0 {name=p13 sig_type=std_logic lab=Vn}
C {devices/lab_wire.sym} 180 -390 0 0 {name=p5 sig_type=std_logic lab=VDD}
C {title.sym} 230 -80 0 0 {name=l1 author="GFF - Neuroedge"}
C {devices/lab_wire.sym} 630 -560 2 0 {name=p2 sig_type=std_logic lab=VSS}
C {devices/lab_wire.sym} 630 -700 0 0 {name=p3 sig_type=std_logic lab=VDD}
C {devices/lab_wire.sym} 520 -660 0 0 {name=p4 sig_type=std_logic lab=Vp}
C {devices/lab_wire.sym} 520 -600 0 0 {name=p6 sig_type=std_logic lab=Vn}
C {devices/lab_wire.sym} 770 -630 2 0 {name=p7 sig_type=std_logic lab=vout}
C {launcher.sym} 890 -570 0 0 {name=h5
descr="load waves" 
tclcommand="xschem raw_read $netlist_dir/op_tb.raw ac"
}
