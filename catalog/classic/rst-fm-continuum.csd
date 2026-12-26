<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-fm-continuum.csd: From Rhythm to Pitch with FM
; Aman Jagwani. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; instrument will be triggered by keyboard widget

          instr     1                                   ; FM synth
katk      init      0.1                                 ; Amplitude envelope: Attack, 0 to 3
kdec      init      0.1                                 ; Amplitude envelope: Decay, 0 to 3
ksus      init      0.8                                 ; Amplitude envelope: Sustain, 0 to 1
krel      init      0.1                                 ; Amplitude envelope: Release, 0 to 10
kiatk     init      0.1                                 ; Index envelope: I attack, 0 to 10
kidec     init      0.1                                 ; Index envelope: I decay, 0 to 10
kisus     init      0.8                                 ; Index envelope: I sustain, 0 to 1
kirel     init      0.1                                 ; Index envelope: I release, 0 to 3
klfoamt   init      0                                   ; LFO: Amount, 0 to 5
klfocps   init      2                                   ; LFO: Rate, 0.1 to 20
gkmodr    init      1                                   ; FM parameters: Modulation ratio, 0 to 10
kmaxrate  init      2                                   ; Random modulation: R rate, 0.1 to 20
krandon   init      0                                   ; Random modulation: Modulation
kindex    =         1                                   ; FM parameters: Index, 0 to 10

kEnv      madsr     i(katk), i(kdec), i(ksus), i(krel)  ; amp envelope
kiEnv     madsr     i(kiatk), i(kidec), i(kisus), i(kirel) ; index envelope
klfo      lfo       klfoamt, klfocps
krand     rspline   0, 10, 0.1, kmaxrate

icps      =         cpsmidinn(p4)
kmodf     =         icps*gkmodr

kindex    =         (kindex*kiEnv)+klfo
kindex    =         abs(kindex)

          if krandon == 1 then
gkindex   =         krand
          elseif krandon == 0 then
gkindex   =         kindex
          endif

amod      oscili    gkindex*kmodf*kiEnv, kmodf, -1, 0.25
acar      oscili    0.05, icps+amod
          outs      (acar*kEnv)*5.7, (acar*kEnv)*5.7
          endin

          instr     2                                   ; mapping index to rhythm ratio relating to loudest current harmonic

ki        init      0

          if gkmodr == 1 then                           ; if mod ratio is 1 then all harmonics present
          if gkindex > 0 && gkindex < 1.30 then
ki        =         0
          elseif gkindex > 2 && gkindex < 2.7 then
ki        =         1
          elseif gkindex > 2.7 && gkindex < 3.5 then
ki        =         2
          elseif gkindex > 3.5 && gkindex < 4.89 then
ki        =         3
          elseif gkindex > 4.89 && gkindex < 6 then
ki        =         4
          elseif gkindex > 6 && gkindex < 8 then
ki        =         5
          elseif gkindex > 8 && gkindex < 8.3 then
ki        =         3
          elseif gkindex > 8.3 && gkindex < 8.6 then
ki        =         1
          elseif gkindex > 8.6 && gkindex < 9.5 then
ki        =         0
          elseif gkindex > 9.5 && gkindex < 10 then
ki        =         2
          endif
          endif

gkrate[]  fillarray 1, 2, 1.5, 4, 5/4, 3/2, 7/4, 8      ; array with different note rates
gkbpm     =         150                                 ; base bpm for triggered instruments
kmetro    =         gkbpm*gkrate[ki]                    ; metro running at rate selected from array
gkTrigger metro     kmetro/60
gkdur     =         (60/gkbpm)/gkrate[ki]

          endin

          instr     6                                   ; Kick
aenv      expseg    1*(rnd(0.9)), p3, 0.001
katkenv   expseg    0.3, p3*0.25, 0.001
iatkfreq  =         80
kfiltenv  expseg    4000, p3, 20
anoise    rand      aenv
afilt     reson     anoise, 80, 20*(1+gauss(0.05)), 2
akatk     vco2      katkenv*0.5, iatkfreq, 2, 0.3

