<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-wguide1.csd: One Waveguide as Filter and Instrument
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr is set by the host

; Author: Iain McCurdy (2012)

; FN_NUM | INIT_TIME | SIZE | GEN_ROUTINE | NUM_GRADES | REPEAT |  BASE_FREQ  | BASE_KEY_MIDI | TUNING_RATIOS:-0-|----1----|---2----|----3----|----4----|----5----|----6----|----7----|----8----|----9----|----10-----|---11----|---12---|---13----|----14---|----15---|---16----|----17---|---18----|---19---|----20----|---21----|---22----|---23---|----24----|----25----|----26----|----27----|----28----|----29----|----30----|----31----|----32----|----33----|----34----|----35----|----36----|
giTTable1 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(60), 60, 1, 1.059463, 1.1224619, 1.1892069, 1.2599207, 1.33483924, \
                      1.414213, 1.4983063, 1.5874001, 1.6817917, 1.7817962, 1.8877471, 2 ; STANDARD
giTTable2 ftgen     0, 0, 64, -2, 24, 2, cpsmidinn(60), 60, 1, 1.0293022, 1.059463, 1.0905076, 1.1224619, 1.1553525, \
                      1.1892069, 1.2240532, 1.2599207, 1.2968391, 1.33483924, 1.3739531, 1.414213, 1.4556525, \
                      1.4983063, 1.54221, 1.5874001, 1.6339145, 1.6817917, 1.73107, 1.7817962, 1.8340067, 1.8877471, \
                      1.9430623, 2 ; QUARTER TONES
giTTable3 ftgen     0, 0, 64, -2, 12, 0.5, cpsmidinn(60), 60, 2, 1.8877471, 1.7817962, 1.6817917, 1.5874001, \
                      1.4983063, 1.414213, 1.33483924, 1.2599207, 1.1892069, 1.1224619, 1.059463, \
                      1 ; STANDARD REVERSED
giTTable4 ftgen     0, 0, 64, -2, 24, 0.5, cpsmidinn(60), 60, 2, 1.9430623, 1.8877471, 1.8340067, 1.7817962, 1.73107, \
                      1.6817917, 1.6339145, 1.5874001, 1.54221, 1.4983063, 1.4556525, 1.414213, 1.3739531, 1.33483924, \
                      1.2968391, 1.2599207, 1.2240532, 1.1892069, 1.1553525, 1.1224619, 1.0905076, 1.059463, \
                      1.0293022, 1 ; QUARTER TONES REVERSED
giTTable5 ftgen     0, 0, 64, -2, 10, 2, cpsmidinn(60), 60, 1, 1.0717734, 1.148698, 1.2311444, 1.3195079, 1.4142135, \
                      1.5157165, 1.6245047, 1.7411011, 1.8660659, 2 ; DECATONIC
giTTable6 ftgen     0, 0, 64, -2, 36, 2, cpsmidinn(60), 60, 1, 1.0194406, 1.0392591, 1.059463, 1.0800596, 1.1010566, \
                      1.1224618, 1.1442831, 1.1665286, 1.1892067, 1.2123255, 1.2358939, 1.2599204, 1.284414, \
                      1.3093838, 1.334839, 1.3607891, 1.3872436, 1.4142125, 1.4417056, 1.4697332, 1.4983057, \
                      1.5274337, 1.5571279, 1.5873994, 1.6182594, 1.6497193, 1.6817909, 1.7144859, 1.7478165, \
                      1.7817951, 1.8164343, 1.8517469, 1.8877459, 1.9244448, 1.9618572, 2 ; THIRD TONES
giTTable7 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(60), 60, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable8 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(61), 61, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable9 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(62), 62, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable10 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(63), 63, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable11 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(64), 64, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable12 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(65), 65, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable13 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(66), 66, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable14 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(67), 67, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable15 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(68), 68, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable16 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(69), 69, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable17 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(70), 70, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION
giTTable18 ftgen     0, 0, 64, -2, 12, 2, cpsmidinn(71), 71, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2 ; JUST INTONATION

          instr     1
