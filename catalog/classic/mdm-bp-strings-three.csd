<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-bp-strings-three.csd: Bohlen-Pierce: Three Strings
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gipierce  ftgen     2, 0, 32, -2, 13, 3, 261.625565, 60, 1/1, 4825/4434, 5794/4893, 8989/6976, 11146/7949, 3691/2419, \
                      16310/9823, 1646/911, 7257/3691, 8680/4057, 19573/8407, 21451/8467, 25504/9251, 3/1

          turnon    20

ga1       init      0
ga2       init      0
          instr     1999      ; the end
          event_i   "e", 0, 40
          endin

          instr     1
kvol      =         0.866142  ; controller 7, 0 to 1
kvol      port      kvol, .1

kflt      =         3.01575   ; controller 9, 1 to 5
kflt      port      kflt, .06

kpan      =         0.496063  ; controller 10, 1 to 0
kpan      port      kpan, .1

kdepth    =         0.496063  ; controller 11, 1 to 0
kdepth    port      kdepth, .1

kres      =         699.606   ; controller 13, 50 to 800
kres      port      kres, .1

kres2     =         1349.21   ; controller 14, 50 to 800
kres2     port      kres2, .1

icps      cpstuni   p4, gipierce
iamp      =         10000*p5/127
kgate     madsr     .005, .03, .8618, 1

kmod1     lfo       1, 5, 0
kmod2     lfo       1.1, 4, 1
kmod3     lfo       1.3, 6, 1

asig1     pluck     iamp*.6, icps+kmod1, icps, 0, 1
asig2     pluck     iamp, icps+kmod2, icps, 1, 1
asig3     pluck     iamp, icps+kmod3, icps, 3, 1

asig      =         asig1 + asig2 + asig3

asig      dcblock   asig * kgate

af1       butbp     asig, 5000+kres, 80
af2       butbp     asig, 2000+kres2, 240
af3       butbp     asig, 8000, 800
af4       butbp     asig, 261.625, 100

amix      =         (af1+af2+af3+af4) * kvol

asig      clip      (asig*.7)+amix, 1, 22000

aLeft     =         asig*sqrt(kpan)
aRight    =         asig*sqrt(1-kpan)

kFront    =         sqrt(kdepth)
kBack     =         sqrt(1-kdepth)

ga1       =         ga1 + aLeft*.43
ga2       =         ga2 + aRight*.43

          outs      (aLeft * kFront + aLeft * kBack)/99297, (aRight * kFront + aRight * kBack)/99297
          endin

          instr     20
          denorm    ga1, ga2
aLin      buthp     ga1, 111
aRin      buthp     ga2, 111
aL, aR    reverbsc  aLin, aRin, 0.850, 12000, sr, 0.5, 1
aL        clip      aL, 1, 30000
aR        clip      aR, 1, 30000
          outs      (aL + aL)/99297, (aR + aR)/99297
ga1       =         0
ga2       =         0
          endin
</CsInstruments>
<CsScore>
i 1999 0 40  ; stops after 40 seconds
f 1 0 8192 10 1
f 3 0 8192 10 1 0 .5 0 .2 0 .1 0 .05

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
