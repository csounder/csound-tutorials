<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-bp-scan-table.csd: Bohlen-Pierce: Scantable
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga2       init      0

; Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gipierce  ftgen     2, 0, 32, -2, 13, 3, 261.625565, 60, 1/1, 4825/4434, 5794/4893, 8989/6976, 11146/7949, 3691/2419, \
                      16310/9823, 1646/911, 7257/3691, 8680/4057, 19573/8407, 21451/8467, 25504/9251, 3/1

; tables for instr 1
gi11      ftgen     11, 0, 128, 7, 0, 128, 0         ; init position
gi12      ftgen     12, 0, 128, -7, 1, 128, 1        ; masses
gi14      ftgen     14, 0, 128, -7, 0, 128, 2        ; centering force
gi15      ftgen     15, 0, 128, -7, 1, 128, 1        ; damping
gi16      ftgen     16, 0, 128, -7, 0, 128, 0        ; init velocity
gi17      ftgen     17, 0, 128, -7, 0, 128, 128      ; trajectory

git51     ftgen     51, 0, 128, -7, 0, 64, 1, 64, 0  ; initial position
git52     ftgen     52, 0, 128, -7, 1, 128, 0        ; masses
git53     ftgen     53, 0, 128, -7, 0, 64, 100, 64, 0 ; stiffness
git54     ftgen     54, 0, 128, -7, 1, 128, 1        ; damping
git55     ftgen     55, 0, 128, -7, 0, 128, 0        ; initial velocity

          turnon    20
          instr     1999                             ; the end
          event_i   "e", 0, 12
          endin

          instr     1
kvol      =         0.737795                         ; controller 7, .1 to 1
kvol      port      kvol, .1

kflt      =         4.14961                          ; controller 9, 1 to 5
kflt      port      kflt, .06

kpan      =         0.496063                         ; controller 10, 1 to 0
kpan      port      kpan, .1

ifrq      cpstuni   p4, gipierce
iamp      =         10000*p5/127
kgate     madsr     .5, .3, .8618, 1
ipos      =         51
imass     =         52
istiff    =         53
idamp     =         54
ivel      =         55
kjit1     jitter    ifrq*0.02, 0.3, 4
kjit2     jitter    ifrq*0.03, 0.3, 7
asig1     scantable iamp*kgate, ifrq, ipos, imass, istiff, idamp, ivel
asig2     scantable iamp*kgate, ifrq+kjit1, 11, 12, 14, 15, 16
asig3     scantable iamp*kgate, ifrq+kjit2, 16, 15, 14, 12, 11
asig      =         asig1+asig2+asig3
asig      dcblock   asig
asig      =         asig * kvol
asig      butlp     asig, kflt*ifrq*5*kgate

asig      clip      asig, 1, 30000

aL        =         asig*sqrt(kpan)
aR        =         asig*sqrt(1-kpan)
ga1       =         ga1 + aL*.63
ga2       =         ga2 + aR*.63
          outs      aL/32768, aR/32768
          endin

          instr     20
          denorm    ga1, ga2
aLin      buthp     ga1, 111
aRin      buthp     ga2, 111
aL, aR    reverbsc  aLin, aRin, 0.850, 12000, sr, 0.5, 1
aL        clip      aL, 1, 30000
aR        clip      aR, 1, 30000
          outs      aL/32768, aR/32768
ga1       =         0
ga2       =         0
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