kporttime linseg    0, 0.01, 0.03                               ; CREATE A VARIABLE THAT WILL BE USED FOR PORTAMENTO TIME
gkinput   init      0                                           ; Control: Keyboard input
gkLowCut  init      0                                           ; Control: Low cut
gkfreq    =         160                                         ; Control: Frequency, 8.2 to 12542
gknotnum  init      51                                          ; Control: Note number, 0 to 127
gkBandpassMode init      1                                      ; Bandpass mode, 1 to 3: Bandpass Off | Single Bandpass | Multiple Bandpass
gkBalanceOnOff init      0                                      ; Balance
gkBandwidth =         0.2                                       ; Bandwidth, 0.001 to 100
gkBandwidth portk     gkBandwidth, kporttime
gkHarmRatio =         1                                         ; Harmonic, 1 to 48
gkHarmRatio port      gkHarmRatio, 0.5
gkCutoffMode init      1                                        ; Cutoff, 1 to 2: Fixed | Ratio

gkcutoff  init      8000                                        ; Hertz, 20 to 20000
gkCutoffRatio init      8                                       ; Ratio, 1 to 40
gkfeedback init      0.8                                        ; Feedback, -1 to 1
gkmix     =         1                                           ; Waveguide: Mix, 0 to 1
gkmix     portk     gkmix, kporttime
gklevel   =         0.7                                         ; Waveguide: Level, 0 to 5
gklevel   portk     gklevel, kporttime
gkfreq    portk     gkfreq, kporttime
gafreq    interp    gkfreq
gkStWidth init      0                                           ; Control: Width, -0.2 to 0.2
gkDetune  init      0                                           ; Detune
gkDetuneAmt init      -10                                       ; Cents, -50 to 50

          if changed(gkinput)==1||timeinstk()==1 then
          chnset    sprintfk("visible(%d)", 1-gkinput), "freqID"
          chnset    sprintfk("visible(%d)", 1-gkinput), "notnumID"
          chnset    sprintfk("visible(%d)", gkinput), "MIDITuningID"
; chnset    sprintfk("visible(%d)",gkinput),"keyboardID"
          endif

          schedkwhen trigger(gkinput, 0.5, 0), 0, 0, 99, 0, 1, 210, 115
          schedkwhen trigger(gkinput, 0.5, 1), 0, 0, 99, 0, 1, 120, 210

ktrig1    changed   gkfreq
ktrig2    changed   gknotnum
          if ktrig1==1 then                                     ; DUAL FREQUENCY AND NOTE NUMBER CONTROLS
koct      =         octcps(gkfreq)
          chnset    (koct-3)*12, "notnum"
          elseif ktrig2==1 then
          chnset    cpsmidinn(gknotnum), "freq"
          endif

          event_i   "i", 2, 0, -1
ktrig     trigger   gkinput, 0.5, 2
          if ktrig=1 then
          if gkinput=0 then
          event     "i", 2, 0, -1
          else
          turnoff2  2, 0, 0
          endif
          endif

; SOURCE SOUND
gksource  init      1                                           ; Control: Source, 1 to 6: Live | Gravel | Dust | Air | Click | Pluck
          if gksource==1 then
gasigL    diskin2   "fox.wav", 1, 0, 1                          ; the live input
gasigR    =         gasigL
          elseif gksource==2 then
gasigL    gausstrig 0.5, 100, 8, 0
gasigR    gausstrig 0.5, 100, 8, 0
          elseif gksource==3 then
kdens     random    475, 525
gasigL    dust2     0.5, kdens
kdens     random    525, 475
gasigR    dust2     0.5, kdens
          elseif gksource==4 then
gasigL    pinkish   0.2
gasigR    pinkish   0.2
          endif
          endin

          instr     2
; MIDI AND GUI INTEROPERABILITY
iMIDIflag =         0                                           ; IF MIDI ACTIVATED = 1, NON-MIDI = 0
          mididefault 1, iMIDIflag                              ; IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH '1'

          if iMIDIflag==1 then                                  ; IF THIS IS A MIDI ACTIVATED NOTE...
iTuning   =         1                                           ; Tuning, 1 to 18: 12-TET | 24-TET | 12-TET rev. | 24-TET rev. | 10-TET | 36-TET | Just C | Just C# | Just D | Just D# | Just E | Just F | Just F# | Just G | Just G# | Just A | Just A# | Just B
icps      cpstuni   p4, giTTable1 + iTuning - 1
inum      =         p4
ivel      =         0+p5*(1-(0))/127
p1        =         p1 + (rnd(1000)*0.0001)
          if gkinput=0 then
          turnoff
          endif
kfreq     init      icps
afreq     init      icps
          else
