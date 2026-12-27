<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-break-cutter.csd: Breakbeat Cutter
; Iain McCurdy. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE KNOBS
gkSubdiv  init      8                            ; Cutter: Sub-div, 1 to 512
gkBarlen  init      2                            ; Cutter: Bar length, 1 to 16
gkPhrase  init      8                            ; Cutter: Phrase, 1 to 512
gkRepeats init      2                            ; Cutter: Repeats, 1 to 32
gkStutspd init      4                            ; Cutter: Stut speed, 1 to 32
gkStutchnc init      0.5                         ; Cutter: Stut chance, 0 to 1
gkClockSource init      0                        ; Cutter: Internal
gkBPM     init      110                          ; Cutter: Clock source, 10 to 500
gkFltdiv  init      1                            ; Filter: Division, 1 to 16
gkDryWet  init      0.6                          ; Output: Dry/wet, 0 to 1
gkFltMix  init      0.6                          ; Filter: Mix, 0 to 1
gkBw      init      1                            ; Filter: Bandwidth, 0.1 to 10
gkCfmin   init      50                           ; Filter: Cfmin, 50 to 10000
gkCfmax   init      10000                        ; Filter: Cfmax, 50 to 10000
gkI_h     init      0                            ; Filter: Int./s&h, 0 to 1
gkLayers  init      1                            ; Output: Layers, 1 to 20
gkGain    init      0.75                         ; Output: Level, 0 to 1
gkOnoff   init      0.5                          ; On, 0 to 1
gkWguideChnc init      0.2                       ; Wave guide: Chance, 0 to 1
gkWguidemin init      50                         ; Wave guide: Wguidemin, 22 to 100
gkWguidemax init      70                         ; Wave guide: Wguidemax, 22 to 100
gkSqModChnc init      0.2                        ; Square modulation: Chance, 0 to 1
gkSqmodmin init      6                           ; Square modulation: Sqmodmin, 1 to 14
gkSqmodmax init      12                          ; Square modulation: Sqmodmax, 1 to 14
gkFshiftChnc init      0.2                       ; Frequency shift: Chance, 0 to 1
gkFshiftmin init      -1000                      ; Frequency shift: Fshiftmin, -4000 to 4000
gkFshiftmax init      1000                       ; Frequency shift: Fshiftmax, -4000 to 4000
; sr set by host
          seed      0

gisine    ftgen     0, 0, 131072, 10, 1

          opcode    BBCutIteration, aa, aaiiiiiiiii
aL, aR, iBPS, isubdiv, ibarlen, iphrase, irepeats, istutspd, istutchnc, icount, ilayers xin
abbcutL   bbcutm    aL, iBPS, isubdiv, ibarlen, iphrase, irepeats, istutspd, istutchnc
abbcutR   bbcutm    aR, iBPS, isubdiv, ibarlen, iphrase, irepeats, istutspd, istutchnc
amixL     =         0
amixR     =         0
          if icount<ilayers then
amixL, amixR BBCutIteration aL, aR, iBPS, isubdiv, ibarlen, iphrase, irepeats, istutspd, istutchnc, icount+1, ilayers
          endif
          xout      abbcutL+amixL, abbcutR+amixL
          endop

          opcode    FreqShifter, a, aki
ain, kfshift, ifn xin                            ; READ IN INPUT ARGUMENTS
areal, aimag hilbert   ain                       ; HILBERT OPCODE OUTPUTS TWO PHASE SHIFTED SIGNALS, EACH 90 OUT OF PHASE WITH EACH OTHER
asin      oscili    1, kfshift, ifn, 0
acos      oscili    1, kfshift, ifn, 0.25
; RING MODULATE EACH SIGNAL USING THE QUADRATURE OSCILLATORS AS MODULATORS
amod1     =         areal * acos
amod2     =         aimag * asin
; UPSHIFTING OUTPUT
aFS       =         (amod1 - amod2)
          xout      aFS                          ; SEND AUDIO BACK TO CALLER INSTRUMENT
          endop

          instr     1                            ; read widgets
gksubdiv  =         gkSubdiv                     ; read in widgets
gkbarlen  =         gkBarlen
gkphrase  =         gkPhrase
gkrepeats =         gkRepeats
gkstutspd =         gkStutspd
gkstutchnc =         gkStutchnc

gkClockSource =         gkClockSource
          if gkClockSource==0 then
gkBPM     =         gkBPM
          else
gkBPM     chnget    "HOST_BPM"
gkBPM     limit     gkBPM, 10, 500
          endif

gkfltdiv  =         gkFltdiv
gkDryWet  =         gkDryWet
gkFltMix  =         gkFltMix
gkbw      =         gkBw
gkcfmin   =         gkCfmin
gkcfmax   =         gkCfmax
gki_h     =         gkI_h
gklayers  =         gkLayers
gkgain    =         gkGain
konoff    =         gkOnoff
          endin

          instr     2
kmetro    metro     4
kSwitch   init      0
          if kmetro==1 then
kSwitch   changed   gkBPM, gkrepeats, gkphrase, gkstutspd, gkstutchnc, gkbarlen, gksubdiv, gkfltdiv, gklayers ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          endif
          if kSwitch==1 then                     ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE                       ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif
UPDATE:

; INPUT
aL        diskin2   "drumloop.aif", 1, 0, 1      ; THE LIVE INPUT
aR        =         aL

; ;;;  use a loop sound file for testing
; ibeats =    8                ; number of beats in the drum loop
; ispd    =    (ilen/ibeats) * (i(gkBPM)/60)    ; speed ratio for this sample to sync with master clock
; aR    =    aL                ; right channel same as left

