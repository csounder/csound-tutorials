<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-midi-model.csd: A Complete MIDI Instrument
; Unknown author. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
; A SEMITONE 2^(1/12)
isem      =         .059463094

; GET MIDI NOTE
inote     =         cpsmidinn(p4)

; GET PITCH BEND AND FIND THE 2 SEMITONE BEND CPS
kpbend    init      0

; MOD WHEEL
kmodw     midictrl  1

; CTL 10 FOR PAN SCALED TO 1
kctl10    midictrl  10
kctl10    =         kctl10 / 127

; CTL 11 FOR VIBRATO SPEED
kctl11    midictrl  11
kctl11    =         kctl11 / 127

; CTL 12 FOR MOD INDEX
kctl12    midictrl  12
kctl12    =         kctl12 / 127

; AFTER TOUCH SCALED TO 1
kafter    init      0

; Velocity
ivel      =         p5

; Keyboard gate
kgate     linenr    ivel / 127, 0, .5, .01

; LFO OSCILATOR
klfo      oscil     kmodw * inote / 2400, 10 * kctl11, 1

; AUDIO OSCILATOR
aoscm     oscil     1000 * kctl12, inote + kpbend, 1
aosc      oscil     .022, inote + kpbend + klfo + aoscm, 1

; SET UP AND EXECUTE A LOWPASS FILTER
ilofr     =         100
ihifr     =         sr/2 - ilofr
kafter    port      kafter, 2/kr
afilt     tone      aosc, (kafter * ihifr) + ilofr
aq        reson     aosc, (kafter * ihifr) + ilofr, 100

; MIXER AND OUTPUT
aout      =         (afilt + aq/10)/10
          outs      aout * kgate * kctl10, aout * kgate * (1 - kctl10)
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 4096 7 -1 96 1 4000 -1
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
