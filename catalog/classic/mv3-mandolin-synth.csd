<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-mandolin-synth.csd: Mandolin Synthesizer
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Giorgio Zucco (2012)

ga1       init      0

          instr     1
gksemi    init      -12    ; Semitones, -12 to 12
gksize    init      1.35   ; Size, 0.2 to 2
gkdetune  init      1      ; Detune, 0.8 to 1
gkgain    init      0.9    ; Gain, 0.9 to 1
gkfilt    init      12000  ; Filter, 100 to 20000
iamp      =         1*p5/127
inote     =         p4
kfreq     =         cpsmidinn(inote+int(gksemi))
amand     mandol    iamp, kfreq, .4, gkdetune, gkgain, gksize, 2, 60
afilt     clfilt    amand, gkfilt, 0, 20
aout      clip      afilt, 0, 0dbfs
kenv      mxadsr    .001, .8, .5, .2
          outs      (aout*kenv)*.55, (aout*kenv)*.55
          vincr     ga1, aout*kenv

          endin

          instr     10     ; reverb
ktrig     init      0      ; onoff
klevel    init      .8     ; Reverb level, 0 to 1
ksize     init      .7     ; Reverb size, 0.1 to 0.99
          if ktrig = 1 then

al, ar    reverbsc  ga1, ga1, ksize, 12000, sr, 0
asum1     dcblock2  al
asum2     dcblock2  ar
          else
asum1     =         0
asum2     =         0
          endif

          outs      (asum1*klevel)*.55, (asum2*klevel)*.55
          clear     ga1
          endin
</CsInstruments>
<CsScore>
f 2 0 8192 1 "mandpluk.aiff" 0 0 0

i 10 0 14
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
</CsScore>
</CsoundSynthesizer>