iBPS      =         i(gkBPM)/60
kmetro    metro     iBPS                         ; metronome used for triggering random parameter changes

; call UDO
; OUTPUT        OPCODE            INPUT |   BPM      | SUBDIVISION | BAR_LENGTH | PHRASE_LENGTH | NUM.OF_REPEATS | STUTTER_SPEED | STUTTER_CHANCE
abbcutL, abbcutR BBCutIteration aL, aR, i(gkBPM)/60, i(gksubdiv), i(gkbarlen), i(gkphrase), i(gkrepeats), \
                      i(gkstutspd), i(gkstutchnc), 1, i(gklayers)

; FILTER
ifreq     =         iBPS * i(gkfltdiv)           ; FREQUENCY WITH WHICH NEW FILTER CUTOFF VALUES ARE GENERATED

kcf1h     randomh   gkcfmin, gkcfmax, ifreq      ; sample and hold random frequency values
kcf1i     lineto    kcf1h, 1/ifreq               ; interpolate values
kcf1      ntrpol    kcf1i, kcf1h, gki_h          ; crossfade between interpolating and sample and hold type random values
abbFltL   resonz    abbcutL, kcf1, kcf1*gkbw, 2  ; band-pass filter
abbMixL   ntrpol    abbcutL, abbFltL, gkFltMix   ; crossfade between unfiltered and filter audio signal
kcf2h     randomh   gkcfmin, gkcfmax, ifreq      ; RIGHT CHANNEL
kcf2i     lineto    kcf2h, 1/ifreq               ;
kcf2      ntrpol    kcf2i, kcf2h, gki_h          ;
abbFltR   resonz    abbcutR, kcf2, kcf2*gkbw, 2  ;
abbMixR   ntrpol    abbcutR, abbFltR, gkFltMix   ;

; WGUIDE1
kchance   =         gkWguideChnc
kdice     trandom   kmetro, 0, 1
          if kdice<kchance then
kwguidemin =         gkWguidemin
kwguidemax =         gkWguidemax
knum      randomh   kwguidemin, kwguidemax, iBPS
afrq      interp    cpsmidinn(int(knum))
kfb       randomi   0.8, 0.99, iBPS/4
kcf       randomi   800, 4000, iBPS
abbMixL   wguide1   abbMixL*0.7, afrq, kcf, kfb
abbMixR   wguide1   abbMixR*0.7, afrq, kcf, kfb
          endif

; SQUARE MOD
kchance   =         gkSqModChnc                  ; read in widgets
ksqmodmin =         gkSqmodmin                   ;
ksqmodmax =         gkSqmodmax                   ;
kDiceRoll trandom   kmetro, 0, 1                 ; new 'roll of the dice' upon each new time period
          if kDiceRoll<kchance then              ; if 'roll of the dice' is within chance boundary...
kratei    randomi   ksqmodmin, ksqmodmax, iBPS   ; interpolating random function for modulating waveform frequency
krateh    randomh   ksqmodmin, ksqmodmax, iBPS   ; sample and hold random function for modulating waveform frequency
kcross    randomi   0, 1, iBPS                   ; crossfader for morphing between interpolating and S&H functions
krate     ntrpol    kratei, krateh, kcross       ; create crossfaded rate function
amod      lfo       1, cpsoct(krate), 2          ; modulating waveform (square waveform)
kcf       limit     cpsoct(krate)*4, 20, sr/3    ; cutoff freq for filtering some of the high freq. content of the square wave
amod      clfilt    amod, kcf, 0, 2              ; low-pass filter square wave
abbMixL   =         abbMixL*amod                 ; ring modulate audio
abbMixR   =         abbMixR*amod                 ;
          endif

; FSHIFT
kchance   =         gkFshiftChnc                 ; read in widgets
kdice     trandom   kmetro, 0, 1                 ; new 'roll of the dice' upon each new time period
          if kdice<kchance then                  ; if 'roll of the dice' is within chance boundary...
kfshiftmin =         gkFshiftmin                 ; read in widgets
kfshiftmax =         gkFshiftmax                 ;
kfsfrqi   randomi   kfshiftmin, kfshiftmax, iBPS*2 ; interpolating random function for modulating waveform frequency
kfsfrqh   randomh   kfshiftmin, kfshiftmax, iBPS*2 ; sample and hold random function for modulating waveform frequency
kcross    randomi   0, 1, iBPS*2                 ; crossfader for morphing between interpolating and S&H functions
kfsfrq    ntrpol    kfsfrqi, kfsfrqh, kcross     ; create crossfaded rate function modulating waveform (square waveform)
abbMixL   FreqShifter abbMixL, kfsfrq, gisine    ;
abbMixR   FreqShifter abbMixR, kfsfrq, gisine    ;
          endif                                  ;

          rireturn                               ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES

amixL     sum       aL*(1-gkDryWet), abbMixL*gkDryWet ; SUM AND MIX DRY SIGNAL AND BBCUT SIGNAL (LEFT CHANNEL)
amixR     sum       aR*(1-gkDryWet), abbMixR*gkDryWet ; SUM AND MIX DRY SIGNAL AND BBCUT SIGNAL (RIGHT CHANNEL)

          outs      (amixL*gkgain)*.3, (amixR*gkgain)*.3 ; SEND AUDIO TO OUTPUTS
          endin
</CsInstruments>
<CsScore>
i 1 0 14
i 2 0 14
e
</CsScore>
</CsoundSynthesizer>
