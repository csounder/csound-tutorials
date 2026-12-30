<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-ambillage-chords2.csd: Ambillage: Chords, Second Version
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          chn_a     "reverbsendl", 3
          chn_a     "reverbsendr", 3

          chn_a     "delaysend1", 3
          chn_a     "delaysend2", 3

          seed      0

gkBase    init      65.84065

gkGain    init      0.05
gkBase    init      1
gkLevel   init      0.5
gkMute    init      0

          instr     9, control

kk        init      0
kcnt      init      0
key       init      0

          if kk == 1 goto new
key, kPress sense
          if changed(kPress) != 1 goto ee
          if (kPress != 1) goto ee

new:

          if (key == 93) then       ; ascii 93 ']'
          if gkGain < 3 then
gkGain    *=        1.2
          endif
          kgoto ee
          endif
          if (key == 91) then       ; ascii 91 '['
gkGain    /=        1.2
          kgoto ee
          endif

          if (key == 117) then      ; ascii 117 'u' ;; transpose UP
          if gkBase < (10000) then
gkBase    *=        (16/15)
          endif
          kgoto ee
          endif
          if (key == 121) then      ; ascii 121 'y' ;; transpose DOWN
          if gkBase < (18) then
gkBase    /=        (16/15)
          endif
          kgoto ee
          endif

          if (key == 113) then      ; ascii 113 'q'
gkMute    =         (gkMute == 0) ? 1 : 0
          schedulek 41, 0, 8, 1, gkMute
kcnt      +=        1
          kgoto ee
          endif

          if (key == 122) then      ; ascii 122 'z'
kcnt      +=        1
          schedulek 41, 0, 8, 1, 1  ; gkMute
          schedulek "exit", 8.1, 0
          kgoto ee
          endif

          if (key == 120) then      ; ascii 120 'x'
kcnt      +=        1
          schedulek 1, 0, 5.0, 11, .1
          schedulek "exit", 5.01, 0
          kgoto ee
          endif

ee:

          endin

          instr     41, fader
; ; kLevel init 1
; ; p3 = duration of fade
; ; p4 = who to fade
; ; p5 = fade/unfade
kLevel    linseg    p5, p3, (p5 == 0) ? 1 : 0
kk        lastcycle
          if kk==1 then
kLevel    =         (p5 == 0) ? 1 : 0
          endif
          if p4==1 then
gkLevel   =         kLevel
; else
; gkLevelc = kLevel
          endif
          endin

          instr     99, exit
          event_i   "e", 0          ; exitnow
          endin

          instr     1
gktempo1  init      76
gktick1   metrobpm  gktempo1

gkschedrnd1 trandom   gktick1, 1, 5
; printks2 "trand: %i\n", int(gkschedrnd1)
          if (int(gkschedrnd1) == 1) then
gksched1  =         1
          else
gksched1  =         0
          endif
gkdurrnd1 trandom   gktick1, 3, 7
; printks2 "dur: %f\n", gkdurrnd1

          schedkwhen gksched1, 0, 1, 10, 0, 1+gkdurrnd1+9
          schedkwhen gksched1, 0, 1, 10, 0, 1+gkdurrnd1+9
          schedkwhen gksched1, 0, 1, 10, 0, 1+gkdurrnd1+9
          endin

          instr     10

giNotes[] fillarray 12, 12, 16, 16, 7, 19, 0, 9
gioffset[] fillarray 12, 0, 24
ioffind   random    0, 3
ioffind   =         int(ioffind)
ioffset   =         gioffset[ioffind]
iindex    random    0, 8
iindex    =         int(iindex)
knote     =         giNotes[iindex]
iamp      =         0.15
kcps      =         cpsmidinn(knote+24+ioffset)
kmodf     =         kcps*2

idur      random    5, 12
aenv      linseg    0, 0.3*idur, 1, 0.24*idur, 1, 0.26*idur, 0
aindx     linseg    0, 0.1, 1, 0.1*idur+rnd(0.2), 4, 0.44*idur, 2, 0.05*idur, 1
amod      oscili    aindx*kmodf, kmodf+rnd(1)*gkBase, -1, 0.25
acar      oscili    1, (kcps+amod)*i(gkBase)

kbreathcf rspline   2000, 7000, 0.1, 4

abreath   pinker
abreath   butterlp  abreath, kbreathcf
abreath   butterhp  abreath, 1000

aout      =         (acar+(abreath*rnd(0.34)))*iamp*aenv

aout      butterlp  aout, 7000+rnd(1000)

