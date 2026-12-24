<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; glasgow-ee.csd: Ee
; Stuart Brown. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; CENTRE FOR MUSIC TECHNOLOGY - GLASGOW UNIVERSITY
; SOFTWARE SYNTHESIS AND COMPOSITION SYSTEMS
; TUTOR: DR MIRANDA
; STUDENT NAME: STUART BROWN
; INSTRUMENT: EE.ORC
; A CSOUND INSTRUMENT WHICH USES SUBRACTIVE SYNTHESIS TO PRODUCE A
; SIMPLIFIED PHYSICAL MODEL OF THE HUMAN VOCAL TRACT. IT CONSISTS
; OF A VOICING SOURCE, A NOISE SOURCE, PARALLEL AND SERIAL
; FILTERS AND AN OVERALL AMPLITUDE ENVELOPE.
; THE INSTRUMENT IS CAPABLE OF PRODUCING THE VOWEL SOUNDS /A/, /E/, /O/, /U/,
; CAPITAL /I/, AND THE "WORDS" /WA/,/WE/, AND /OW/, THROUGH A COMBINATION
; OF THE ABOVE VOWELS. ANY OF THESE 8 SOUNDS CAN BE SELECTED USING AN
; 8 POSITION "SWITCH" (p19) IN THE SCORE FILE
; THIS PARTICULAR INSTRUMENT USES AN ENVELOPE TO VARY THE FUNDAMENTAL
; FREQUENCY
; FORMANT FREQUENCIES, BANDWIDTHS, AND AMPLITUDES ARE SET IT IN THE
; ORCHESTRA FILE FOR THE INDIVIDUAL VOWELS AS THESE ARE ALL CONSTANT VALUES.
; THE FUNDAMENTAL FREQUENCY, VIBRATO RATE, AMPLITUDE OF ASPIRATION,
; AMPLITUDE ENVELOPE PARAMETERS, AND SWITCHES FOR VOWEL SOUND SELECTION,
; MALE/FEMALE VOICE AND AMPLITUDE MODULATION OF NOISE SOURCES CAN BE SET
; VIA THE P VARIABLES IN THE SCORE FILE.
garvbsig  init      0

; INSTRUMENT 1

          instr     1
; PARAMETERS FOR VOWEL  /A/

; SERIAL FILTERS
if1a      =         622.25                ; 1st FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
ibw1a     =         80                    ; 1st FORMANT'S BANDWIDTH (Hz)
if2a      =         1028                  ; 2nd FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
ibw2a     =         90                    ; 2nd FORMANT'S BANDWIDTH (Hz)
if3a      =         2650                  ; 3rd FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
ibw3a     =         120                   ; 3rd FORMANT'S BANDWIDTH (Hz)
if4a      =         2900                  ; 4th FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
ibw4a     =         130                   ; 4th FORMANT'S BANDWIDTH (Hz)
if5a      =         3250                  ; 5th FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
ibw5a     =         140                   ; 5th FORMANT'S BANDWIDTH (Hz)

; PARALLEL FILTERS
ia2a      =         ampdb(64)             ; 2nd FORMANT'S AMPLITUDE IN dB
ia3a      =         ampdb(63)             ; 3rd FORMANT'S AMPLITUDE IN dB
ia4a      =         ampdb(62)             ; 4th FORMANT'S AMPLITUDE IN dB
ia5a      =         ampdb(48)             ; 5th FORMANT'S AMPLITUDE IN dB
iaba      =         ampdb(10)             ; BYPASS AMPLITUDE IN dB

; PARAMETERS FOR VOWEL  /E/

; SERIAL FILTERS
if1e      =         400                   ; 1st FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
ibw1e     =         70                    ; 1st FORMANT'S BANDWIDTH (Hz)
if2e      =         1700                  ; 2nd FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
ibw2e     =         80                    ; 2nd FORMANT'S BANDWIDTH (Hz)
if3e      =         2600                  ; 3rd FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
ibw3e     =         100                   ; 3rd FORMANT'S BANDWIDTH (Hz)
if4e      =         3200                  ; 4th FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
ibw4e     =         120                   ; 4th FORMANT'S BANDWIDTH (Hz)
if5e      =         3580                  ; 5th FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
ibw5e     =         120                   ; 5th FORMANT'S BANDWIDTH (Hz)

