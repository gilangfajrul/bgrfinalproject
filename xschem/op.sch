v {xschem version=3.4.6 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 710 -280 710 -200 {
lab=out}
N 530 -280 530 -200 {
lab=#net1}
N 620 -310 620 -270 {
lab=#net1}
N 530 -270 620 -270 {
lab=#net1}
N 530 -360 530 -340 {
lab=vdde}
N 710 -360 710 -340 {
lab=vdde}
N 620 -50 620 -40 {
lab=avss}
N 530 -140 530 -120 {
lab=#net2}
N 710 -140 710 -120 {
lab=#net2}
N 750 -190 750 -170 {
lab=vip}
N 870 -180 870 -150 {lab=avss}
N 330 -220 330 -120 {lab=#net3}
N 330 -60 330 -40 {lab=avss}
N 330 -360 330 -280 {lab=vdde}
N 330 -360 530 -360 {lab=vdde}
N 330 -120 330 -110 {lab=#net3}
N 370 -80 530 -80 {lab=#net3}
N 620 -120 620 -110 {lab=#net2}
N 530 -80 580 -80 {lab=#net3}
N 290 -360 330 -360 {lab=vdde}
N 570 -310 670 -310 {lab=#net1}
N 530 -360 710 -360 {lab=vdde}
N 530 -120 710 -120 {lab=#net2}
N 710 -240 870 -240 {lab=out}
N 870 -150 870 -40 {lab=avss}
N 290 -40 870 -40 {lab=avss}
N 490 -190 490 -170 {lab=vin}
N 870 -240 890 -240 {lab=out}
N 330 -130 400 -130 {lab=#net3}
N 400 -130 400 -80 {lab=#net3}
C {sky130_fd_pr/pfet3_01v8.sym} 690 -310 0 0 {name=M8
L=\{l2\}
W=\{w2\}
body=vdde
nf=\{nf2\}
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet3_01v8.sym} 550 -310 0 1 {name=M9
L=\{l2\}
W=\{w2\}
body=vdde
nf=\{nf2\}
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet3_01v8.sym} 600 -80 0 0 {name=M5
L=\{l0\}
W=\{w0\}
body=avss
nf=\{nf0\}
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {devices/iopin.sym} 170 -300 2 0 {name=p3 lab=vdde}
C {sky130_fd_pr/nfet3_01v8.sym} 730 -170 0 1 {name=M3
L=\{l1\}
W=\{w1\}
body=avss
nf=\{nf1\}
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet3_01v8.sym} 510 -170 0 0 {name=M4
L=\{l1\}
W=\{w1\}
body=avss
nf=\{nf1\}
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {devices/ngspice_probe.sym} 530 -245 0 0 {name=r6}
C {devices/ngspice_probe.sym} 710 -250 0 0 {name=r7}
C {devices/ngspice_probe.sym} 565 -120 0 0 {name=r8}
C {capa.sym} 870 -210 0 0 {name=C1
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {lab_pin.sym} 290 -40 0 0 {name=p4 sig_type=std_logic lab=avss}
C {sky130_fd_pr/nfet3_01v8.sym} 350 -80 0 1 {name=M1
W=\{w0\}
L=\{l0\}
body=avss
nf=\{nf0\}
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {isource.sym} 330 -250 0 0 {name=I0 value=\{ib\}}
C {devices/lab_pin.sym} 290 -360 0 0 {name=p5 sig_type=std_logic lab=vdde}
C {devices/iopin.sym} 170 -270 2 0 {name=p8 lab=avss}
C {ipin.sym} 170 -180 0 0 {name=p1 lab=vin}
C {ipin.sym} 170 -210 0 0 {name=p2 lab=vip}
C {opin.sym} 170 -240 0 0 {name=p6 lab=out}
C {devices/lab_pin.sym} 490 -190 0 0 {name=p7 sig_type=std_logic lab=vin}
C {devices/lab_pin.sym} 750 -190 2 0 {name=p9 sig_type=std_logic lab=vip}
C {devices/lab_pin.sym} 890 -240 2 0 {name=p10 sig_type=std_logic lab=out}