kpan      rspline   -1, 1, 0.5, 4
aL, aR    pan2      aout, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      aL*24, aR*24

          chnmix    aL*0.5, "delaysend1"
          chnmix    aR*0.6, "delaysend2"
          chnmix    aL*0.4, "reverbsendl"
          chnmix    aR*0.6, "reverbsendr"

          endin

          instr     2
gktempo2  init      77
gktick2   metrobpm  gktempo2

gkschedrnd2 trandom   gktick2, 1, 8
; printks2 "trand: %i\n", int(gkschedrnd2)
          if (int(gkschedrnd2) == 1) then
gksched2  =         1
          else
gksched2  =         0
          endif
gkdurrnd2 trandom   gktick2, 4, 11
; printks2 "dur: %f\n", gkdurrnd2

          schedkwhen gksched2, 0, 1, 20, 0, gkdurrnd2+7
          schedkwhen gksched2, 0, 1, 20, 0, gkdurrnd2+9
          schedkwhen gksched2, 0, 1, 20, 0, gkdurrnd2+11
          endin

          instr     20

giNotes[] fillarray 12, 14, 0, 0, 12, 7, 0, 22
gioffset[] fillarray -12, 0, 12

ioffind   random    0, 3
ioffind   =         int(ioffind)
ioffset   =         gioffset[ioffind]
iindex    random    0, 8
iindex    =         int(iindex)
knote     =         giNotes[iindex]
iamp      =         0.15

kcps      =         cpsmidinn(knote+36+ioffset)
kmodf     =         kcps

idur      random    4, 12
aenv      linseg    0, 0.3*idur, 1, 0.24*idur, .6, 0.26*idur, 0
aindx     linseg    0, 0.1, 4, 0.1*idur+rnd(0.2), 6, 0.44*idur, 2, 0.05*idur, 2
amod      oscili    aindx*kmodf, kmodf+rnd(1)*gkBase, -1, 0.25
acar      oscili    1, (kcps+amod)*i(gkBase)

kbreathcf rspline   3000, 6000, 0.1, 4

abreath   pinker
abreath   butterlp  abreath, kbreathcf
abreath   butterhp  abreath, 1000

aout      =         (acar+(abreath*rnd(1.01)))*iamp*aenv

aout      butterlp  aout, 7000+rnd(1000)

kpan      rspline   -1, 1, 0.5, 4
aL, aR    pan2      aout, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      aL*24, aR*24

          chnmix    aL*0.4, "delaysend1"
          chnmix    aR*0.4, "delaysend2"
          chnmix    aL*0.4, "reverbsendl"
          chnmix    aR*0.4, "reverbsendr"

          endin

          instr     3
gktempo3  init      70
gktick3   metrobpm  gktempo3

gkschedrnd3 trandom   gktick3, 1, 4
; printks2 "trand: %i\n", int(gkschedrnd3)
          if (int(gkschedrnd3) == 1) then
gksched3  =         1
          else
gksched3  =         0
          endif
gkdurrnd3 trandom   gktick3, 4, 11
; printks2 "dur: %f\n", gkdurrnd3

          schedkwhen gksched3, 0, 1, 30, 0, gkdurrnd3+4
          schedkwhen gksched3, 0, 1, 30, 0, gkdurrnd3+6
          schedkwhen gksched3, 0, 1, 30, 0, gkdurrnd3+9
          endin

          instr     30
giNotes[] fillarray 12, 7, 0, 14, 22, 18, 24, 20
gioffset[] fillarray -12, 0, 12

ioffind   random    0, 3
ioffind   =         int(ioffind)
ioffset   =         gioffset[ioffind]
iindex    random    0, 8
iindex    =         int(iindex)
knote     =         giNotes[iindex]
iamp      =         0.15

kcps      =         cpsmidinn(knote+48+ioffset)
kmodf     =         kcps*.5

idur      random    3, 13
aenv      linseg    0, 0.3*idur, 1, 0.24*idur, 1, 0.26*idur, 0
aindx     linseg    0, 0.1, 7, 0.1*idur+rnd(0.2), 2, 0.44*idur, 9, 0.05*idur, 2
amod      oscili    aindx*kmodf, kmodf*gkBase, -1, 0.25
acar      oscili    1, (kcps+amod)*i(gkBase)

kbreathcf rspline   1000, 8000, 0.1, 4

abreath   pinker
abreath   butterlp  abreath, kbreathcf
abreath   butterhp  abreath, 1000

aout      =         (acar+(abreath*rnd(0.4)))*iamp*aenv

aout      butterlp  aout, 7000+rnd(1000)

kpan      rspline   -1, 1, 0.5, 4
aL, aR    pan2      aout, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      aL*24, aR*24

          chnmix    aL*0.5, "delaysend1"
          chnmix    aR*0.6, "delaysend2"
          chnmix    aL*0.4, "reverbsendl"
          chnmix    aR*0.5, "reverbsendr"

          endin

          instr     4
