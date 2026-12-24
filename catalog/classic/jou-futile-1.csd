<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-futile-1.csd: Futile Movement: Endless Glissando
; Iain McCurdy. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSine    ftgen     0, 0, 4097, 10, 1
giOctFn   ftgen     0, 0, 1024, -20, 6, 1, 1  ; spectral envelope (applied across the pitch range of the texture)

          alwayson  1
          instr     1999                      ; the end
          event_i   "e", 0, 30
          endin

          instr     1
kAmp      =         0.2
iOctCnt   =         7                         ; range of texture (in octaves)
iBasFrq   =         220                       ; centre frequency
kBrite    =         0                         ; shift entire texture (in octaves)
kTone     phasor    0.1                       ; ramp waveform (range 0 - 1), frequency 0.1 hz.
a1        hsboscil  kAmp, kTone, kBrite, iBasFrq, giSine, giOctFn, iOctCnt
          outall    a1*4.8
          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
