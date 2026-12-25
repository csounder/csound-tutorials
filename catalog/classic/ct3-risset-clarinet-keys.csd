<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-risset-clarinet-keys.csd: Risset's Clarinet on the Keys
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

ipch      =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc, 0, .5, .01

i1        =         ipch
i2        =         .64
          if .75 > .75 igoto start
i2        =         .75-.085

start:
a1        linenr    255, .085, .75, i2
a1        oscili    a1, i1, 3
a1        tablei    a1+256, 1
          outs      (.33*a1)*kgate, (.33*a1)*kgate

ga1       =         (20000*a1)*kgate
          endin
</CsInstruments>
<CsScore>
f 1 0 512 7 -1 200 -.5 112 .5 200 1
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
