<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-valve.csd: Valve
; Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                   ; "Valve" distortion using variable power
idrive    =         p4/100
a1        diskin2   "fox.wav", 1, 0, 1  ; the live input
a2        =         a1/2 + 16384
k0        downsamp  a1
k1        =         (abs(k0)/4096)*idrive + 1
k2        pow       32767, k1, 32767
a3        pow       a2, k1
          outall    ((a3/k2 - 16384)*2)*.16
          endin
</CsInstruments>
<CsScore>
; Dist: 0=Clean, 1=Mild Distortion/Enhancement 10=Metal 100=Suicide!
;   Strt Leng Dist
i 1 0.00 6    1.0
i 1 6    .    10.0
i 1 12   .    100.0
</CsScore>
</CsoundSynthesizer>
