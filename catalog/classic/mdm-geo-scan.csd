<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-geo-scan.csd: Scanned Geometry
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          turnon    33

ga1       init      0
ga2       init      0

gisin     ftgen     1, 0, 16384, 10, 1

gi21      ftgen     21, 0, 128, 10, 1                    ; Initial Condition/State
gi22      ftgen     22, 0, 128, -7, .5, 128, 1           ; Initial Masses
gi23      ftgen     23, 0, 16384, -23, "3pierceTorus-128x8" ; Spring matrix
gi24      ftgen     24, 0, 128, -7, 0, 64, .3, 64, 0     ; Centering Force
gi25      ftgen     25, 0, 128, -7, .5, 128, .1          ; Damping
gi26      ftgen     26, 0, 128, -7, .1, 128, .3          ; Initial Velocity
gi27      ftgen     27, 0, 128, -7, 0, 128, 128          ; Trajectory

; Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gipierce  ftgen     999, 0, 32, -2, 13, 3, 261.625565, 61, 1/1, 4825/4434, 5794/4893, 8989/6976, 11146/7949, \
                      3691/2419, 16310/9823, 1646/911, 7257/3691, 8680/4057, 19573/8407, 21451/8467, 25504/9251, 3/1

gi2       sfload    "sf_GMbank.sf2"
; sfilist  gi2 ; un-comment: to print out all patches in console
; sfplist  gi2
          sfpassign 0, gi2
          instr     1999                                 ; the end
          event_i   "e", 0, 75
          endin

          instr     2                                    ; NOTE TRIGGERING INSTRUMENT

ifrq      cpstuni   p4, gipierce
iamp      =         17000*p5/127
igain     =         2*p5/127
ifm       =         p4
iveloc    =         .8*p5/127
ivel      =         p5

aL25, aR25 subinstr  25, ifrq, iamp                      ; CALL SOUND GENERATING INSTRUMENT AS A SUB-INSTRUMENT
aL26, aR26 subinstr  26, ifrq, igain, ivel               ; CALL SOUND GENERATING
aL27, aR27 subinstr  27, ifrq, iamp, ifm, iveloc

          outs      (aL25 + aL26 + aL27 + aL25)/32768, (aR25 + aR26 + aR27 + aR26)/32768

          endin

          instr     8                                    ; NOTE TRIGGERING INSTRUMENT

ifrq      cpstuni   p4, gipierce
igain     =         2*p5/127
iamp      =         20000*p5/127
ivel      =         p5

aL21, aR21 subinstr  21, ifrq, igain, ivel               ; CALL SOUND GENERATING
aL22, aR22 subinstr  22, ifrq, igain, ivel               ; CALL SOUND GENERATING
aL23, aR23 subinstr  23, ifrq, igain, ivel               ; CALL SOUND GENERATING
aL24, aR24 subinstr  24, ifrq, igain, ivel               ; CALL SOUND GENERATING

          outs      (aL21 + aL22 + aL23 + aL21 + aL22 + aL24)/32768, (aR21 + aR22 + aR23 + aR21 + aR22 + aR24)/32768

          endin

          instr     21
ifreq     =         p4
iamp      =         p5
ivel      =         p6

ipres     init      0                                    ; set total number of presets contained in file as maximum value
ipres     =         86                                   ; controller 8, 0 to 127

kvol      =         0.708661                             ; controller 7, 0 to 1
kvol      port      kvol, .1

kpan      =         0.496063                             ; controller 10, 1 to 0
kpan      port      kpan, .1

kamp      linsegr   1, 1, 1, 1, 0

a1, a2    sfplay    ivel, 1, kamp*iamp, ifreq/16, 45, 0  ; int(ipres), 0
asig      =         (a1 + a2) * kvol
asig      clip      asig, 1, 28000

aL21      =         asig*sqrt(kpan)
aR21      =         asig*sqrt(1-kpan)
          outch     17, aL21/32768, 18, aR21/32768       ; SEND AUDIO BACK TO INSTR 8
          vincr     ga1, aL21 *.24
          vincr     ga2, aR21 *.24

          endin

          instr     22
ifreq     =         p4
iamp      =         p5
ivel      =         p6

ipres     init      0                                    ; set total number of presets contained in file as maximum value
ipres     =         86                                   ; controller 8, 0 to 127

kvol      =         0.708661                             ; controller 7, 0 to 1
kvol      port      kvol, .1

kpan      =         0.496063                             ; controller 10, 1 to 0
kpan      port      kpan, .1

kamp      linsegr   1, 1, 1, 1, 0

a1, a2    sfplay    ivel, 1, kamp*iamp, ifreq/16, 108, 0 ; int(ipres), 0
asig      =         (a1 + a2) * kvol
asig      clip      asig, 1, 28000

aL22      =         asig*sqrt(kpan)
aR22      =         asig*sqrt(1-kpan)
          outch     19, aL22/32768, 20, aR22/32768       ; SEND AUDIO BACK TO INSTR 8
          vincr     ga1, aL22 *.24
          vincr     ga2, aR22 *.24

          endin

          instr     23
ifreq     =         p4
iamp      =         p5
ivel      =         p6

ipres     init      0                                    ; set total number of presets contained in file as maximum value
ipres     =         86                                   ; controller 8, 0 to 127

kvol      =         0.708661                             ; controller 7, 0 to 1
kvol      port      kvol, .1

kpan      =         0.496063                             ; controller 10, 1 to 0
kpan      port      kpan, .1

kamp      linsegr   1, 1, 1, 1, 0

