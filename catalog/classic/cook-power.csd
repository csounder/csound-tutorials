<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-power.csd: To the Power of Something
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; Raises Signal To nth Power.

ipow1     =         p4
ipow2     =         p5

k1        linseg    ipow1, p3, ipow2
k2        pow       32767, k1, 32767
a1        soundin   "marimba.aif"
a1        =         a1*32768
a2        =         a1/2 + 16384
a3        pow       a2, k1
          outall    ((a3/k2 - 16384)*2)/36409

          endin
</CsInstruments>
<CsScore>
;   Strt Leng Pow1 Pow2
i 1 0.00 1.47 5.00 0.20
e
</CsScore>
</CsoundSynthesizer>
