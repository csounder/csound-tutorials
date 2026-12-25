<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-akbari-vco2.csd: Pulse Width on the Keyboard
; David Akbari. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

; init

kamp      init      .0031      ; controller 7, 0 to 127
kcps      =         cpsmidinn(p4)
kenv      mxadsr    .1, .2, .8, .4
kpw       init      0.0107717  ; controller 1, .01 to .99
klf       init      0.299213   ; controller 12, 0 to 19
klfo      oscil     .5, klf, 1

; synth
asig      vco2      kamp*80, kcps, 2, kpw
klfo      =         klfo+.5
          outs      (asig*kenv)*klfo, (asig*kenv)*(1-klfo)

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1  ; Sine
f 2 0 16384 10 1 .5 .333333 .25 .2 .166667 .142857 .125 .111111 .1 .090909 .083333 .076923  ; Saw
f 3 0 16384 10 1 0 .333333 0 .2 0 .142857 0 .111111 0 .090909 0 .076923  ; Square
f 4 0 16384 11 1  ; Cosine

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
