<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-live-flute.csd: A Flute for the Keyboard
; Brian Redfern. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; Instrument #1.
          instr     1
ikoct     =         8                ; 4 octave range
kfratio   init      1+(ikoct-(1))*0  ; controller 1, 1 to ikoct
ifn       =         1
i1        =         cpsmidinn(p4)
ivel      =         p5
kamp      =         ivel*.00565
kfreq     =         i1*kfratio
kjet      =         rnd(0.5)
iatt      =         0.1
idetk     =         0.1
kngain    =         rnd(0.05)
kvibf     =         kfratio
kvamp     =         0.05

kenv      linsegr   0, 0.001, ivel/128, 3, 0
a1        wgflute   kamp, kfreq, kjet, iatt, idetk, kngain, kvibf, kvamp, ifn

          outs      a1*kenv, a1*kenv
          endin
</CsInstruments>
<CsScore>
; Table #1, a sine wave.
f 1 0 16384 10 1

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