gktempo4  init      90
gktick4   metrobpm  gktempo4

gkschedrnd4 trandom   gktick4, 1, 3
; printks2 "trand: %i\n", int(gkschedrnd4)
          if (int(gkschedrnd4) == 1) then
gksched4  =         1
          else
gksched4  =         0
          endif
gkdurrnd4 trandom   gktick4, 2, 5
; printks2 "dur: %f\n", gkdurrnd4

          schedkwhen gksched4, 0, 1, 40, 0, gkdurrnd4+3
          schedkwhen gksched4, 0, 1, 40, 0, gkdurrnd4+5
          schedkwhen gksched4, 0, 1, 40, 0, gkdurrnd4+8
          endin

          instr     40
giNotes[] fillarray 0, 4, 0, 7, 0, 5, 0, 9
gioffset[] fillarray 12, 24, 0

ioffind   random    0, 3
ioffind   =         int(ioffind)
ioffset   =         gioffset[ioffind]
iindex    random    0, 8
iindex    =         int(iindex)
knote     =         giNotes[iindex]
iamp      =         0.15

kcps      =         cpsmidinn(knote+36+(rnd(12))+ioffset)
kmodf     =         kcps*2.02

idur      =         p3

aenv      linseg    0, 0.3*idur, 1, 0.24*idur, 1, 0.26*idur, 0
aindx     linseg    0, 0.1, 2, 0.1*idur+rnd(0.2), 5, 0.44*idur, 1, 0.05*idur, 2
amod      oscili    aindx*kmodf, kmodf*gkBase, -1, 0.25
acar      oscili    1, (kcps+amod)*i(gkBase)

kbreathcf rspline   1000, 8000, 0.1, 4

abreath   pinker
abreath   butterlp  abreath, kbreathcf
abreath   butterhp  abreath, 1000

aout      =         (acar+(abreath*rnd(0.4)))*iamp*aenv

aout      butterlp  aout, 7000+rnd(1000)

kpan      rspline   -1, 1, 0.5, 4
aL, aR    pan2      aout, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      aL*24, aR*24

          chnmix    aL*0.5, "delaysend1"
          chnmix    aR*0.6, "delaysend2"
          chnmix    aL*0.5, "reverbsendl"
          chnmix    aR*0.4, "reverbsendr"

          endin

          instr     5
gktempo5  init      60
gktick5   metrobpm  gktempo5

gkschedrnd5 trandom   gktick5, 1, 3
          if (int(gkschedrnd5) == 1) then
gksched5  =         1
          else
gksched5  =         0
          endif
gkdurrnd5 trandom   gktick5, .05, .1

          schedkwhen gksched5, 0, 1, 50, 0, gkdurrnd5

          endin

          instr     50
giNotes[] fillarray 10, 17, 20, 27, 30, 24, 11, 34
gioffset[] fillarray 12, 0, -12

ioffind   random    0, 3
ioffind   =         int(ioffind)
ioffset   =         gioffset[ioffind]
iindex    random    0, 8
iindex    =         int(iindex)
knote     =         giNotes[iindex]
iamp      =         0.15

kcps      =         cpsmidinn(knote+72+ioffset)
kmodf     =         kcps*rnd(20)

idur      random    .01, .25

aenv      linseg    0, 0.3*idur, 1, 0.24*idur, 1, 0.26*idur, 0
aindx     linseg    0, 0.1, 8, 0.1*idur+rnd(0.2), 2, 0.44*idur, 1, 0.05*idur, 2
amod      oscili    aindx*kmodf, kmodf+rnd(1), -1, 0.25
acar      oscili    1, (kcps+amod)*i(gkBase)

kbreathcf rspline   1000, 8000, 0.1, 4

abreath   pinker
abreath   butterlp  abreath, kbreathcf
abreath   butterhp  abreath, 1000

aout      =         (acar+(abreath*rnd(0.74)))*iamp*aenv

aout      butterlp  aout, 7000+rnd(1000)

kpan      rspline   -1, 1, 0.5, 4
aL, aR    pan2      aout, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      aL*24, aR*24

          chnmix    aL*0.6, "delaysend1"
          chnmix    aR*0.6, "delaysend2"
          chnmix    aL*0.5, "reverbsendl"
          chnmix    aR*0.5, "reverbsendr"
          endin

          instr     6
gktempo6  init      70
gktick6   metrobpm  gktempo6

gkschedrnd6 trandom   gktick6, 1, 3
          if (int(gkschedrnd6) == 1) then
gksched6  =         1
          else
