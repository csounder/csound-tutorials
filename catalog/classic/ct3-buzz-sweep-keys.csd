<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-buzz-sweep-keys.csd: Buzz that Closes
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

inum      =         p4
icps      =         cpsmidinn(p4)
ivol      =         .16  ; controller 16, 500 to 10000
iamp      =         ivol*p5/127
iatk      init      rnd(.02)+.003
kctrl     init      1    ; controller 1, 1 to 64
kmp       linsegr   0, iatk, iamp, 1, iamp, 1, iamp*.2, .2, 0
amp       interp    kmp
a1        buzz      amp, icps, kctrl, 1
          outall    a1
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
