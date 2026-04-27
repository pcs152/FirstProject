v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -100 -100 100 -100 {lab=#net1}
N -140 -180 -140 -130 {lab=#net2}
N -140 -180 140 -180 {lab=#net2}
N 140 -180 140 -130 {lab=#net2}
N -140 -70 -140 -0 {lab=#net1}
N 140 -70 140 -0 {lab=VOUT}
N -140 -40 -10 -40 {lab=#net1}
N -140 60 -140 100 {lab=#net3}
N -140 100 140 100 {lab=#net3}
N 140 60 140 100 {lab=#net3}
N 140 -40 340 -40 {lab=VOUT}
N 180 30 280 30 {lab=VINN}
N -270 30 -180 30 {lab=VINP}
N -0 100 0 130 {lab=#net3}
N -0 190 -0 210 {lab=0}
N 340 -40 370 -40 {lab=VOUT}
N -270 140 -270 160 {lab=VINN}
N -270 160 280 160 {lab=VINN}
N 340 -40 340 -20 {lab=VOUT}
N 340 40 340 60 {lab=0}
N 270 -200 270 -170 {lab=0}
N 270 -280 270 -260 {lab=#net2}
N -0 -280 270 -280 {lab=#net2}
N 0 -280 -0 -180 {lab=#net2}
N -0 -100 -0 -40 {lab=#net1}
N -10 -40 -0 -40 {lab=#net1}
N -270 30 -270 80 {lab=VINP}
N 280 30 280 160 {lab=VINN}
C {sky130_fd_pr/nfet3_01v8.sym} -160 30 0 0 {name=M1
W=0.925
L=1.1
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
C {sky130_fd_pr/nfet3_01v8.sym} 160 30 0 1 {name=M2
W=0.925
L=1.1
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
C {sky130_fd_pr/pfet3_01v8.sym} -120 -100 0 1 {name=M3
W=1.6
L=8
body=VDD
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
C {sky130_fd_pr/pfet3_01v8.sym} 120 -100 0 0 {name=M4
W=1.6
L=8
body=VDD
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
C {isource.sym} 0 160 0 0 {name=I0 value=4u}
C {gnd.sym} 0 210 0 0 {name=l1 lab=0}
C {gnd.sym} 340 60 0 0 {name=l2 lab=0}
C {gnd.sym} 270 -170 0 0 {name=l3 lab=0}
C {vsource.sym} -270 110 0 0 {name=V1 value="ac 1" savecurrent=false}
C {lab_pin.sym} 370 -40 2 0 {name=p3 sig_type=std_logic lab=VOUT}
C {capa.sym} 340 10 0 0 {name=C1
m=1
value=2p
footprint=1206
device="ceramic capacitor"}
C {vsource.sym} 270 -230 0 0 {name=V2 value=1.8 savecurrent=false}
C {lab_pin.sym} -220 30 1 0 {name=p1 sig_type=std_logic lab=VINP}
C {lab_pin.sym} 230 30 1 0 {name=p2 sig_type=std_logic lab=VINN}
C {devices/code.sym} -360 -230 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
.lib /home/to/.ciel/sky130A/libs.tech/ngspice/sky130.lib.spice tt
"
spice_ignore=false}
C {code.sym} -390 -50 0 0 {name=s1 only_toplevel=false value="
.op
.save all
"}