gksched6  =         0
          endif
gkdurrnd6 trandom   gktick6, .01, .04

          schedkwhen gksched6, 0, 1, 60, 0, gkdurrnd6

          endin

          instr     60
giNotes[] fillarray 10, 17, 20, 27, 30, 24, 11, 36
gioffset[] fillarray 12, 0, 24

ioffind   random    0, 3
ioffind   =         int(ioffind)
ioffset   =         gioffset[ioffind]
iindex    random    0, 8
iindex    =         int(iindex)
knote     =         giNotes[iindex]
iamp      =         0.15

kcps      =         cpsmidinn(knote+48+ioffset)
kmodf     =         kcps*rnd(21)

idur      random    .01, .2

aenv      linseg    0, 0.3*idur, 1, 0.24*idur, 1, 0.26*idur, 0
aindx     linseg    0, 0.1, 8, 0.1*idur+rnd(0.2), 2, 0.44*idur, 10, 0.05*idur, 2
amod      oscili    aindx*kmodf, (kmodf+rnd(10))*i(gkBase), -1, 0.25
acar      oscili    1, (kcps+amod)*i(gkBase)

kbreathcf rspline   1000, 8000, 0.1, 4

abreath   pinker
abreath   butterlp  abreath, kbreathcf
abreath   butterhp  abreath, 1000

aout      =         (acar+(abreath*rnd(0.74)))*iamp*aenv

aout      butterlp  aout, 7000+rnd(1000)

kpan      rspline   -1, 1, 0.5, 4
aL, aR    pan2      aout, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      aL*24, aR*24

          chnmix    aL*0.5, "delaysend1"
          chnmix    aR*0.5, "delaysend2"
          chnmix    aL*0.4, "reverbsendl"
          chnmix    aR*0.4, "reverbsendr"
          endin

          instr     70
adel      chnget    "delaysend1"
khpf      init      300
klpf      init      8000
klpfmod1  lfo       1000, 4
klpfmod2  lfo       1000, 5
kfb       randi     .5, 2
irates[]  fillarray 1, 2, 4, 8, 16, 32, 64, 128, 256, 512
kdelayrate =         8
afb       init      0
adel      butterhp  adel, khpf
kdelay    =         ((gkdurrnd5*irates[kdelayrate]))*4*100

adelayl   vdelay    adel+afb, kdelay, 500
adelayr   vdelay    adel+afb, kdelay*0.75, 500

adelayl   butterlp  adelayl, klpf+klpfmod1
adelayr   butterlp  adelayr, klpf+klpfmod2
afb       =         ((adelayl + adelayr)*0.5) * kfb

aoutl, aoutr freeverb  adelayl, adelayr, 0.64, 0.3

al        ntrpol    adelayl, aoutl, 0.5
ar        ntrpol    adelayr, aoutr, 0.5

          outs      al*24, ar*24

          chnclear  "delaysend1"
          endin

          instr     80
adel      chnget    "delaysend2"
khpf      init      300
klpf      init      8000
klpfmod1  lfo       1000, 4
klpfmod2  lfo       1000, 5
kfb       randi     .5, 2
irates[]  fillarray 1, 2, 4, 8, 16, 32, 64, 128, 256, 512
kdelayrate =         8
afb       init      0
adel      butterhp  adel, khpf
kdelay    =         ((gkdurrnd5*irates[kdelayrate]))*4*100

adelayl   vdelay    adel+afb, kdelay, 500
adelayr   vdelay    adel+afb, kdelay*0.75, 500

adelayl   butterlp  adelayl, klpf+klpfmod1
adelayr   butterlp  adelayr, klpf+klpfmod2
afb       =         ((adelayl + adelayr)*0.5) * kfb

aoutl, aoutr freeverb  adelayl, adelayr, 0.64, 0.3

al        ntrpol    adelayl, aoutl, 0.5
ar        ntrpol    adelayr, aoutr, 0.5

          outs      al*24, ar*24

          chnclear  "delaysend2"
          endin

          instr     90

arevl     chnget    "reverbsendl"
arevr     chnget    "reverbsendr"
kfb       init      0.98
kcf       init      8000
al, ar    reverbsc  arevl, arevr, kfb, kcf
          outs      al*24, ar*24
          chnclear  "reverbsendl"
          chnclear  "reverbsendr"

          endin
</CsInstruments>
<CsScore>
i 1         0  222
i 2         6  222
i 5         10 3
i 3         14 200
i 6         18 6
i 4         21 200
i 5         30 12
i 6         48 20
i 70        00 222
i 80        00 222
i 90        00 222
i "control" 00 222
</CsScore>
</CsoundSynthesizer>