a1, a2    sfplay    ivel, 1, kamp*iamp, ifreq/16, 28, 0  ; int(ipres), 0
asig      =         (a1 + a2) * kvol
asig      clip      asig, 1, 28000

aL23      =         asig*sqrt(kpan)
aR23      =         asig*sqrt(1-kpan)
          outch     21, aL23/32768, 22, aR23/32768       ; SEND AUDIO BACK TO INSTR 8
          vincr     ga1, aL23 *.24
          vincr     ga2, aR23 *.24

          endin

          instr     24
ifreq     =         p4
iamp      =         p5
ivel      =         p6

ipres     init      0                                    ; set total number of presets contained in file as maximum value
ipres     =         86                                   ; controller 8, 0 to 127

kvol      =         0.708661                             ; controller 7, 0 to 1
kvol      port      kvol, .1

kpan      =         0.496063                             ; controller 10, 1 to 0
kpan      port      kpan, .1

kamp      linsegr   1, 1, 1, 1, 0

a1, a2    sfplay    ivel, 1, kamp*iamp, ifreq/16, 12, 0  ; int(ipres), 0
asig      =         (a1 + a2) * kvol
asig      clip      asig, 1, 28000

aL24      =         asig*sqrt(kpan)
aR24      =         asig*sqrt(1-kpan)
          outch     23, aL24/32768, 24, aR24/32768       ; SEND AUDIO BACK TO INSTR 8
          vincr     ga1, aL24 *.24
          vincr     ga2, aR24 *.24

          endin

          instr     25

kvol      =         0.708661                             ; controller 7, 0 to 1
kvol      port      kvol, .1

kpan      =         0.496063                             ; controller 6, 1 to 0
kpan      port      kpan, .1

kidx      =         7.09449                              ; controller 8, 1 to 10
kidx      port      kidx, .2

icps      =         p4
iamp      =         p5

kgate     mxadsr    .002, .02, .69, .82

kc1       =         8
kc2       =         3
kvdepth   =         0.005
kvrate    =         6
ifn1      =         1
ifn2      =         1
ifn3      =         1
ifn4      =         1
ivfn      =         1

asig      fmwurlie  iamp, icps, kc1, kc2, kvdepth, kvrate, ifn1, ifn2, ifn3, ifn4, ivfn

asig      =         asig * kvol * kgate

asig      clip      asig, 1, 28000
aL25      =         asig*sqrt(kpan)
aR25      =         asig*sqrt(1-kpan)

          outch     25, aL25/32768, 26, aR25/32768       ; SEND AUDIO BACK TO INSTR 8

          vincr     ga1, aL25*.34
          vincr     ga2, aR25*.34
          endin

          instr     26
ifreq     =         p4
iamp      =         p5
ivel      =         p6

ipres     init      0                                    ; set total number of presets contained in file as maximum value
ipres     =         86                                   ; controller 8, 0 to 127

kvol      =         0.708661                             ; controller 7, 0 to 1
kvol      port      kvol, .1

kpan      =         0.496063                             ; controller 10, 1 to 0
kpan      port      kpan, .1

kamp      linsegr   1, 1, 1, 1, 0

a1, a2    sfplay    ivel, 1, kamp*iamp, ifreq/16, 10, 0  ; int(ipres), 0
asig      =         (a1 + a2) * kvol
asig      clip      asig, 1, 28000

aL26      =         asig*sqrt(kpan)
aR26      =         asig*sqrt(1-kpan)
          outch     27, aL26/32768, 27, aR26/32768       ; SEND AUDIO BACK TO INSTR 8
          vincr     ga1, aL26 *.24
          vincr     ga2, aR26 *.24

          endin

          instr     27

kvol      =         0.708661                             ; controller 7, 0 to 1
kvol      port      kvol, .1

kpan      =         0.496063                             ; controller 6, 1 to 0
kpan      port      kpan, .1

ipch      =         p4
ifm       =         p6
iveloc    =         p7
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
iamp      =         17000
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
aL27      =         asig*sqrt(kpan)
aR27      =         asig*sqrt(1-kpan)

          outch     29, aL27/32768, 30, aR27/32768

          vincr     ga1, aL27*.44
          vincr     ga2, aR27*.44
          endin

          instr     33
          denorm    ga1, ga2
aLin      buthp     ga1, 111
aRin      buthp     ga2, 111
aL, aR    reverbsc  aLin, aRin, 0.850, 12000, sr, 0.5, 1
aL        clip      aL, 1, 30000
aR        clip      aR, 1, 30000
          outs      (aL + aR)/32768, (aR + aL)/32768
          clear     ga1, ga2
          endin
</CsInstruments>
<CsScore>
i 1999 0 75  ; stops after 75 seconds
f 100 0 128 7 0 128 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.66 48 100
i 2 0.6 0.66 55 80
i 2 1.2 0.66 60 90
i 2 1.8 0.66 63 85
i 2 2.4 0.66 67 95
i 2 3   0.66 72 110
i 2 3.6 0.66 70 90
i 2 4.2 1.32 67 80
i 2 5.4 3    48 85
i 2 5.4 3    60 85
i 2 5.4 3    63 85
i 2 5.4 3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 8 8.8  0.66 48 100
i 8 9.4  0.66 55 80
i 8 10   0.66 60 90
i 8 10.6 0.66 63 85
i 8 11.2 0.66 67 95
i 8 11.8 0.66 72 110
i 8 12.4 0.66 70 90
i 8 13   1.32 67 80
i 8 14.2 3    48 85
i 8 14.2 3    60 85
i 8 14.2 3    63 85
i 8 14.2 3    67 85
</CsScore>
</CsoundSynthesizer>
