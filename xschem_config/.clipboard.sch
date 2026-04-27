v {xschem version=3.4.8RC file_version=1.3}
G { 910 -510 }
C {devices/code.sym} 860 -600 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false}
