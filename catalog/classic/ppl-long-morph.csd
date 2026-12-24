<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ppl-long-morph.csd: Particles: a Long Morph
; Oeyvind Brandtsegg. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; globals

; ftables

; load audio files
giStruglKor ftgen     0, 0, 0, 1, "StruglKor.wav", 0, 0, 0  ; soundfile
giChoir   ftgen     0, 0, 0, 1, "Choir3_F3.wav", 0, 0, 0    ; soundfile
giCello   ftgen     0, 0, 0, 1, "Cello.wav", 0, 0, 0        ; soundfile
giVibLine ftgen     0, 0, 0, 1, "VibLineDistTone2.wav", 0, 0, 0 ; soundfile

; classic waveforms
giSine    ftgen     0, 0, 65537, 10, 1                      ; sine wave
giCosine  ftgen     0, 0, 8193, 9, 1, 1, 90                 ; cosine wave
giTri     ftgen     0, 0, 8193, 7, 0, 2048, 1, 4096, -1, 2048, 0 ; triangle wave

; grain envelope tables
giSigmoRise ftgen     0, 0, 8193, 19, 0.5, 1, 270, 1        ; rising sigmoid
giSigmoFall ftgen     0, 0, 8193, 19, 0.5, 1, 90, 1         ; falling sigmoid
giExpFall ftgen     0, 0, 8193, 5, 1, 8193, 0.00001         ; exponential decay
giTriangleWin ftgen     0, 0, 8193, 7, 0, 4096, 1, 4096, 0  ; triangular window

; user defined opcode, asynchronous clock
          opcode    probabilityClock, a, k
kdens     xin
          setksmps  1
krand     rnd31     1, 1
krand     =         (krand*0.5)+0.5
ktrig     =         (krand < kdens/kr ? 1 : 0)
atrig     upsamp    ktrig
          xout      atrig
          endop

; partikkel instr
          instr     1

kmorftime timeinsts                                         ; use instrument running time as the morphin "index"

; setup of source waveforms
; (needs to be done first, because grain pitch and time pointer depends on source waveform lengths)

; source waveform selection automation
kwaveform1 =         (kmorftime < 30 ? giStruglKor : giSine)
kwave1Single =         (kmorftime < 30 ? 0 : 1)
kwaveform2 =         (kmorftime < 51 ? giSine : giChoir)
kwave2Single =         (kmorftime < 51 ? 1 : 0)
kwaveform3 =         (kmorftime < 51 ? giSine : giCello)
kwave3Single =         (kmorftime < 51 ? 1 : 0)
kwaveform4 =         (kmorftime < 51 ? giSine : giVibLine)
kwave4Single =         (kmorftime < 51 ? 1 : 0)

kwaveform1 =         (kmorftime > 49 ? giStruglKor : kwaveform1)
kwave1Single =         (kmorftime > 49 ? 0 : kwave1Single)

; get source waveform length (used when calculating transposition and time pointer)
kfilen1   tableng   kwaveform1                              ; get length of the first source waveform
kfilen2   tableng   kwaveform2                              ; same as above, for source waveform 2
kfilen3   tableng   kwaveform3                              ; same as above, for source waveform 3
kfilen4   tableng   kwaveform4                              ; same as above, for source waveform 4
kfildur1  =         kfilen1 / sr                            ; length in seconds, for the first source waveform
kfildur2  =         kfilen2 / sr                            ; same as above, for source waveform 2
kfildur3  =         kfilen3 / sr                            ; same as above, for source waveform 3
kfildur4  =         kfilen4 / sr                            ; same as above, for source waveform 4

; original pitch for each waveform, use if they should be transposed individually
; can also be used as a "cycles per second" parameter for single cycle waveforms (assuming that the kwavfreq parameter has a value of 1.0)
kwavekey1 linseg    1, 30, 1, 4, 600, 3, 600, 2, 400, 11, 400, 0, 1
kwavekey2 linseg    440, 30, 440, 4, 1040, 3, 1040, 2, 1620, 12, 1620, 1, semitone(-5)
kwavekey3 linseg    440, 30, 440, 4, 2250, 3, 2250, 2, 2400, 12, 2400, 1, semitone(10)
kwavekey4 linseg    440, 30, 440, 4, 2450, 3, 2450, 2, 2800, 12, 2800, 1, semitone(-3)

