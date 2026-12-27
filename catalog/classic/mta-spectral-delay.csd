<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-spectral-delay.csd: A Delay for Every Band
; Iain McCurdy. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

; THE KNOBS
gkFFTindex init      3                                          ; FFT size, 1 to 6: 64 | 128 | 256 | 512 | 1024 | 2048
gkAmpTable init      3                                          ; Amplitude table, 1 to 10: Hi to Lo | Lo to Hi | Random | Peak 1 | Peak 2 | Peak 3 | Comb 1 | Comb 2 | Spring | Flat
gkFrqTable init      7                                          ; Frequency table, 1 to 10: Hi to Lo | Lo to Hi | Random | Peak 1 | Peak 2 | Peak 3 | Comb 1 | Comb 2 | Spring | Flat
gkMaxDelay init      1                                          ; Maximum delay, 0.01 to 8
gkDryWetMix init      1                                         ; Dry/wet mix, 0 to 1
gkFeedback init      0.85                                       ; Feedback, 0 to 1
gkLevel   init      0.5                                         ; Level, 0 to 1
; sr set by host

giViewTabSize =         -235*2
giAmpTableView ftgen     101, 0, giViewTabSize, 10, 1
giFrqTableView ftgen     102, 0, giViewTabSize, 10, 1

; Tables used purely for viewing
giV1      ftgen     201, 0, giViewTabSize, -7, 1, abs(giViewTabSize), 0 ; Hi to Lo
giV2      ftgen     202, 0, giViewTabSize, -7, 0, abs(giViewTabSize), 1 ; Lo to Hi
giV3      ftgen     203, 0, giViewTabSize, -21, 1, 1            ; Random
giV4      ftgen     204, 0, giViewTabSize, -16, 0, abs(giViewTabSize)*0.25, -4, 1, abs(giViewTabSize)*0.75, 4, 0 ; Peak 1
giV5      ftgen     205, 0, giViewTabSize, -16, 0, abs(giViewTabSize)*0.125, -4, 1, abs(giViewTabSize)*0.75, 4, 0 ; Peak 2
giV6      ftgen     206, 0, giViewTabSize, -16, 0, abs(giViewTabSize)*0.0125, -4, 1, abs(giViewTabSize)*0.075, 4, 0 ; Peak 3
giV7      ftgen     207, 0, giViewTabSize, -19, 8, 1*0.5, 0, 1*0.5 ; Comb 1
giV8      ftgen     208, 0, giViewTabSize, -19, 16, 1*0.5, 0, 1*0.5 ; Comb 2
giV9      ftgen     209, 0, giViewTabSize, -7, 0.9, abs(giViewTabSize), 1 ; Spring
giV9      ftgen     210, 0, giViewTabSize, -7, 1, abs(giViewTabSize), 1 ; Flat

          instr     1
; read in widgets
kFFTindex =         gkFFTindex
kFFTindex init      1
kAmpTable =         gkAmpTable
kAmpTable init      1
kFrqTable =         gkFrqTable
kFrqTable init      1
kMaxDelay =         gkMaxDelay
kDryWetMix =         gkDryWetMix
kFeedback =         gkFeedback
kLevel    =         gkLevel

iFFTsizes[] fillarray 64, 128, 256, 512, 1024, 2048             ; array of FFT size values

aL        diskin2   "drumloop.aif", 1, 0, 1                     ; THE LIVE INPUT
aR        =         aL

; if changed reinitialise mechanism
          if changed(kFFTindex,kAmpTable,kFrqTable,kMaxDelay)==1 then ; if any of the variables in the brackets change...
          reinit    RESTART                                     ; begin a reinitialisation pass from the label
          endif
RESTART:                                                        ; a label

iFFT      =         iFFTsizes[i(kFFTindex)-1]                   ; retrieve FFT size value from array
iMaxDelay limit     i(kMaxDelay), iFFT/sr, 8                    ; max.delay time must be i-rate

