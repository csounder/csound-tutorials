<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-flanger-udo.csd: A Flanger from Macros
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap3.13_macros

; FLANGERX

          opcode    FX_Flanger, aa, aii

asig1, idepthx, irate1x xin

alfx1     oscili    idepthx/2000, irate1x, 1
alfx1     =         alfx1 + idepthx/2000

afl1      flanger   asig1, alfx1 + 0.25/1000, 0.5
afl2      flanger   asig1, alfx1 + 0.25/1000, 0.5
aleft     =         afl1*.5
aright    =         afl2*.5

          xout      aleft, aright  ; write output

          endop

; DECLICK

          opcode    declick, a, a

ain       xin
aenv      linseg    0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0
          xout      ain * aenv     ; apply envelope and write output

          endop

          instr     1

a1        pluck     .6, 440, 220, 0, 1
a2, a3    FX_Flanger a1, 2, 1.5
adeclick  declick   (a2+a3)
          outs      adeclick, adeclick

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
i 1 0 8
</CsScore>
</CsoundSynthesizer>
