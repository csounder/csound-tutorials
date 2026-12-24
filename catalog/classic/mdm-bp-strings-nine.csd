<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-bp-strings-nine.csd: Bohlen-Pierce: Nine Strings
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gipierce  ftgen     2, 0, 32, -2, 13, 3, 261.625565, 60, 1/1, 4825/4434, 5794/4893, 8989/6976, 11146/7949, 3691/2419, \
                      16310/9823, 1646/911, 7257/3691, 8680/4057, 19573/8407, 21451/8467, 25504/9251, 3

ga1       init      0
ga2       init      0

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

icps      cpstuni   p4, gipierce
iamp      =         .854*p5/127
kgate     madsr     .001, .03, .8618, 1

kjit1     jitter    1.0, 0.3, 0.9
kjit2     jitter    1.7, 0.4, 1.5
kjit3     jitter    1.6, 0.5, 0.7
kjit4     jitter    1.4, 0.3, 2.9
kjit5     jitter    1.5, 0.4, 0.6
kjit6     jitter    1.8, 0.5, 0.9
kjit7     jitter    1.3, 0.2, 3.7
kjit8     jitter    1.2, 0.3, 0.7

a1        pluck     iamp, icps, icps, 0, 1
a2        pluck     iamp, icps*1.01+kjit1, icps, 0, 1
a3        pluck     iamp, icps*.989+kjit2, icps, 0, 1
a4        pluck     iamp, icps*.993+kjit3, icps, 0, 1
a5        pluck     iamp, icps*1.02+kjit4, icps, 0, 1
a6        pluck     iamp, icps*1.01+kjit5, icps, 0, 1
a7        pluck     iamp, icps*.998+kjit6, icps, 0, 1
a8        pluck     iamp, icps*.987+kjit7, icps, 0, 1
a9        pluck     iamp, icps*1.04+kjit8, icps, 0, 1

amix      =         a1 + (a2*.78) + (a3*.67) + a4 + (a5*.79) + (a6*.83) + a7 + (a8 *.6) + (a9 * .57)

asig      dcblock   amix
asig      =         asig * kvol * kgate

asig      butlp     asig, limit:k(kflt*icps*8, 20, 18000)

asig      clip      asig, 1, 30000

aLeft     =         asig*sqrt(kpan)
aRight    =         asig*sqrt(1-kpan)

kFront    =         sqrt(kdepth)
kBack     =         sqrt(1-kdepth)

ga1       =         ga1 + aLeft*.83
ga2       =         ga2 + aRight*.83

          outs      aLeft, aRight
          endin

          instr     20
          denorm    ga1, ga2
aLin      buthp     ga1, 111
aRin      buthp     ga2, 111
aL, aR    reverbsc  aLin, aRin, 0.850, 12000, sr, 0.5, 1
aL        clip      aL, 1, 30000
aR        clip      aR, 1, 30000
          outs      aL, aR
ga1       =         0
ga2       =         0
          endin
</CsInstruments>
<CsScore>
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
