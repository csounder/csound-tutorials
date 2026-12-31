<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-panning-order.csd: How Sharp Is a Panning?
; Martin Neukom. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
i2pi      =         2*3.141592
ifi1      =         0
ifi2      =         i2pi/3
ifi3      =         2*i2pi/3
kp        line      1, p3, 10
kfi       line      0, p3, 2*i2pi
kpan1     =         (.5+.5*cos(kfi-ifi1))^kp
kpan2     =         (.5+.5*cos(kfi-ifi2))^kp
kpan3     =         (.5+.5*cos(kfi-ifi3))^kp

a1        rand      30000

          outc ((a1*kpan1)/32768)*0.211, ((a1*kpan2)/32768)*0.211, ((a1*kpan3)/32768)*0.211

          endin

          instr     2
i2pi      =         6.2831853
ipi2      =         1/i2pi
ifi1      =         0
ifi2      =         i2pi/3
ifi3      =         2*i2pi/3
kp        line      1, p3, 10
kfi       line      0, p3, 2*i2pi
kpan1     table     ipi2*(kfi-ifi1), 1, 1, 0, 1
kpan2     table     ipi2*(kfi-ifi2), 1, 1, 0, 1
kpan3     table     ipi2*(kfi-ifi3), 1, 1, 0, 1

a1        rand      30000

          outc ((a1*kpan1)/32768)*0.211, ((a1*kpan2)/32768)*0.211, ((a1*kpan3)/32768)*0.211

          endin

          instr     3
i2pi      =         6.2831853
kfi       line      0, p3, i2pi
a1        =         (.5+.5*cos(kfi))^3.5
; out 32767*a1
          endin
</CsInstruments>
<CsScore>
; f1 0 32768 1 "/Users/user/Desktop/pan_func_3.5.aif" 0 0 0
f 1 0 1024 11 1

; i1 0 1
i 2 0 1
; i3 0 0.743039
</CsScore>
</CsoundSynthesizer>
