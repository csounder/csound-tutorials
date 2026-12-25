<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-gliding-oscillators.csd: Three Detuned Oscillators with Vibrato
; Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; SLOW STRINGS (SUB)
kfreq     =         cpsmidinn(p4)
iveloc    =         p5
kgate     linenr    iveloc/128, 0, .5, .1

k1        linseg    0, .5, .703, .5, .549
k2        oscil     kfreq*.005, 3, 1
a1        oscil     k1, kfreq + k2, 3
a2        oscil     k1, kfreq + k2 + 1, 3
a3        oscil     k1, 2*(kfreq + k2), 3
a1        butterlp  a1 + a2 + a3, 1200
          outall    a1/4 * kgate
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 3 0 4096 7 -1 96 1 4000 -1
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
