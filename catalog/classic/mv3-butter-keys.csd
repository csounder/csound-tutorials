<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-butter-keys.csd: A Soft Low-Pass on the Keys
; Unknown author. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
icps      =         cpsmidinn(p4)
ivol      =         .247  ; controller 7, 500 to 10000
iamp      =         ivol*p5/127

iatk      init      rnd(.02)+.003

kctrl     init      5010  ; controller 10, 20 to 10000
kmp       linsegr   0, iatk, iamp, 1, iamp, 10, iamp*.2, 2, 0
amp       interp    kmp

a1        oscili    amp, icps, 1
a1        butterlp  a1, kctrl
a1        butterlp  a1, kctrl
a1        butterlp  a1, kctrl

          outs      a1, a1
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 7 -1 1024 1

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
