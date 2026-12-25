<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-risset-drum-keys-2.csd: Risset's Drum with Snares
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc/2, 0, .2, .01
i1        =         .476*.3
i2        =         500*.1
i3        =         1
i4        =         .476*.8
i5        =         500

a1        randi     .476, 4000
a1        oscil     a1, i3, 2
a1        oscil     a1, 3000, 1

a2        oscil     i1, i3, 2
a2        oscil     a2, knote*.01, 3

a3        oscil     i4, i3, 8
a3        oscil     a3, knote, 4

          outall    (a1+a2+a3)*kgate

          endin
</CsInstruments>
<CsScore>
; c risset.scr

f 1 0 512 9 1 1 0

f 2 0 512 5 4096 512 1

f 3 0 512 9 10 1 0 16 1.5 0 22 2 0 23 1.5 0

f 4 0 512 9 1 1 0

f 8 0 512 5 256 512 1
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
