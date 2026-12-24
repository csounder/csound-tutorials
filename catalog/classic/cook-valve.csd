<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-valve.csd: Valve Distortion
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; "Valve" distortion using variable power

idrive    =         p4/100

a1        soundin   "dl_break1.aif"
a1        =         a1*32768
a2        =         a1/2 + 16384
k0        downsamp  a1
k1        =         (abs(k0)/4096)*idrive + 1
k2        pow       32767, k1, 32767
a3        pow       a2, k1
          outall    ((a3/k2 - 16384)*2)/32768

          endin
</CsInstruments>
<CsScore>
; Dist: 0=Clean, 1=Mild Distortion/Enhancement 10=Metal 100=Suicide!

;   Strt Leng Dist
i 1 0.00 1.47 1.00
i 1 2.00 .    10.0
e
</CsScore>
</CsoundSynthesizer>
