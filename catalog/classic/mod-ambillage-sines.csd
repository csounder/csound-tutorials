<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-ambillage-sines.csd: Ambillage: Cloud of Sines
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Inspired by and Modeled on Joaquim Heintz's SineCloud

          chn_a     "reverbsend", 3
          chn_a     "delaysend", 3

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

          instr     Schedule
gktempo   =         p4
gktick    metrobpm  gktempo

gkschedrnd trandom   gktick, 1, 5
          if (int(gkschedrnd) == 1) then
gksched   =         1
          else
gksched   =         0
          endif
gkdurrnd  trandom   gktick, .1, .5

          schedkwhen gksched, 0, 1, "Cloud", 0, gkdurrnd

          endin

          instr     Cloud

iMinDens  random    0.1, 1
iMaxDens  random    1, 5
iMinNotes[] fillarray 60, 62, 64, 65, 67, 60, 69, 71
iMinIndex random    0, 8
iMinIndex =         int(iMinIndex)
iMinPitch =         iMinNotes[iMinIndex]
iMidNotes[] fillarray 60, 69, 70, 68, 65, 66, 64, 63
iMidIndex random    0, 8
iMidIndex =         int(iMidIndex)
iMidPitch =         iMidNotes[iMidIndex]
iMaxNotes[] fillarray 60, 72, 74, 76, 77, 80, 82, 84
iMaxIndex random    0, 8
iMaxIndex =         int(iMaxIndex)
iMaxPitch =         iMaxNotes[iMaxIndex]
iMinVolDb random    40, 60
iMaxVolDb random    20, 10
iMinDur   random    0.1, 0.5
iMaxDur   random    0.5, 4

iFirstDens =         (iMinDens+iMaxDens) / 2
kDensity  init      iFirstDens

kNextEvent metro     kDensity
          if kNextEvent == 1 then
; kPitch random iMinPitch, iMaxPitch
kVolume   random    -1*(iMinVolDb), -1*(iMaxVolDb)
kDuration random    iMinDur, iMaxDur
          schedulek "PercSine", 0, kDuration, kVolume, iMinPitch
          schedulek "PercSine", 0, kDuration, kVolume, iMidPitch
          schedulek "PercSine", 0, kDuration, kVolume, iMaxPitch
kDensity  random    iMinDens, iMaxDens
          endif
          endin

          instr     PercSine
iDb       =         p4
iMidiPitch =         p5
iAttackTime random    1/1000, 3/1000
aEnv      transeg   0, iAttackTime, 4, ampdb(iDb), p3-iAttackTime, -4, 0
aEnvRndDb randi     2, 20, 2
aSine     poscil    aEnv*ampdb(aEnvRndDb), cpsmidinn(iMidiPitch)*i(gkBase)
aSine     linen     aSine, .003, p3, 0

kpan      rspline   -1, 1, 0.5, 4
aL, aR    pan2      aSine, kpan

aL        =         aL*gkGain*gkLevel
aR        =         aR*gkGain*gkLevel

          outs      aL*5.1, aR*5.1

          chnmix    aL*0.5, "delaysend"
          chnmix    aR*0.43, "reverbsend"
          endin

          instr     100
adel      chnget    "delaysend"
khpf      init      300
klpf      init      8000
klpfmod1  lfo       1000, 4
klpfmod2  lfo       1000, 5
kfb       randi     .5, 2
irates[]  fillarray 1, 2, 4, 8, 16, 32, 64, 128, 256
kdelayrate random    0, 8
afb       init      .7
adel      butterhp  adel, khpf
kdelay    =         ((gkdurrnd*irates[kdelayrate]))*4*100
adelayl   vdelay    adel+afb, kdelay, 500
adelayr   vdelay    adel+afb, kdelay*0.75, 500
adelayl   butterlp  adelayl, klpf+klpfmod1
adelayr   butterlp  adelayr, klpf+klpfmod2
afb       =         ((adelayl + adelayr)*0.5) * kfb
aoutl, aoutr freeverb  adelayl, adelayr, 0.94, 0.4, sr, 0
al        ntrpol    adelayl, aoutl, 0.5
ar        ntrpol    adelayr, aoutr, 0.5
          outs      (al*0.36)*5.1, (ar*0.45)*5.1
          chnclear  "delaysend"
          endin

          instr     200
arev      chnget    "reverbsend"
kfb       init      0.98
kcf       init      12000
arevl     butterhp  arev, 300
al, ar    reverbsc  arev, arev, kfb, kcf, sr, 0.5, 1
          outs      (al*0.65)*5.1, (ar*0.65)*5.1
          chnclear  "reverbsend"
          endin
</CsInstruments>
<CsScore>
i "Schedule" 00 10 166
i "Schedule" 01 10 106

i "Schedule" 16 10 46
i "Schedule" 18 10 76

i "Schedule" 25 10 156
i "Schedule" 28 10 126

i "Schedule" 36 10 56
i "Schedule" 39 10 46

i "Schedule" 54 10 146
i 100        00 60
i 200        00 60
i "control"  00 60
</CsScore>
</CsoundSynthesizer>