iftamps1  ftgen     1, 0, iFFT, -7, iMaxDelay, iFFT, 0          ; Hi to Lo
iftamps2  ftgen     2, 0, iFFT, -7, 0, iFFT, iMaxDelay          ; Lo to Hi
iftamps3  ftgen     3, 0, iFFT, -21, 1, iMaxDelay               ; Random
iftamps4  ftgen     4, 0, iFFT, -16, 0, iFFT*0.25, -4, iMaxDelay, iFFT*0.75, 4, 0 ; Peak 1
iftamps5  ftgen     5, 0, iFFT, -16, 0, iFFT*0.125, -4, iMaxDelay, iFFT*0.75, 4, 0 ; Peak 2
iftamps6  ftgen     6, 0, iFFT, -16, 0, iFFT*0.0125, -4, iMaxDelay, iFFT*0.075, 4, 0 ; Peak 3
iftamps7  ftgen     7, 0, iFFT, -19, 8, iMaxDelay*0.5, 0, iMaxDelay*0.5 ; Comb 1
iftamps8  ftgen     8, 0, iFFT, -19, 16, iMaxDelay*0.5, 0, iMaxDelay*0.5 ; Comb 2
iftamps9  ftgen     9, 0, iFFT, -7, iMaxDelay-(iMaxDelay*0.1), iFFT, iMaxDelay ; Spring
iftamps10 ftgen     10, 0, iFFT, -7, iFFT, iFFT, iFFT           ; Flat

iftfrqs1  ftgen     51, 0, iFFT, -7, iMaxDelay, iFFT, 0         ; Hi to Lo
iftfrqs2  ftgen     52, 0, iFFT, -7, 0, iFFT, iMaxDelay         ; Lo to hi
iftfrqs3  ftgen     53, 0, iFFT, -21, 1, iMaxDelay              ; Random
iftfrqs4  ftgen     54, 0, iFFT, -16, 0, iFFT*0.25, -4, iMaxDelay, iFFT*0.75, 4, 0 ; Peak 1
iftfrqs5  ftgen     55, 0, iFFT, -16, 0, iFFT*0.125, -4, iMaxDelay, iFFT*0.75, 4, 0 ; Peak 2
iftfrqs6  ftgen     56, 0, iFFT, -16, 0, iFFT*0.0125, -4, iMaxDelay, iFFT*0.075, 4, 0 ; Peak 3
iftfrqs7  ftgen     57, 0, iFFT, -19, 8, iMaxDelay*0.5, 0, iMaxDelay*0.5 ; Comb 1
iftfrqs8  ftgen     58, 0, iFFT, -19, 16, iMaxDelay*0.5, 0, iMaxDelay*0.5 ; Comb 2
iftfrqs9  ftgen     59, 0, iFFT, -7, iMaxDelay-(iMaxDelay*0.1), iFFT, iMaxDelay ; Spring
iftfrqs10 ftgen     60, 0, iFFT, -7, iFFT, iFFT, iFFT           ; Flat

          tablecopy 101, 200+i(kAmpTable)
          tablecopy 102, 200+i(kFrqTable)
          chnset    "tableNumber(101)", "AmpTableID"
          chnset    "tableNumber(102)", "FrqTableID"

fsig_outL pvsinit   iFFT, iFFT/4, iFFT, 1
fsig_inL  pvsanal   aL, iFFT, iFFT/4, iFFT, 1                   ; analyse signal
fsig_FBL  pvsgain   fsig_outL, kFeedback
fsig_mixL pvsmix    fsig_inL, fsig_FBL
ihandleL, ktimeL pvsbuffer fsig_mixL, iMaxDelay                 ; write into PV buffer
fsig_outL pvsbufread2 ktimeL, ihandleL, i(kAmpTable), 50+i(kFrqTable) ; read from buffer (with delays)
awetL     pvsynth   fsig_outL                                   ; resynthesise
amixL     ntrpol    aL, awetL, kDryWetMix                       ; dry/wet mix

fsig_outR pvsinit   iFFT, iFFT/4, iFFT, 1
fsig_inR  pvsanal   aL, iFFT, iFFT/4, iFFT, 1                   ; analyse signal
fsig_FBR  pvsgain   fsig_outR, kFeedback
fsig_mixR pvsmix    fsig_inR, fsig_FBR
ihandleR, ktimeR pvsbuffer fsig_mixR, iMaxDelay                 ; write into PV buffer
fsig_outR pvsbufread2 ktimeR, ihandleR, i(kAmpTable), 50+i(kFrqTable) ; read from buffer (with delays)
awetR     pvsynth   fsig_outR                                   ; resynthesise
amixR     ntrpol    aR, awetR, kDryWetMix                       ; dry/wet mix

          outs      (amixL*kLevel)*3.3, (amixR*kLevel)*3.3
          endin
</CsInstruments>
<CsScore>
i 1 0 14
e
</CsScore>
</CsoundSynthesizer>
