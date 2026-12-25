<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-risset-ring-keys.csd: Risset's Ring Modulator on the Keys
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc/2, 0, .2, .01
a1        expseg    .2, 2.3, 1, 1-.01, .001
a1        oscili    a1, knote, 3

a2        oscili    .732, 1500, 2
          outall    (a1*a2)*kgate
          endin
</CsInstruments>
<CsScore>
f 2 0 512 7 0 43 1 171 1 84 -1 171 -1 43 0

f 3 0 512 9 1 1 0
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
