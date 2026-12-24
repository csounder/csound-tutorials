<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-bp-fm-bell.csd: Bohlen-Pierce: FM Bell
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga2       init      0

gisin     ftgen     1, 0, 16384, 10, 1

; Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gipierce  ftgen     22, 0, 32, -2, 13, 3, 261.625565, 60, 1/1, 4825/4434, 5794/4893, 8989/6976, 11146/7949, 3691/2419, \
                      16310/9823, 1646/911, 7257/3691, 8680/4057, 19573/8407, 21451/8467, 25504/9251, 3

          turnon    20
          instr     1999      ; the end
          event_i   "e", 0, 13
          endin

          instr     1

kvol      =         0.944882  ; controller 7, 0 to 1
kvol      port      kvol, .1

kpan      =         0.496063  ; controller 6, 1 to 0
kpan      port      kpan, .1

kvib      init      12.4803   ; controller 1, 5 to 100
kvib      port      kvol, .1

kcut      =         4519.69   ; controller 8, 2000 to 10000
kcut      port      kcut, .1

kres      =         55.3543   ; controller 9, 10 to 100
kres      port      kres, .1

kpan      =         0.496063  ; controller 6, 1 to 0
kpan      port      kpan, .1

icps      cpstuni   p4, gipierce
iamp      =         1.59*p5/127
ivel      =         p5

kgate     madsr     .001, .01, .48, 1

ksweep2   linsegr   1000, 2, 1, 2, 0
kmod1     lfo       iamp*.8, ksweep2 + 3 + kvib, 3
kmod2     oscil     iamp, 2.6 + kvib, 1
kmod3     oscil     iamp, 3.2 + kvib, 1

asig1     foscil    kmod1, icps, 1, 2, 4, 1
asig2     foscil    kmod2, icps*1.01, 1, 13, 6, 1
asig3     foscil    kmod3, icps*.99, 13, 26, 26, 1

asig      =         (asig1 + asig2 + asig3)/3

ksweep    linsegr   5000, 6, 100, 2, 0
aflt      butbp     asig, 4000 + ksweep, 500

asig      =         ((asig*.5)+aflt) * kgate * kvol

asig      clip      asig, 1, 28000
aL        =         asig*sqrt(kpan)
aR        =         asig*sqrt(1-kpan)
          outs      aL, aR
          vincr     ga1, aL*.44
          vincr     ga2, aR*.44
          endin

          instr     20
          denorm    ga1, ga2
aLin      buthp     ga1, 111
aRin      buthp     ga2, 111
aL, aR    reverbsc  aLin, aRin, 0.80, 12000, sr, 0.5, 1
aL        clip      aL, 1, 28000
aR        clip      aR, 1, 28000
          outs      aL, aR
          clear     ga1, ga2
          endin
</CsInstruments>
<CsScore>
i 1999 0 13  ; stops after 13 seconds
f 1 0 8192 10 1
f 3 0 4096 10 1 0 0 0 0 0 0 0 .25 0 0 0 0 .075 .5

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
