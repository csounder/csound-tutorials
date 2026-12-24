<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-bp-scan-bell.csd: Bohlen-Pierce: Scanned Bell
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          turnon    20

ga1       init      0
ga2       init      0

; Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gipierce  ftgen     42, 0, 32, -2, 13, 3, 261.625565, 60, 1/1, 4825/4434, 5794/4893, 8989/6976, 11146/7949, 3691/2419, \
                      16310/9823, 1646/911, 7257/3691, 8680/4057, 19573/8407, 21451/8467, 25504/9251, 3/1

gi21      ftgen     21, 0, 128, 10, 1                        ; Initial Condition/State
gi22      ftgen     22, 0, 128, -7, .5, 128, 1               ; Initial Masses
gi23      ftgen     23, 0, 16384, -23, "3pierceTorus-128x8"  ; Spring matrix
gi24      ftgen     24, 0, 128, -7, 0, 64, .3, 64, 0         ; Centering Force
gi25      ftgen     25, 0, 128, -7, .5, 128, .1              ; Damping
gi26      ftgen     26, 0, 128, -7, .1, 128, .3              ; Initial Velocity
gi27      ftgen     27, 0, 128, -7, 0, 128, 128              ; Trajectory
          instr     1999                                     ; the end
          event_i   "e", 0, 12
          endin

          instr     1

kpan      =         0.92126                                  ; controller 6, 1 to 0
kpan      port      kpan, .1

kvol      =         0.944882                                 ; controller 7, 0 to 1
kvol      port      kvol, .1

ifrq      cpstuni   p4, gipierce
iamp      =         17000*p5/127

icondfn   =         21
irate     =         .01
ivelf     =         26
imasf     =         22
ispgmtrxf =         23
icntrf    =         24
idampf    =         25
kdamp     =         2
ileft     =         .5
iright    =         .5
id        =         2
a0        =         0

kgate     mxadsr    .01, .2, .58, 1

          scanu     icondfn, irate, ivelf, imasf, ispgmtrxf, icntrf, idampf, kdamp, ileft, iright, -.05, .1, .1, .1, 0, a0, 0, id
asig      scans     iamp*kgate, ifrq, 27, id, 4
asig      dcblock   asig
asig      butterlp  asig, ifrq * 8 * kgate
asig      butterlp  asig, ifrq * 8 * kgate

asig      =         asig * kvol * kgate

asig      clip      asig, 1, 28000
aL        =         asig*sqrt(kpan)
aR        =         asig*sqrt(1-kpan)
          outs      aL/32768, aR/32768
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
          outs      aL/32768, aR/32768
          clear     ga1, ga2
          endin
</CsInstruments>
<CsScore>
i 1999 0 12  ; stops after 12 seconds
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
