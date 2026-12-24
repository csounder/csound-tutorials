<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-bp-fm.csd: Bohlen-Pierce: FM Pad
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga2       init      0

; Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gipierce  ftgen     22, 0, 32, -2, 13, 3, 261.625565, 60, 1/1, 4825/4434, 5794/4893, 8989/6976, 11146/7949, 3691/2419, \
                      16310/9823, 1646/911, 7257/3691, 8680/4057, 19573/8407, 21451/8467, 25504/9251, 3

          turnon    20
          instr     1999      ; the end
          event_i   "e", 0, 13
          endin

          instr     1
kvol      =         0.708661  ; controller 7, 0 to 1
kvol      port      kvol, .1

kflt      =         4.14961   ; controller 9, 1 to 5
kflt      port      kflt, .06

kpan      =         0.496063  ; controller 10, 1 to 0
kpan      port      kpan, .1

kdepth    =         0.496063  ; controller 11, 1 to 0
kdepth    port      kdepth, .1

kndx      =         1.19685   ; controller 13, 1 to 6
kndx      port      kndx, .1

iamp      =         .061*p5/127
ifrq      cpstuni   p4, gipierce
kgate     madsr     .6, .21, .78, 2

kjit1     jitter    1, 0.3, 0.4
kjit2     jitter    2, 0.3, 0.5
asig1     foscil    iamp*kgate, ifrq+kjit1, 1, 2, kndx+2, 1
asig2     foscil    iamp*kgate, ifrq+kjit2, 1, 2, kndx+4, 1
asig3     foscil    iamp*kgate, ifrq, 1, 1, kndx+3, 1

asig      =         asig1 + asig2 + asig3

asig      dcblock   asig
asig      =         asig * kvol
asig      butlp     asig, kflt*ifrq*5*kgate

asig      clip      asig, 1, 22000

aLeft     =         asig*sqrt(kpan)
aRight    =         asig*sqrt(1-kpan)

kFront    =         sqrt(kdepth)
kBack     =         sqrt(1-kdepth)

ga1       =         ga1 + aLeft*.63
ga2       =         ga2 + aRight*.63

          outs      aLeft * kFront + aLeft * kBack, aRight * kFront + aRight * kBack
          endin

          instr     20
          denorm    ga1, ga2
aLin      buthp     ga1, 111
aRin      buthp     ga2, 111
aL, aR    reverbsc  aLin, aRin, 0.850, 12000, sr, 0.5, 1
aL        clip      aL, 1, 30000
aR        clip      aR, 1, 30000
          outs      aL + aL, aR + aR
ga1       =         0
ga2       =         0
          endin
</CsInstruments>
<CsScore>
i 1999 0 13  ; stops after 13 seconds
f 1 0 8192 10 1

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
