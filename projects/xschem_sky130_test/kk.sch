v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -50 10 -50 30 {lab=VIN}
N -50 10 20 10 {lab=VIN}
N 80 10 120 10 {lab=VOUT}
N 120 10 120 30 {lab=VOUT}
N -50 90 -50 120 {lab=0}
N 120 90 120 120 {lab=0}
C {res.sym} 50 10 3 0 {name=R1
value=1k
footprint=1206
device=resistor
m=1}
C {capa.sym} 120 60 0 0 {name=C1
m=1
value=1p
footprint=1206
device="ceramic capacitor"}
C {gnd.sym} 120 120 0 0 {name=l1 lab=0}
C {gnd.sym} -50 120 0 0 {name=l2 lab=0}
C {vsource.sym} -50 60 0 0 {name=V1 value="PULSE(0 1 0.5n 100p 100p 1n 2n)" savecurrent=false}
C {lab_pin.sym} -20 10 1 0 {name=p2 sig_type=std_logic lab=VIN
}
C {lab_pin.sym} 100 10 1 0 {name=p3 sig_type=std_logic lab=VOUT}
C {code_shown.sym} -220 20 0 0 {name=s1 only_toplevel=false value="
.tran 100p 10n
.save all
"}