; PARALLEL FILTERS
ia2e      =         ampdb(56)             ; 2nd FORMANT'S AMPLITUDE IN dB
ia3e      =         ampdb(58)             ; 3rd FORMANT'S AMPLITUDE IN dB
ia4e      =         ampdb(54)             ; 4th FORMANT'S AMPLITUDE IN dB
ia5e      =         ampdb(50)             ; 5th FORMANT'S AMPLITUDE IN dB
iabe      =         ampdb(10)             ; BYPASS AMPLITUDE IN dB

; PARAMETERS FOR VOWEL  /O/

; SERIAL FILTERS
if1o      =         400                   ; 1st FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
ibw1o     =         40                    ; 1st FORMANT'S BANDWIDTH (Hz)
if2o      =         800                   ; 2nd FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
ibw2o     =         80                    ; 2nd FORMANT'S BANDWIDTH (Hz)
if3o      =         2600                  ; 3rd FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
ibw3o     =         100                   ; 3rd FORMANT'S BANDWIDTH (Hz)
if4o      =         2800                  ; 4th FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
ibw4o     =         120                   ; 4th FORMANT'S BANDWIDTH (Hz)
if5o      =         3000                  ; 5th FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
ibw5o     =         120                   ; 5th FORMANT'S BANDWIDTH (Hz)

; PARALLEL FILTERS
ia2o      =         ampdb(60)             ; 2nd FORMANT'S AMPLITUDE IN dB
ia3o      =         ampdb(58)             ; 3rd FORMANT'S AMPLITUDE IN dB
ia4o      =         ampdb(58)             ; 4th FORMANT'S AMPLITUDE IN dB
ia5o      =         ampdb(44)             ; 5th FORMANT'S AMPLITUDE IN dB
iabo      =         ampdb(10)             ; BYPASS AMPLITUDE IN dB

; PARAMETERS FOR VOWEL  /U/

; SERIAL FILTERS
if1u      =         350                   ; 1st FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
ibw1u     =         40                    ; 1st FORMANT'S BANDWIDTH (Hz)
if2u      =         600                   ; 2nd FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
ibw2u     =         60                    ; 2nd FORMANT'S BANDWIDTH (Hz)
if3u      =         2700                  ; 3rd FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
ibw3u     =         100                   ; 3rd FORMANT'S BANDWIDTH (Hz)
if4u      =         2900                  ; 4th FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
ibw4u     =         120                   ; 4th FORMANT'S BANDWIDTH (Hz)
if5u      =         3300                  ; 5th FORMANT'S PASSBAND CENTRE FREQUENCY (Hz)
ibw5u     =         120                   ; 5th FORMANT'S BANDWIDTH (Hz)

; PARALLEL FILTERS
ia2u      =         ampdb(50)             ; 2nd FORMANT'S AMPLITUDE IN dB
ia3u      =         ampdb(53)             ; 3rd FORMANT'S AMPLITUDE IN dB
ia4u      =         ampdb(56)             ; 4th FORMANT'S AMPLITUDE IN dB
ia5u      =         ampdb(44)             ; 5th FORMANT'S AMPLITUDE IN dB
iabu      =         ampdb(10)             ; BYPASS AMPLITUDE IN dB

; THE FOLLOWING CODE SETS THE VOWEL OR COMBINATION OF VOWELS TO BE USED
; DEPENDING ON THE VALUE OF p19 IN THE SCORE FILE

          if p19 = 0 goto vowela          ; SETS THE VOWEL TO /A/
          if p19 = 1 goto vowele          ; SETS THE VOWEL TO /E/
          if p19 = 2 goto vowelo          ; SETS THE VOWEL TO /O/
          if p19 = 3 goto vowelu          ; SETS THE VOWEL TO /U/
          if p19 = 4 goto vowelatoe       ; SETS A VOWEL CHANGE FROM /A/ TO /E/ = /I/
          if p19 = 5 goto vowelotoa       ; SETS A VOWEL CHANGE FROM /O/ TO /A/ = "WA"
          if p19 = 6 goto vowelatoo       ; SETS A VOWEL CHANGE FROM /A/ TO /O/ = "OW"
          if p19 = 7 goto vowelutoe       ; SETS A VOWEL CHANGE FROM /U/ TO /E/ = "WE"