; set original key dependant on waveform length (only for sampled waveforms, not for single cycle waves)
kwavekey1 =         (kwave1Single > 0 ? kwavekey1 : kwavekey1/kfildur1)
kwavekey2 =         (kwave2Single > 0 ? kwavekey2 : kwavekey2/kfildur2)
kwavekey3 =         (kwave3Single > 0 ? kwavekey3 : kwavekey3/kfildur3)
kwavekey4 =         (kwave4Single > 0 ? kwavekey4 : kwavekey4/kfildur4)

; time pointer (phase). This can be independent for each source waveform.
isamplepos1 =         0                                     ; initial phase for wave source 1
isamplepos2 =         0                                     ; initial phase for wave source 2
isamplepos3 =         0                                     ; initial phase for wave source 3
isamplepos4 =         0                                     ; initial phase for wave source 4

kTimeRate =         1                                       ; time pointer rate
asamplepos1 phasor    kTimeRate / kfildur1                  ; phasor from 0 to 1, scaled to the length of the first source waveform
asamplepos2 phasor    kTimeRate / kfildur2                  ; same as above, scaled for source wave 2
asamplepos3 phasor    kTimeRate / kfildur3                  ; same as above, scaled for source wave 3
asamplepos4 phasor    kTimeRate / kfildur4                  ; same as above, scaled for source wave 4

; mix initial phase and moving phase value (moving phase only for sampled waveforms, single cycle waveforms use static samplepos)
asamplepos1 =         asamplepos1*(1-kwave1Single) + isamplepos1
asamplepos2 =         asamplepos2*(1-kwave2Single) + isamplepos2
asamplepos3 =         asamplepos3*(1-kwave3Single) + isamplepos3
asamplepos4 =         asamplepos4*(1-kwave4Single) + isamplepos4

; other granular synthesis parameters

; amplitude
kdb       linseg    -3, 8, -3, 4, -10, 2.5, 0, 0.5, -2, 10, -2, 3, -6, 2, -6, 1.3, -2, 1.5, -5, 4, -2

kamp      =         ampdbfs(kdb)                            ; output amplitude
kfade     expseg    1, 56, 1, 0.4, 0.001                    ; fade out at end
kamp      =         kamp * kfade

; grain rate
kGrainRate linseg    12, 7, 12, 3, 8, 2, 60, 5, 110, 22, 110, 2, 14

; sync
kdevAmount linseg    0, 42, 0, 4, 1, 2, 1, 2, 0
async     probabilityClock kGrainRate                       ; asynchronous clock
async     =         async*kdevAmount                        ; Balance the weight of the sync pulse
agrainrate =         kGrainRate*(1-kdevAmount)              ; ... with the rate of the internal clock

; grain rate FM
kGrFmFreq =         kGrainRate/4                            ; FM freq for modulating the grainrate
kGrFmIndex =         0.0                                    ; FM index for modulating the grainrate (normally kept in a 0.0 to 1.0 range)
iGrFmWave =         giSine                                  ; FM waveform, for modulating the grainrate
aGrFmSig  oscil     kGrFmIndex, kGrFmFreq, iGrFmWave        ; audio signal for frequency modulation of grain rate
agrainrate =         kGrainRate + (aGrFmSig*kGrainRate)     ; add the modulator signal to the grain rate signal

; distribution
kdistribution =         0.0                                 ; grain random distribution in time
idisttab  ftgentmp  0, 0, 16, 16, 1, 16, -10, 0             ; probability distribution for random grain masking

