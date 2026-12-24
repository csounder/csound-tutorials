<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-grain-many.csd: Toot 4 for MIDI: Grain
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

          instr     200

icps      =         cpsmidinn(p4)
iamp      =         10000*p5/127

kvol      init      0.866142  ; controller 7, 0 to 1
kcps      init      0         ; controller 10, 0 to 10000
kdens     init      7.88394   ; controller 11, .01 to 1000
kampoff   init      992.126   ; controller 12, .01 to 1000
kptchoff  init      9921.26   ; controller 13, .01 to 10000
kgdur     init      0.491357  ; controller 14, .0001 to .6

a1        grain     iamp, icps+kcps, kdens, kampoff, kptchoff, kgdur, 1, 3, .1
a2        linenr    a1*kvol, .01, 2, .5
          outall    a2/32768

          endin
</CsInstruments>
<CsScore>
; GENS
; GEN10-- Generate composite waveforms made up of weighted sums of simple sinusoids.
;  f# time size  10  str1  str2  str3  str4  ...
; GEN20-- Generates functions of different windows.
; f# time size 20 window max [opt]
; 1 = Hamming, 2 = Hanning, 3 = Bartlett ( triangle), 4 = Blackman ( 3-term), 5 = Blackman - Harris ( 4-term)
; 6 = Gaussian, 7 = Kaiser, 8 = Rectangle, 9 = Sync

f 1 0 4096 10 1
f 3 0 4097 20 2 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 200 0   0.66 48 100
i 200 0.6 0.66 55 80
i 200 1.2 0.66 60 90
i 200 1.8 0.66 63 85
i 200 2.4 0.66 67 95
i 200 3   0.66 72 110
i 200 3.6 0.66 70 90
i 200 4.2 1.32 67 80
i 200 5.4 3    48 85
i 200 5.4 3    60 85
i 200 5.4 3    63 85
i 200 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