; IF p19 = 0 SET PARAMETER VALUES FOR VOWEL /A/

vowela:

; SERIAL FILTERS
kf1       =         if1a
kbw1      =         ibw1a
kf2       =         if2a
kbw2      =         ibw2a
kf3       =         if3a
kbw3      =         ibw3a
kf4       =         if4a
kbw4      =         ibw4a
kf5       =         if5a
kbw5      =         ibw5a

; PARALLEL FILTERS
ka2       =         ia2a
ka3       =         ia3a
ka4       =         ia4a
ka5       =         ia5a
kab       =         iaba

          goto generalpar                 ; THEN GO TO INITIALISATION OF NON VOWEL SPECIFIC PARAMETERS

; IF p19 = 1 SET PARAMETER VALUES FOR VOWEL /E/

vowele:

; Serial Filters
kf1       =         if1e
kbw1      =         ibw1e
kf2       =         if2e
kbw2      =         ibw2e
kf3       =         if3e
kbw3      =         ibw3e
kf4       =         if4e
kbw4      =         ibw4e
kf5       =         if5e
kbw5      =         ibw5e

; PARALLEL FILTERS
ka2       =         ia2e
ka3       =         ia3e
ka4       =         ia4e
ka5       =         ia5e
kab       =         iabe

          goto generalpar                 ; THEN GO TO INITIALISATION OF NON VOWEL SPECIFIC PARAMETERS

; IF p19 = 2 SET PARAMETER VALUES FOR VOWEL /O/

vowelo:

; SERIAL FILTERS
kf1       =         if1o
kbw1      =         ibw1o
kf2       =         if2o
kbw2      =         ibw2o
kf3       =         if3o
kbw3      =         ibw3o
kf4       =         if4o
kbw4      =         ibw4o
kf5       =         if5o
kbw5      =         ibw5o

; PARALLEL FILTERS
ka2       =         ia2o
ka3       =         ia3o
ka4       =         ia4o
ka5       =         ia5o
kab       =         iabo

          goto generalpar                 ; THEN GO TO INITIALISATION OF NON VOWEL SPECIFIC PARAMETERS

; IF p19 = 3 SET PARAMETER VALUES FOR VOWEL /U/

vowelu:

; SERIAL FILTERS
kf1       =         if1u
kbw1      =         ibw1u
kf2       =         if2u
kbw2      =         ibw2u
kf3       =         if3u
kbw3      =         ibw3u
kf4       =         if4u
kbw4      =         ibw4u
kf5       =         if5u
kbw5      =         ibw5u

; PARALLEL FILTERS
ka2       =         ia2u
ka3       =         ia3u
ka4       =         ia4u
ka5       =         ia5u
kab       =         iabu

          goto generalpar                 ; THEN GO TO INITIALISATION OF NON VOWEL SPECIFIC PARAMETERS

; IF p19 = 4 SET UP ENVELOPES TO GIVE
; A CHANGE IN VOWEL FROM /A/ TO /E/ = CAPITAL LETTER /I/

vowelatoe:

; SERIAL FILTERS
kenvf1ae  linseg    if1a, p3, if1e
kf1       =         kenvf1ae
kenvbw1ae linseg    ibw1a, p3, ibw1e
kbw1      =         kenvbw1ae
kenvf2ae  linseg    if2a, p3, if2e
kf2       =         kenvf2ae
kenvbw2ae linseg    ibw2a, p3, ibw2e
kbw2      =         kenvbw2ae
kenvf3ae  linseg    if3a, p3, if3e
kf3       =         kenvf3ae
kenvbw3ae linseg    ibw3a, p3, ibw3e
kbw3      =         kenvbw3ae
kenvf4ae  linseg    if4a, p3, if4e
kf4       =         kenvf4ae
kenvbw4ae linseg    ibw4a, p3, ibw4e
kbw4      =         kenvbw4ae
kenvf5ae  linseg    if5a, p3, if5e
kf5       =         kenvf5ae
kenvbw5ae linseg    ibw5a, p3, ibw5e
kbw5      =         kenvbw5ae