; grain shape
kGrainDur linseg    2.5, 2, 2.5, 5, 1.0, 5, 5.0, 4, 1.0, 1, 0.8, 5, 0.2, 10, 0.8, 7, 0.8, 3, 0.1, 5, 0.1, 1, 0.2, 2, 0.3, 3, 2.5
kduration =         (kGrainDur*1000)/kGrainRate             ; grain dur in milliseconds, relative to grain rate

ienv_attack =         giSigmoRise                           ; grain attack shape (from table)
ienv_decay =         giSigmoFall                            ; grain decay shape (from table)
ksustain_amount linseg    0, 16, 0, 2, 0.9, 12, 0.9, 5, 0.2
ka_d_ratio linseg    0.5, 30, 0.5, 5, 0.25, 4, 0.25, 3, 0.1, 7, 0.1, 1, 0.5

kenv2amt  linseg    0, 30, 0, 5, 0.5

ienv2tab  =         giExpFall                               ; secondary grain shape (from table), enveloping the whole grain if used

; grain pitch (transpose, or "playback speed")
kwavfreq  =         1                                       ; transposition factor (playback speed) of audio inside grains,

; pitch sweep
ksweepshape =         0.75
iwavfreqstarttab ftgentmp  0, 0, 16, -2, 0, 0, 1            ; start freq scalers, per grain
iwavfreqendtab ftgentmp  0, 0, 16, -2, 0, 0, 1              ; end freq scalers, per grain

kStartFreq randh     1, kGrainRate                          ; random start frequency multiplier
kSweepAmount linseg    0, 7, 0, 3, 1, 1, 1, 4, 0
kStartFreq =         1+(kStartFreq*kSweepAmount)            ; offset, center multiplier at 1
          tablew    kStartFreq, 2, iwavfreqstarttab         ; write start freq multiplier to table

; FM of grain pitch (playback speed)
kPtchFmFreq =         440                                   ; FM freq, modulating waveform pitch
kPtchFmIndex =         0                                    ; FM index, modulating waveform pitch
iPtchFmWave =         giSine                                ; FM waveform, modulating waveform pitch
ifmamptab ftgentmp  0, 0, 16, -2, 0, 0, 1                   ; FM index scalers, per grain
ifmenv    =         giTriangleWin                           ; FM index envelope, over each grain (from table)
kPtchFmIndex =         kPtchFmIndex + (kPtchFmIndex*kPtchFmFreq*0.00001) ; FM index scaling formula
awavfm    oscil     kPtchFmIndex, kPtchFmFreq, iPtchFmWave  ; Modulator signal for frequency modulation inside grain

; trainlet parameters
icosine   =         giCosine                                ; needs to be a cosine wave to create trainlets
kTrainCpsLinkA linseg    0, 17, 0, 2, 1
kTrainCpsLink =         (kGrainDur*kTrainCpsLinkA)+(1-kTrainCpsLinkA) ; crossfade between static "1" and kGrainDur
kTrainCps =         kGrainRate/kTrainCpsLink                ; set cps equal to grain freq, creating a single cycle of a trainlet inside each grain
knumpartials =         16                                   ; number of partials in trainlet
kchroma   linseg    1, 14, 1, 3, 1.5, 2, 1.1

; masking
; gain masking table, amplitude for individual grains
igainmasks ftgentmp  0, 0, 16, -2, 0, 1, 1, 1

kgainmod  linseg    1, 19, 1, 1, 1, 3, 0.5, 1, 0.5, 6, 0.5, 7, 1
          tablew    kgainmod, 3, igainmasks                 ; write modified gain mask, every 2nd grain will get a modified amplitude

; channel masking table, output routing for individual grains (zero based, a value of 0.0 routes to output 1)
ichannelmasks ftgentmp  0, 0, 16, -2, 0, 3, 0.5, 0.5, 0.5, 0.5

kchanmodL linseg    0.5, 21, 0.5, 4, 0.5, 3, 0.0, 1, 0.0, 4, 0.0, 4, 0.5
kchanmodR linseg    0.5, 21, 0.5, 4, 0.5, 3, 1.0, 1, 1.0, 4, 1.0, 4, 0.5
; write modified channel mask, sequence of 4 grains, all starting out as panned to stereo center,
          tablew    kchanmodL, 2, ichannelmasks             ; the 1st grain moving left,
          tablew    kchanmodR, 4, ichannelmasks             ; the 3rd grain moving right,