aout      moogvcf2  afilt+akatk, kfiltenv, 0.5

          outs      (aout*p4)*5.7, (aout*p4)*5.7

gikickval random    0, 1
          endin

          instr     7                                   ; hats
ifreq     random    2000, 10000
ifreq     =         int(ifreq)
kenv      expseg    0.7, p3, 0.001
anoise    noise     kenv, 0
afilt     butterhp  anoise, 2000*(1+gauss(0.2))
alp       butterlp  afilt, ifreq
          outs      (alp*rnd(0.4)*p4)*5.7, (alp*rnd(0.4)*p4)*5.7

gihatsval random    0, 1
          endin

          instr     8                                   ; snare
imodcps   random    20, 200
knoiselvl init      1
kenv      expseg    1, p3, 0.001
kenvsn    expseg    0.09, p3, 0.001
kfiltenv  expseg    60, p3*0.25, 200
kpitchenv expseg    200+rnd(200), p3*0.5, 150
asig      vco2      kenv, kpitchenv, 4, 0.5
asnare    fractalnoise 1, -1
asnare    =         asnare * kenvsn
afilt     butterhp  asig*(0.05+rnd(0.3))+asnare, kpitchenv
          outs      (afilt*p4)*5.7, (afilt*p4)*5.7
          endin

          instr     5                                   ; drum sequencer

kdrums    init      0                                   ; Drums

          if gkTrigger == 1 then
kdrum     random    1, 4
          else
kdrum     =         0
          endif

kdrum     =         int(kdrum)

          if kdrum == 1 then
ksnare    =         1
          else
ksnare    =         0
          endif
          if kdrum == 2 then
kkick     =         1
          else
kkick     =         0
          endif
          if kdrum == 3 then
khats     =         1
          endif

          if kdrums == 1 then
          schedkwhen ksnare, 0, 1, 8, 0, gkdur, 0.5
          schedkwhen khats, 0, 1, 6, 0, gkdur, 0.5
          schedkwhen kkick, 0, 1, 7, 0, gkdur, 0.5
          endif
          endin

          instr     100                                 ; trigger melody

kmelody   init      0                                   ; Melody
          if kmelody == 1 then
          schedkwhen gkTrigger, 0, 1, 20, 0, gkdur, 0.8
          endif
          endin

          instr     97                                  ; scales
iScaleSelect =         2
          if iScaleSelect == 1 then
giNotes[] fillarray 0, 5, 5, 7, 9, 12, 14, 17           ; Major
          elseif iScaleSelect == 2 then
giNotes[] fillarray 0, 3, 3, 7, 10, 12, 17, 19          ; minor
          elseif iScaleSelect == 3 then
giNotes[] fillarray 0, 0, 3, 17, 7, 9, 12, 19           ; Dorian
          endif

gioffset[] fillarray -12, 0, 12
          endin

          instr     20                                  ; pluck melody
iindex    random    0, 8
iindex    =         int(iindex)
knote1    =         giNotes[iindex]+60

kenv1     expseg    0.001, 0.01, 0.2+rnd(0.2), p3, 0.0011 ; pluck envelope
kenv2     expseg    0.001, 0.1, 0.5+rnd(0.2), p3+0.5, 0.0011 ; flute envelope
kenvf     expseg    14000, p3/2, 1000
asig      vco2      kenv1, cpsmidinn(knote1), 4, 0.1
asig      butterlp  asig, kenvf
apluck    =         asig*p4*0.5

          outs      (apluck*0.6)*5.7, (apluck*0.6)*5.7
          endin
</CsInstruments>
<CsScore>
; causes Csound to run for about 7000 years...

i 2   0 14
i 5   0 14
i 97  0 14
i 100 0 14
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
