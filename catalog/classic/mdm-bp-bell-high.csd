<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-bp-bell-high.csd: Bohlen-Pierce: High Bell
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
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

ipch      cpstuni   p4, gipierce
ifm       =         p4
iveloc    =         .8*p5/127
kgate     linenr    iveloc, 0, 2, .01

ia        =         1
isqa      =         sqrt(ia)

          goto r1

          if ifm > 60 && ifm < 66 igoto r1
          if ifm > 66 && ifm < 72 igoto r2
          if ifm > 72 && ifm < 78 igoto r3
          if ifm > 78 && ifm < 84 igoto r4
          if ifm > 54 && ifm < 60 igoto r5
          if ifm > 48 && ifm < 54 igoto r6
          if ifm > 84 && ifm < 96 igoto r7

r1:
ifmt1     =         175
ia1       =         .40
i1        =         0.1
ifmt2     =         350
ia2       =         .800
i2        =         0.5
ifmt3     =         2800
ia3       =         .150
i3        =         1.6
          igoto numcrunch
r2:
ifmt1     =         262
ia1       =         .400
i1        =         0.1
ifmt2     =         524
ia2       =         .800
i2        =         0.1
ifmt3     =         2700
ia3       =         .150
i3        =         1.6
          igoto numcrunch
r3:
ifmt1     =         392
ia1       =         .800
i1        =         0.1
ifmt2     =         784
ia2       =         .400
i2        =         0.1
ifmt3     =         2500
ia3       =         .150
i3        =         1.6
          igoto numcrunch
r4:
ifmt1     =         523
ia1       =         .800
i1        =         0.1
ifmt2     =         950
ia2       =         .200
i2        =         0.1
ifmt3     =         2450
ia3       =         .150
i3        =         1.6
          igoto numcrunch
r5:
ifmt1     =         784
ia1       =         .800
i1        =         0.0
ifmt2     =         1568
ia2       =         .100
i2        =         0.0
ifmt3     =         2400
ia3       =         .150
i3        =         1.6
          igoto numcrunch
r6:
ifmt1     =         1046
ia1       =         .800
i1        =         0.0
ifmt2     =         2092
ia2       =         .100
i2        =         0.0
ifmt3     =         2350
ia3       =         .100
i3        =         1.5
          igoto numcrunch
r7:
ifmt1     =         1568
ia1       =         .800
i1        =         0.0
ifmt2     =         3136
ia2       =         .000
i2        =         0.0
ifmt3     =         4500
ia3       =         .100
i3        =         1.0
numcrunch:
inj       =         ifmt1 / ipch
ifc1      =         ( inj - int(inj) > .5 ? int(inj + 1) : int( inj))
inj       =         ifmt2 / ipch
ifc2      =         ( inj - int(inj) > .5 ? int(inj + 1) : int( inj))
inj       =         ifmt3 / ipch
ifc3      =         ( inj - int(inj) > .5 ? int(inj + 1) : int( inj))
itf       =         6.28
iamp      =         3.63
am        oscil     1, itf * ipch, 1
a1        oscil     iamp * ia1, itf * ifc1 + ipch * am * i1, 1
a2        oscil     iamp * ia2, itf * ifc2 + ipch * am * i2, 1
a3        oscil     iamp * ia3, itf * ifc3 + ipch * am * i3, 1
a1        =         a1 * isqa
a2        =         a2 * ia * isqa
a3        =         a3 * ia * ia
asig      =         (a1 + a2 + a3)*kgate * kvol
asig      buthp     asig, 500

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
f 100 0 128 7 0 128 1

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
