<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-buzz-keys.csd: How Many Harmonics?
; Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         .305*p5/127
iatk      init      rnd(.02)+.003
kvol      init      0.787402  ; controller 7, 0 to 1
kctrl     init      8.93701   ; controller 73, 1 to 64
kmp       linsegr   0, iatk, iamp, 1, iamp, 10, iamp*.2, 1, 0
a1        buzz      kmp, icps, kctrl, 1
          outs      a1*kvol, a1*kvol
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