; PARALLEL FILTERS
kenva2ae  linseg    ia2a, p3, ia2e
ka2       =         kenva2ae
kenva3ae  linseg    ia3a, p3, ia3e
ka3       =         kenva3ae
kenva4ae  linseg    ia4a, p3, ia4e
ka4       =         kenva4ae
kenva5ae  linseg    ia5a, p3, ia5e
ka5       =         kenva5ae
kenvabae  linseg    iaba, p3, iabe
kab       =         kenvabae

          goto generalpar                 ; THEN GO TO INITIALISATION OF NON VOWEL SPECIFIC PARAMETERS

; IF p19 = 5 SET UP ENVELOPES TO GIVE
; A CHANGE IN VOWEL FROM /O/ TO /A/  =  "WA"

vowelotoa:

; SERIAL FILTERS
kenvf1oa  linseg    if1o, p3*0.3, if1a, p3*0.7, if1a
kf1       =         kenvf1oa
kenvbw1oa linseg    ibw1o, p3*0.3, ibw1a, p3*0.7, ibw1a
kbw1      =         kenvbw1oa
kenvf2oa  linseg    if2o, p3*0.3, if2a, p3*0.7, if2a
kf2       =         kenvf2oa
kenvbw2oa linseg    ibw2o, p3*0.3, ibw2a, p3*0.7, ibw2a
kbw2      =         kenvbw2oa
kenvf3oa  linseg    if3o, p3*0.3, if3a, p3*0.7, if3a
kf3       =         kenvf3oa
kenvbw3oa linseg    ibw3o, p3*0.3, ibw3a, p3*0.7, ibw3a
kbw3      =         kenvbw3oa
kenvf4oa  linseg    if4o, p3*0.3, if4a, p3*0.7, if4a
kf4       =         kenvf4oa
kenvbw4oa linseg    ibw4o, p3*0.3, ibw4a, p3*0.7, ibw4a
kbw4      =         kenvbw4oa
kenvf5oa  linseg    if5o, p3*0.3, if5a, p3*0.7, if5a
kf5       =         kenvf5oa
kenvbw5oa linseg    ibw5o, p3*0.3, ibw5a, p3*0.7, ibw5a
kbw5      =         kenvbw5oa

; PARALLEL FILTERS
kenva2oa  linseg    ia2o, p3*0.3, ia2a, p3*0.7, ia2a
ka2       =         kenva2oa
kenva3oa  linseg    ia3o, p3*0.3, ia3a, p3*0.7, ia3a
ka3       =         kenva3oa
kenva4oa  linseg    ia4o, p3*0.3, ia4a, p3*0.7, ia4a
ka4       =         kenva4oa
kenva5oa  linseg    ia5o, p3*0.3, ia5a, p3*0.7, ia5a
ka5       =         kenva5oa
kenvaboa  linseg    iabo, p3*0.3, iaba, p3*0.7, iaba
kab       =         kenvaboa

          goto generalpar                 ; THEN GO TO INITIALISATION OF NON VOWEL SPECIFIC PARAMETERS

; IF p19 = 6 SET UP ENVELOPES TO GIVE
; A CHANGE IN VOWEL FROM /A/ TO /O/   = "OW"

vowelatoo:

; SERIAL FILTERS
kenvf1ao  linseg    if1a, p3, if1o
kf1       =         kenvf1ao
kenvbw1ao linseg    ibw1a, p3, ibw1o
kbw1      =         kenvbw1ao
kenvf2ao  linseg    if2a, p3, if2o
kf2       =         kenvf2ao
kenvbw2ao linseg    ibw2a, p3, ibw2o
kbw2      =         kenvbw2ao
kenvf3ao  linseg    if3a, p3, if3o
kf3       =         kenvf3ao
kenvbw3ao linseg    ibw3a, p3, ibw3o
kbw3      =         kenvbw3ao
kenvf4ao  linseg    if4a, p3, if4o
kf4       =         kenvf4ao
kenvbw4ao linseg    ibw4a, p3, ibw4o
kbw4      =         kenvbw4ao
kenvf5ao  linseg    if5a, p3, if5o
kf5       =         kenvf5ao
kenvbw5ao linseg    ibw5a, p3, ibw5o
kbw5      =         kenvbw5ao

