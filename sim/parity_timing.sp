* Post-layout (PEX) simulation of 4-input parity generator
* pin order from parity.pex.netlist: GND VDD B A D C Y
.prot
.inc '/usr/local/cds/FreePDK45/ncsu_basekit/models/hspice/hspice_nom.include'
.inc 'parity.pex.netlist'
.unpr

.param pvdd=1.1
.param load=12f
.temp 27
.option post captab

* supply, load, circuit
vdd vdd 0 pvdd
cl y 0 load
xpar 0 vdd b a d c y parity

* inputs: 50 ps edges starting at the times below
va a 0 pwl(0n 0 0.97n 0 1.02n 1.1 2.57n 1.1 2.62n 0 4.17n 0 4.22n 1.1 5.77n 1.1 5.82n 0)
vb b 0 pwl(0n 0 0.97n 0 1.02n 1.1 1.77n 1.1 1.82n 0 2.57n 0 2.62n 1.1 3.37n 1.1 3.42n 0 4.17n 0 4.22n 1.1 4.97n 1.1 5.02n 0 5.77n 0 5.82n 1.1 6.57n 1.1 6.62n 0)
vc c 0 pwl(0n 1.1 1.37n 1.1 1.42n 0 2.57n 0 2.62n 1.1 3.77n 1.1 3.82n 0 4.97n 0 5.02n 1.1 6.17n 1.1 6.22n 0)
vd d 0 pwl(0n 1.1 0.77n 1.1 0.82n 0 1.37n 0 1.42n 1.1 1.97n 1.1 2.02n 0 2.57n 0 2.62n 1.1 3.17n 1.1 3.22n 0 3.77n 0 3.82n 1.1 4.37n 1.1 4.42n 0 4.97n 0 5.02n 1.1 5.57n 1.1 5.62n 0 6.17n 0 6.22n 1.1 6.77n 1.1 6.82n 0)

.tran 1p 7n

* average power over 0-7 ns
.measure tran iavg avg i(vdd) from=0 to=7n
.measure tran power param='abs(iavg)*pvdd'

* delay of each output transition: input 50% (edge start + 25 ps) -> output 50%
.measure tran t1 when v(y)='pvdd/2' td=0.77n cross=1
.measure tran d1 param='t1-0.795e-9'
.measure tran t2 when v(y)='pvdd/2' td=1.77n cross=1
.measure tran d2 param='t2-1.795e-9'
.measure tran t3 when v(y)='pvdd/2' td=1.97n cross=1
.measure tran d3 param='t3-1.995e-9'
.measure tran t4 when v(y)='pvdd/2' td=3.17n cross=1
.measure tran d4 param='t4-3.195e-9'
.measure tran t5 when v(y)='pvdd/2' td=3.37n cross=1
.measure tran d5 param='t5-3.395e-9'
.measure tran t6 when v(y)='pvdd/2' td=4.37n cross=1
.measure tran d6 param='t6-4.395e-9'
.measure tran t7 when v(y)='pvdd/2' td=4.97n cross=1
.measure tran d7 param='t7-4.995e-9'
.measure tran t8 when v(y)='pvdd/2' td=5.57n cross=1
.measure tran d8 param='t8-5.595e-9'
.measure tran t9 when v(y)='pvdd/2' td=6.57n cross=1
.measure tran d9 param='t9-6.595e-9'
.measure tran t10 when v(y)='pvdd/2' td=6.77n cross=1
.measure tran d10 param='t10-6.795e-9'

.measure tran worst param='max(max(max(max(max(max(max(max(max(d1,d2),d3),d4),d5),d6),d7),d8),d9),d10)'
.measure tran pdp param='power*worst'

.end
