<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cln-moro-accelerate.csd: Sleigh Bells That Speed Up
; Nicola Moro. From The Csound Catalog: Dr.B's Collections: Friends and Colleagues. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; /
; Nicola Moro             /
; NYU spring 2005              /
; /

          maxalloc  1, 4

          instr     1
kfire     init      1
kdrip     init      1
kenv      init      0
kread     linseg    0, p3, 1
kmenv     table     kread, 3, 1, 0
kmenv     =         kmenv*kmenv
ktempo    table     kread, 1, 1, 0
; ktempo pow 2,(kread*8)
kspeed    =         240*ktempo*4/60
kphasor   phasor    kspeed, 0

          if (kphasor>0.9 && kdrip==1) then
          event     "i", 3, 0, 1, 200
kdrip     =         0
          elseif (kphasor<=0.9) then
kdrip     =         1
          endif
kpan      randi     0.5, kspeed*2, 0, 0.5
anoise    noise     32767, 1
          if (kread>=0.125 && kfire==1) then
kfire     =         0
          event     "i", 1, 0, 20, kpan
          endif
anoise    butterbp  anoise, 400, 10
anoise    butterbp  anoise, 400, 10
anoise    =         anoise*10
          outs      (anoise*kenv*kmenv)*.046, (anoise*kenv*kmenv)*.046
          endin

          instr     2
a1        =         0
          outs      a1*.046, a1*.046
          endin

          instr     3
a3        sleighbells 20000, 0.01
          outs      (a3*p4*0.005)*.046, ((1-p4)*a3*0.005)*.046
          endin
</CsInstruments>
<CsScore>
; F1 0 4096 7  0.0625 1024 0.125 1024 0.25 1024 0.5 1024 1. 1024
f 1 0 8192 7 0.00078125 1024 0.015625 1024 0.03125 1024 0.0625 1024 0.125 1024 0.25 1024 0.5 1024 1.
    1024 2.
f 2 0 4096 10 1
f 3 0 2049 1 "bellfunc.aif" 0 0 0
f 4 0 4096 5 0.0001 1024 1 2048 1 1024 0.0001

; i0 0 600
i 1 0 20
i 2 0 60
</CsScore>
</CsoundSynthesizer>
