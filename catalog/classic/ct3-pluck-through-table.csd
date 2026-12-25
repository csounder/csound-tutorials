<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-pluck-through-table.csd: A String through a Shaping Table
; Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1  ; DISTORTION GUITAR (KS-WS)
ikfreq    =         cpsmidinn(p4)
kfreq     =         cpsmidinn(p4)
iveloc    =         p5
kgate     linenr    iveloc/(128*3), 0, .1, .1

k1        oscil     .1, 6, 1
a1        pluck     2, kfreq/2 + k1, ikfreq/2, 0, 2, 3
a1        table     a1+.5, 3, 1
a1        butterlp  a1, 3000
ga1       =         a1*2.05 * kgate
          endin

          instr     129
ga1       butterhp  ga1, 20
ab        =         ga1
a1        reverb2   ga1, 2.1, .2
          outall    a1/4 + ab
ga1       =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
f 2 0 1025 -8 -.3 200 -.3 312 0 312 .3 200 .3
f 3 0 1025 -7 -.5 200 -.5 312 0 312 .5 200 .5

i 129 0 12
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
