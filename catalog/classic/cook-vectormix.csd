<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-vectormix.csd: Vector Mixer
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1   ; 4-way vector mixer with LFOs

ilevl     =         p4  ; Output level
irate1    =         p5  ; X LFO rate
irate2    =         p6  ; Y LFO rate

kdclick   linseg    0, .002, 1, p3 - .004, 1, .002, 0
alfo1     oscili    1, irate1, 1
alfo2     oscili    1, irate2, 1
ain1      diskin    "dl_break1.aif", 1, 0, 1
ain2      diskin    "hamlet.aif", 1, 0, 1
ain3      diskin    "guitar.aif", 1, 0, 1
ain4      diskin    "perotin.aif", 1, 0, 1
aout1     =         ain1*alfo1 + ain2*(1 - alfo1)
aout2     =         ain3*alfo1 + ain4*(1 - alfo1)
aout      =         aout1*alfo2 + aout2*(1 - alfo2)
          outall    aout*kdclick*ilevl

          endin
</CsInstruments>
<CsScore>
f 1 0 4097 -7 0 2048 1 2048 0  ; Unipolar triangle

;   Strt Leng Levl RateX RateY
i 1 0.00 4.00 1.00 3.37  1.21
e
</CsScore>
</CsoundSynthesizer>