; PARALLEL FILTERS
kenva2ao  linseg    ia2a, p3, ia2o
ka2       =         kenva2ao
kenva3ao  linseg    ia3a, p3, ia3o
ka3       =         kenva3ao
kenva4ao  linseg    ia4a, p3, ia4o
ka4       =         kenva4ao
kenva5ao  linseg    ia5a, p3, ia5o
ka5       =         kenva5ao
kenvabao  linseg    iaba, p3, iabo
kab       =         kenvabao

          goto generalpar                 ; THEN GO TO INITIALISATION OF NON VOWEL SPECIFIC PARAMETERS

; IF p19 = 7 SET UP ENVELOPES TO GIVE
; A CHANGE IN VOWEL FROM /U/ TO /E/    = "WE"

vowelutoe:

; SERIAL FILTERS
kenvf1ue  linseg    if1u, p3*0.3, if1e, p3*0.7, if1e
kf1       =         kenvf1ue
kenvbw1ue linseg    ibw1u, p3*0.3, ibw1e, p3*0.7, ibw1e
kbw1      =         kenvbw1ue
kenvf2ue  linseg    if2u, p3*0.3, if2e, p3*0.7, if2e
kf2       =         kenvf2ue
kenvbw2ue linseg    ibw2u, p3*0.3, ibw2e, p3*0.7, ibw2e
kbw2      =         kenvbw2ue
kenvf3ue  linseg    if3u, p3*0.3, if3e, p3*0.7, if3e
kf3       =         kenvf3ue
kenvbw3ue linseg    ibw3u, p3*0.3, ibw3e, p3*0.7, ibw3e
kbw3      =         kenvbw3ue
kenvf4ue  linseg    if4u, p3*0.3, if4e, p3*0.7, if4e
kf4       =         kenvf4ue
kenvbw4ue linseg    ibw4u, p3*0.3, ibw4e, p3*0.7, ibw4e
kbw4      =         kenvbw4ue
kenvf5ue  linseg    if5u, p3*0.3, if5e, p3*0.7, if5e
kf5       =         kenvf5ue
kenvbw5ue linseg    ibw5u, p3*0.3, ibw5e, p3*0.3, ibw5e
kbw5      =         kenvbw5ue

; PARALLEL FILTERS
kenva2ue  linseg    ia2u, p3*0.3, ia2e, p3*0.7, ia2e
ka2       =         kenva2ue
kenva3ue  linseg    ia3u, p3*0.3, ia3e, p3*0.7, ia3e
ka3       =         kenva3ue
kenva4ue  linseg    ia4u, p3*0.3, ia4e, p3*0.7, ia4e
ka4       =         kenva4ue
kenva5ue  linseg    ia5u, p3*0.3, ia5e, p3*0.7, ia5e
ka5       =         kenva5ue
kenvabue  linseg    iabu, p3*0.3, iabe, p3*0.7, iabe
kab       =         kenvabue

          goto generalpar                 ; THEN GO TO INITIALISATION OF NON VOWEL SPECIFIC PARAMETERS

; GENERAL PARAMETERS (SET BY p VARIABLES OR INDEPENDENT OF VOWEL SELECTION)

generalpar:

; VOICING SOURCE
kf0       =         cpspch(p4)            ; FUNDAMENTAL FREQUENCY (NOTE VALUE)
kbgp      =         2*kf1                 ; LPF'S CUTOFF FREQUENCY (Hz) - PARALLEL FILTERS (= 2*kf1)
kbgs      =         2*kbgp                ; LPF'S CUTOFF FREQUENCY (Hz) - SERIAL FILTERS (= 2*kbgp)
kav       =         ampdb(86)             ; AMPLITUDE OF NORMAL VOICING SOURCE (dB)
kqs       =         ampdb(80)             ; AMPLITUDE OF QUASI-SINUSOIDAL VOICING SOURCE (dB)
kvr       =         p5                    ; VIBRATO RATE (Hz)