; other grains stays at center.

; random masking (muting) of individual grains
krandommask linseg    0, 22, 0, 7, 0, 3, 0.5, 3, 0.0

; wave mix masking.
; Set gain per source waveform per grain,
; in groups of 5 amp values, reflecting source1, source2, source3, source4, and the 5th slot is for trainlet amplitude.
iwaveamptab ftgentmp  0, 0, 32, -2, 0, 0, 1, 0, 0, 0, 0

iwaveamptab1 ftgentmp  0, 0, 32, -2, 0, 0, 1, 0, 0, 0, 0    ; vocal sample
iwaveamptab2 ftgentmp  0, 0, 32, -2, 0, 0, 0, 1, 0, 0, 0    ; sine
iwaveamptab3 ftgentmp  0, 0, 32, -2, 0, 0, 0, 0, 0, 0, 1    ; trainlet
iwaveamptab4 ftgentmp  0, 0, 32, -2, 0, 0, 1, 0.5, 0.5, 0.4, 0 ; formant 'a'
iwaveamptab5 ftgentmp  0, 0, 32, -2, 0, 0, 1, 0.4, 0.3, 0.4, 0 ; formant 'e'
iwavetabs ftgentmp  0, 0, 8, -2, iwaveamptab1, iwaveamptab2, iwaveamptab3, iwaveamptab4, iwaveamptab5, iwaveamptab1, iwaveamptab2, iwaveamptab1
kwavemorf linseg    0, 4, 0, 3, 1, 4, 1, 5, 2, 14, 2, 5, 3, 2, 3, 2, 4, 8, 4, 1, 5, 1, 6, 1, 6, 1, 7
          ftmorf    kwavemorf, iwavetabs, iwaveamptab

; generate waveform crossfade automation (only enabled after 52 seconds, when we want to use the 2D X axis and Y axis method to mix sources)
kWaveX    linseg    0, 52, 0, 1, 0, 1, 1, 1, 1
kWaveY    linseg    0, 52, 0, 1, 1, 1, 1, 1, 0

          if kmorftime < 52 kgoto skipXYwavemix
; calculate gain for 4 sources from XY position
kwgain1   limit     ((1-kWaveX)*(1-kWaveY)), 0, 1
kwgain2   limit     (kWaveX*(1-kWaveY)), 0, 1
kwgain3   limit     ((1-kWaveX)*kWaveY), 0, 1
kwgain4   limit     (kWaveX*kWaveY), 0, 1

; write to wave mix mask table
          tablew    kwgain1, 2, iwaveamptab
          tablew    kwgain2, 3, iwaveamptab
          tablew    kwgain3, 5, iwaveamptab
          tablew    kwgain4, 4, iwaveamptab
skipXYwavemix:

; system parameter
imax_grains =         100                                   ; max number of grains per k-period

a1, a2, a3, a4, a5, a6, a7, a8 partikkel agrainrate, kdistribution, idisttab, async, kenv2amt, ienv2tab, ienv_attack, \
                      ienv_decay, ksustain_amount, ka_d_ratio, kduration, kamp, igainmasks, kwavfreq, ksweepshape, \
                      iwavfreqstarttab, iwavfreqendtab, awavfm, ifmamptab, ifmenv, icosine, kTrainCps, knumpartials, \
                      kchroma, ichannelmasks, krandommask, kwaveform1, kwaveform2, kwaveform3, kwaveform4, \
                      iwaveamptab, asamplepos1, asamplepos2, asamplepos3, asamplepos4, kwavekey1, kwavekey2, \
                      kwavekey3, kwavekey4, imax_grains

          outs      a1, a2

          endin
</CsInstruments>
<CsScore>
;   start  dur
i 1 0 40
</CsScore>
</CsoundSynthesizer>
