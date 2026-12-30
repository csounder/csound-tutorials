<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-ambillage-pad.csd: Ambillage: Voices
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

gkGain    init      0.1
gkBase    init      1
gkLevel   init      1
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
          schedulek 41, 0, 1, 1, 1  ; gkMute
          schedulek 50, 0, 1, 1, 1
          schedulek 60, 0, 1, 1, 1
          schedulek "exit", 8.1, 0
          kgoto ee
          endif

          if (key == 120) then      ; ascii 120 'x'
kcnt      +=        1
          schedulek 1, 0, 3.0, 11, .1
          schedulek "exit", 3.01, 0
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
          endif
          endin

          instr     99, exit
          event_i   "e", 0          ; exitnow
          endin

          instr     5
gktempo5  init      156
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
iamp      =         0.25

kcps      =         cpsmidinn(knote+72+ioffset)
kmodf     =         kcps*rnd(20)

idur      =         p3

aenv      linseg    0, 0.3*idur, 1, 0.24*idur, 1, 0.26*idur, 0
aindx     linseg    0, 0.1, 8, 0.1*idur+rnd(0.2), 2, 0.44*idur, 1, 0.05*idur, 2
amod      oscili    aindx*kmodf, kmodf+rnd(1), -1, 0.25
acar      oscili    1, (kcps+amod)*gkBase

kbreathcf rspline   1000, 8000, 0.1, 4

abreath   pinker
abreath   butterlp  abreath, kbreathcf
abreath   butterhp  abreath, 1000

aout      =         (acar+(abreath*rnd(0.74)))*iamp*aenv

aout      butterlp  aout, 7000+rnd(1000)

kpan      rspline   -1, 1, 0.5, 4
al, ar    pan2      aout, kpan

al        =         al*gkGain*gkLevel
ar        =         ar*gkGain*gkLevel

          outs      (al*.2)*30, (ar*.2)*30

          chnmix    (al+ar)*0.65, "delaysend1"
          chnmix    al*0.22, "reverbsendl"
          chnmix    ar*0.22, "reverbsendr"

          endin

          instr     6
gktempo6  init      122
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
giNotes[] fillarray 10, 17, 20, 27, 30, 24, 11, 34
gioffset[] fillarray 12, 0, 24

ioffind   random    0, 3
ioffind   =         int(ioffind)
ioffset   =         gioffset[ioffind]
iindex    random    0, 8
iindex    =         int(iindex)
knote     =         giNotes[iindex]
iamp      =         0.2

kcps      =         cpsmidinn(knote+48+ioffset)
kmodf     =         kcps*rnd(10)

idur      =         p3

aenv      linseg    0, 0.3*idur, 1, 0.24*idur, 1, 0.26*idur, 0
aindx     linseg    0, 0.1, 8, 0.1*idur+rnd(0.2), 2, 0.44*idur, 1, 0.05*idur, 2
amod      oscili    aindx*kmodf, kmodf+rnd(10), -1, 0.25
acar      oscili    1, (kcps+amod)*gkBase

kbreathcf rspline   1000, 8000, 0.1, 4

abreath   pinker
abreath   butterlp  abreath, kbreathcf
abreath   butterhp  abreath, 1000

aout      =         (acar+(abreath*rnd(0.74)))*iamp*aenv

aout      butterlp  aout, 7000+rnd(1000)

kpan      rspline   -1, 1, 0.5, 4
al, ar    pan2      aout, kpan

al        =         al*gkGain*gkLevel
ar        =         ar*gkGain*gkLevel

          outs      (al*.2)*30, (ar*.2)*30

          chnmix    (al+ar)*0.15, "delaysend2"
          chnmix    al*0.22, "reverbsendl"
          chnmix    ar*0.22, "reverbsendr"
          endin

          instr     111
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

aoutl, aoutr freeverb  adelayl, adelayr, 0.4, 0.3

al        ntrpol    adelayl, aoutl, 0.5
ar        ntrpol    adelayr, aoutr, 0.5

          outs      (al*0.2)*30, (ar*0.2)*30

          chnclear  "delaysend1"
          endin

          instr     112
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

aoutl, aoutr freeverb  adelayl, adelayr, 0.4, 0.3

al        ntrpol    adelayl, aoutl, 0.5
ar        ntrpol    adelayr, aoutr, 0.5

          outs      (al*0.6)*30, (ar*0.6)*30

          chnclear  "delaysend2"
          endin

          instr     200
arevl     chnget    "reverbsendl"
arevr     chnget    "reverbsendr"
kfb       init      0.83
kcf       init      12000
arevl     butterhp  arevl, 300
arevr     butterhp  arevr, 300
al, ar    reverbsc  arevl, arevr, kfb, kcf
          outs      (al*0.5)*30, (ar*0.5)*30
          chnclear  "reverbsendl"
          chnclear  "reverbsendr"
          endin
</CsInstruments>
<CsScore>
i 5         00 08
i 6         13 10
i 5         27 20
i 6         56 06
i 111       00 100
i 112       00 100
i 200       00 100
i "control" 00 100
</CsScore>
</CsoundSynthesizer>