; NOISE SOURCE
kah       =         ampdb(p6)             ; AMPLITUDE OF ASPIRATION SIGNAL (dB)

; ENVELOPE PARAMETERS
idur      =         p3                    ; TOTAL NOTE DURATION
iatck     =         p7                    ; ATTACK BEGIN VALUE
ia        =         p8                    ; ATTACK DURATION AS PERCENTAGE OF TOTAL DURATION
idecay    =         p9                    ; DECAY BEGIN VALUE
id        =         p10                   ; DECAY DURATION AS PERCENTAGE OF TOTAL DURATION
isust     =         p11                   ; SUSTAIN BEGIN VALUE
is        =         p12                   ; SUSTAIN DURATION AS PERCENTAGE OF TOTAL DURATION
irels     =         p13                   ; RELEASE BEGIN VALUE
ir        =         p14                   ; RELEASE DURATION AS PERCENTAGE OF TOTAL DURATION
iend      =         p15                   ; RELEASE END VALUE

; MAIN INSTRUMENT

; JITTER
kpitch    linseg    1, idur*0.8, 1, idur*0.2, 0.2 ; PITCH ENVELOPE FOR FUNDAMENTAL FREQUENCY
krnd1     randi     .02, .05              ; THREE RANDOM
krnd2     randi     .02, .111             ; GENERATORS
krnd3     randi     .02, 1.219            ; SUMMED AND THEN USED
ksum      =         krnd1+krnd2+krnd3     ; TO VARY THE FUNDAMENTAL FREQUENCY
kfnd      =         (kf0+(kf0*ksum))*kpitch ; RANDOMLY BETWEEN PLUS AND MINUS 6%

; VIBRATO
kaw       rand      .03                   ; VIBRATO WIDTH SET TO VARY BETWEEN
kaw       =         abs(kaw)+.03          ; 3% AND 6% OF THE FUNDAMENTAL FREQUENCY
kvib      oscil     (kfnd*kaw), kvr, 1    ; VIBRATO RATE = kvr
kfund     =         kvib+kfnd             ; VIBRATO ADDED TO FUNDAMENTAL FREQUENCY

; VOICING SOURCE
knh       =         int(11025/kf0)
apulsev   buzz      kav, kfund, knh, 1    ; PULSE GENERATOR - NORMAL VOICING
apulseqv  buzz      kqs, kfund, knh, 1    ; PULSE GENERATOR - QUASI-SINUSOIDAL VOICING
alpfgv    reson     apulsev, 0, kbgp*1.414, 1 ; LOW PASS FILTERS
alpfgqv   reson     apulseqv, 0, kbgp*1.414, 1 ; FOR SMOOTHING
alpfqs    reson     alpfgqv, 0, kbgs*1.414, 1 ;
anv       balance   alpfgv, apulsev       ; NORMAL
aqsv      balance   alpfqs, apulseqv      ; AND QUASI-SINUSOIDAL
avoicing  =         anv+aqsv              ; VOICING COMBINED

; NOISE SOURCE
arnd      rand      1                     ; RANDOM GENERATOR
          if p17=0 goto nomodfric
amodf     oscil     .5, kfund, 2          ; AM FRICATIVE NOISE
afric     =         (.5*arnd)+amodf
          goto doaspir

nomodfric:                                ; NON-AM FRICATIVE NOISE
afric     =         arnd

doaspir:
kah       =         kah/2                 ; AM ASPIRATION NOISE
          if p18=0 goto nomodaspir
amodh     oscil     kah, kfund, 2
aspir     =         (kah*arnd)+amodh
          goto transfunc

nomodaspir:                               ; NON-AM ASPIRATION NOISE
aspir     =         kah*arnd*2
transfunc:

; SERIAL FILTERS
abrfzc    =         avoicing+aspir
abpf1c    reson     abrfzc, kf1, kbw1, 1  ; 1st FORMANT
abpf2c    reson     abpf1c, kf2, kbw2, 1  ; 2nd FORMANT
abpf3c    reson     abpf2c, kf3, kbw3, 1  ; 3rd FORMANT
abpf4c    reson     abpf3c, kf4, kbw4, 1  ; 4th FORMANT
          if p16=1 goto male
abpf5c    =         abpf4c
          goto balancing
male:
abpf5c    reson     abpf4c, kf5, kbw5, 1  ; 5th FORMANT

balancing:
acascout  balance   abpf5c, avoicing+aspir ; OUTPUT OF SERIAL FILTERS

; PARALLEL FILTERS
abpf2p    reson     afric*ka2, kf2, kbw2, 1 ; 2nd FORMANT
abpf3p    reson     afric*ka3, kf3, kbw3, 1 ; 3rd FORMANT
abpf4p    reson     afric*ka4, kf4, kbw4, 1 ; 4th FORMANT
abpf5p    reson     afric*ka5, kf5, kbw5, 1 ; 5th FORMANT
abypass   =         afric*kab             ; BYPASS
aparout   =         abpf2p+abpf3p+abpf4p+abpf5p+abypass ; OUTPUT OF PARALLEL FILTERS

; ENVELOPE
kenv      linseg    iatck, ia*idur, idecay, id*idur, isust, is*idur, irels, ir*idur, iend
aout      =         (acascout+aparout)*kenv
          outall    aout/39010
garvbsig  =         garvbsig + aout*p20   ; SEND SIGNAL TO instr2
; p20= RVB GAIN
          endin

; INSTRUMENT 2 : REVERB
          instr     2
asig      reverb    garvbsig, p4
          outall    asig/39010
garvbsig  =         0

          endin
</CsInstruments>
<CsScore>
; Centre for music technology - glasgow university
; Software synthesis and composition systems
; TUTOR: DR MIRANDA
; STUDENT NAME: STUART BROWN
; SCORE FOR: EE.ORC

f 1 0 4096 10 1
f 2 0 4096 10 1
; pfields

; p2 (start) = Start time of the sound event (beat of bar)
; p3 (duration) = Duration of the sound event in crotchets
; p4 (f0) = Note value for the fundamental frequency of the sound
; p5 (vr) = Vibrato rate in Hz

; Noise Source:
; p6 (ah) = Amplitude of aspiration signal

; Envelope:
; p7 (atck) = Attack begin value between 0 and 1
; p8 (a) = Attack duration as percentage of total duration (p3)
; p9 (decay) = Decay begin value between 0 and 1
; p10 (d) = Decay duration as percentage of total duration (p3)
; p11 (sust) = Sustain begin value between 0 and 1
; p12 (s) = Sustain duration as percentage of total duration (p3)
; p13 (rels) = Release begin value between 0 and 1
; p14 (r) = Release duration as percentage of total duration (p3)
; p15 (end) = Release end value between 0 and 1

; Switches:
; p16 (sw1) = (ON) means sex is male or (OFF) for female
; p17 (sw2) = (ON) means amplitude modulation of fricative noise
; p18 (sw3) = (ON) means amplitude modulation of aspiration noise
; p19 (sw4) = 8 position vowel/"word" select switch, function shown below below:
; <VOWEL SOUNDS> <"words">
;   0     1     2     3       4            5        6        7
; /a / /e/ /o/ /u/ capital /I/ "wa" "ow" "we"
; (a->e) (o->a) (a->o) (u->e)

; p20 = reverb gain

i 1 0 10 10.08 100 50 0 0.2 1 0.05 0.9 0.60 0.85 0.15 0 1 1 1 4 0.2

i 1 0 10 6.07 100 50 0 0.2 1 0.05 0.9 0.60 0.85 0.15 0 1 1 1 5 0.2

; reverb
; p1=instr
; p2=start
; p3=dur
; p4=rvb time

i 2 0 11 0.5
e
</CsScore>
</CsoundSynthesizer>