kfreq     =         gkfreq
afreq     =         gafreq
          endif                                                 ; END OF THIS CONDITIONAL BRANCH

          if gksource==5 then
asigL     mpulse    ivel*5, 0, 0.001
asigR     =         asigL
          elseif gksource==6 then
kenv      expseg    1, 0.08, 0.001, 1, 0.001
asigL     dust2     20*(kenv-0.001), 100
icf       =         icps*(1+(4*ivel))
icf       limit     icf, 20, 4000
asigL     butlp     asigL, icf
asigR     =         asigL
          else
aenv      linsegr   0, 0.05, 1, 0.05, 0
asigL     =         gasigL*aenv
asigR     =         gasigR*aenv
          endif

          if changed(gkCutoffMode)==1 then
          if gkCutoffMode==1 then

          else

          endif
          endif

          if gkCutoffMode==2 then
kcutoff   limit     gkCutoffRatio*kfreq, 20, sr/2
          else
kcutoff   =         gkcutoff
          endif

kLDiff    =         semitone(-gkStWidth)
kRDiff    =         semitone(gkStWidth)

aresL     wguide1   asigL, afreq*kLDiff, kcutoff, gkfeedback
aresR     wguide1   asigR, afreq*kRDiff, kcutoff, gkfeedback
          if gkDetune==1 then
aresL     +=        wguide1:a(asigL, afreq*kLDiff*cent(gkDetuneAmt), kcutoff, gkfeedback)
aresR     +=        wguide1:a(asigR, afreq*kRDiff*cent(gkDetuneAmt), kcutoff, gkfeedback)
          endif

aresL     dcblock   aresL
aresR     dcblock   aresR

; LOW CUT
          if gkLowCut==1 then
aresL     buthp     aresL, kfreq
aresR     buthp     aresR, kfreq
aresL     buthp     aresL, kfreq
aresR     buthp     aresR, kfreq
          endif

; BANDPASS FILTER
          if gkBandpassMode==2 then
aFiltL    butbp     aresL, kfreq*gkHarmRatio, kfreq*gkBandwidth
aFiltR    butbp     aresR, kfreq*gkHarmRatio, kfreq*gkBandwidth
aFiltL    butbp     aFiltL, kfreq*gkHarmRatio, kfreq*gkBandwidth
aFiltR    butbp     aFiltR, kfreq*gkHarmRatio, kfreq*gkBandwidth
          if gkBalanceOnOff==1 then
aresL     balance2  aFiltL, aresL, 2
aresR     balance2  aFiltR, aresR, 2
          else
aresL     =         aFiltL
aresR     =         aFiltR
          endif
          elseif gkBandpassMode==3 then
kcf       =         k(afreq) * kLDiff
knum      limit     int(gkHarmRatio), 1, int((sr/5) / kcf)
kbw       =         kcf * gkBandwidth * 0.01
ksep      =         knum + 1
isepmode  =         1
kscl      =         gkBalanceOnOff + 1
          if changed:k(knum, kscl)==1 then
          reinit    RESTART_RESONY
          endif
RESTART_RESONY:
aresL     resony    aresL, kcf, kbw, i(knum)+1, ksep, isepmode, i(kscl)
aresR     resony    aresR, kcf, kbw, i(knum)+1, ksep, isepmode, i(kscl)
          rireturn
          endif

amixL     ntrpol    gasigL*aenv, aresL, gkmix
amixR     ntrpol    gasigR*aenv, aresR, gkmix

kenv      linsegr   1, 15, 0
amixL     =         amixL * gklevel * kenv
amixR     =         amixR * gklevel * kenv
ktime     timeinsts
krms      rms       amixL, 3
          if krms<0.00001&&ktime>0.2&&iMIDIflag==1 then
          turnoff2  p1, 4, 0
          endif

          outs      amixL*.75, amixR*.75                        ; WGUIDE1 OUTPUTS ARE SENT OUT
          endin

          instr     99
ky        line      p4, p3, p5
          if metro(16)==1 then
          chnset    sprintfk("pos(0, %d)", ky), "keyboardID"
          endif
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 5.4 0.57 48 100
i 2 6   0.57 55 80
i 2 6.6 0.57 60 90
i 2 7.2 0.57 63 85
i 2 7.8 0.57 67 95
i 2 8.4 0.57 72 110
i 2 9   0.57 70 90
i 2 9.6 1.14 67 80
</CsScore>
</CsoundSynthesizer>
