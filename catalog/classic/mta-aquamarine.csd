<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-aquamarine.csd: Aquamarine: A Whole Chain
; Jonathan Walter. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE KNOBS
gkVerbFilter init      0                  ; Reverb: On
gkThreshold init      -15                 ; Threshold, -50 to 0
gkRatio   init      4                     ; Ratio, 1 to 10
gkCompDryWet init      0                  ; Compressor dry wet, 0 to 1
gkMakeupGain init      1                  ; Makeup gain, 0.2 to 3
gkDrive   init      2                     ; Distortion: Drive, 1 to 11
gkDistDryWet init      1                  ; Distortion: Dry wet, 0 to 1
gkNoiseFloor init      -100               ; Noise floor, -120 to -60
gkLowCut  init      100                   ; Low cut, 20 to 200
gkCrush   init      1                     ; Crush, 1 to 5
gkHighCut init      15000                 ; High cut, 2000 to 20000
gkCompression init      0.5               ; Compression, 0 to 1
gkHighPass init      250                  ; High pass, 0 to 1000
gkLowPass init      5000                  ; Low pass, 800 to 20000
gkDelayDryWet init      0.3               ; Delay: Dry wet, 0 to 1
gkDelayDistAmt init      0                ; Delay: Distortion amount, 0 to 1
gkDelayPreGain init      2.7              ; Delay: Pre gain, 1 to 5
gkReverb  init      0.5                   ; Reverb: Reverb, 0 to 1
gkFeedback init      0.5                  ; Feedback, 0 to 0.995
gkLowPassQ init      2                    ; Low pass Q, 0 to 6
gkHighPassQ init      2                   ; High pass Q, 0 to 6
gkShape   init      0                     ; Shape, 0 to 1
gkTempoSync init      0                   ; Sync
gkDelayLink init      0                   ; Delay: Link
gkModAmount init      0.1                 ; Modulator: Modulation amount, 0 to 3
gkModFrequency init      2                ; Modulator: Frequency, 0.01 to 10
gkPhasorFreq init      0.5                ; Phasor frequency, 0 to 1
gkPreDelay init      0.02                 ; Pre delay, 0.002 to 0.25
gkReverbSize init      0.9                ; Reverb: Size, 0 to 1
gkVerbDryWet init      0.2                ; Reverb: Dry wet, 0 to 1
gkVerbHPF init      250                   ; Reverb: Highpass, 20 to 2000
gkVerbLPF init      6000                  ; Reverb: Lowpass, 300 to 20000
gkGain    init      1                     ; Gain, 0 to 1
gkDryWet  init      1                     ; Dry wet, 0 to 1
gkDistType init      1                    ; Distortion: Type, 1 to 4: Saturation | Overdrive | Fuzz | Lofi
gkCompBypass init      0                  ; Compressor bypass
gkDistBypass init      0                  ; Distortion: Bypass
gkSubDivisionL init      1                ; Sub division L, 1 to 9: 1n | 1 2n | 1 4nd | 1 4n | 1 8nd | 1 8n | 1 16nd | 1 16n | 1 32n
gkSubDivisionR init      1                ; Sub division R, 1 to 9: 1n | 1 2n | 1 4nd | 1 4n | 1 8nd | 1 8n | 1 16nd | 1 16n | 1 32n
gkDelayTimeL init      0.125              ; Delay: Time L, 0 to 2.5
gkDelayTimeR init      0.125              ; Delay: Time R, 0 to 2.5
gkDelayBypass init      0                 ; Delay: Bypass
gkFilterOrder init      1                 ; Filter order, 1 to 3: Feed | In | Out
gkPitch   init      3                     ; Pitch, 1 to 3
gkShimmerAmt init      0                  ; Shimmer amount, 0 to 1
gkReverbBypass init      0                ; Reverb: Bypass
gkReverbType init      1                  ; Reverb: Type, 1 to 2: Plate | Room
gifn4     ftgen     0, 0, 4, -7, -1, 3, 1 ; bit redux

          instr     1

kvbang    changed   gkVerbFilter

          if gkVerbFilter == 0 then       ; view toggle

          else

          endif
; variables
kporttime =         0.01                  ; easy to change port time of knobs
kctf      =         20                    ; HPF on input

; compressor
kthresh   =         gkThreshold
kthresh   portk     kthresh, kporttime
kratio    =         gkRatio
kratio    portk     kratio, kporttime
; katk chnget "Attack"
katk      =         0.025
krel      =         0.2
; krel chnget "Release"
kcompdw   =         gkCompDryWet
kcompdw   portk     kcompdw, kporttime
kmk       =         gkMakeupGain
kmk       portk     kmk, kporttime
; distortion
ksat      =         gkDrive
ksat      portk     ksat, kporttime
kshape1   =         0
kshape2   =         kshape1
kdist     =         gkDistDryWet
kdist     portk     kdist, kporttime
kgate     =         gkNoiseFloor
kgate     portk     kgate, kporttime
kdctf     =         gkLowCut
kdctf     portk     kdctf, kporttime
kcrush    =         gkCrush
kcrush    portk     kcrush, kporttime
kdlpf     =         gkHighCut
kdlpf     portk     kdlpf, kporttime
kcomp     =         gkCompression
kcomp     portk     kcomp, kporttime
kbits     =         12

; delay
khpcf     =         gkHighPass            ; hpf cutoff freq
khpcf     portk     khpcf, kporttime
klpcf     =         gkLowPass             ; lpf cutoff freq
klpcf     portk     klpcf, kporttime
kdly      =         gkDelayDryWet         ; delay dry/wet
kdly      portk     kdly, kporttime
kdelmix   =         gkDelayDistAmt        ; distortion mix in delay line
kdelmix   portk     kdelmix, kporttime
kdelmix   =         kdelmix * 0.1
kdelgain  =         gkDelayPreGain
kdelgain  portk     kdelgain, kporttime
kverbmix  =         gkReverb
kverbmix  portk     kverbmix, kporttime
kfdbk     =         gkFeedback
kfdbk     portk     kfdbk, kporttime
kbpm      chnget    "HOST_BPM"            ; get BPM from DAW
kbps      divz      60, kbpm, 1           ; safely divide BPM to BPS (per second)
klpq      =         gkLowPassQ
klpq      portk     klpq, kporttime
khpq      =         gkHighPassQ
khpq      portk     khpq, kporttime
kshape    =         gkShape
kshape    portk     kshape, kporttime
kshape    =         abs(kshape - 1)
; triggers
; kreset changed kfdbk
ksnc      changed   gkTempoSync
klnk      changed   gkDelayLink
; if kreset==1 then
; reinit RESTART
; endif
          if klnk==1 then
          reinit    RESTART
          endif
; LFO
kamp      =         gkModAmount
kamp      portk     kamp, kporttime
kcps      =         gkModFrequency
kcps      portk     kcps, kporttime
alfo      lfo       kamp*0.01, kcps

; Phasor
kphs      =         gkPhasorFreq
; reverb
kpre      =         gkPreDelay
kpre      portk     kpre, kporttime*10
ksize     =         gkReverbSize
ksize     portk     ksize, kporttime
kHFDamp   =         .9
kverb     =         gkVerbDryWet
kverb     portk     kverb, kporttime
khpctf    =         gkVerbHPF
khpctf    portk     khpctf, kporttime
klpctf    =         gkVerbLPF
klpctf    portk     klpctf, kporttime
; mix
kgain     =         gkGain
kgain     portk     kgain, kporttime
kgain     =         ((20^kgain)-1)/(20-1)
kdw       =         gkDryWet              ; overall dry/wet
kdw       portk     kdw, kporttime

; inputs
ainL      diskin2   "drumloop.aif", 1, 0, 1 ; THE LIVE INPUT
aOwnR_1   =         ainL
ainR      diskin2   "drumloop.aif", 1, 0, 1 ; THE LIVE INPUT
aOwnR_2   =         ainR
asigL     K35_hpf   ainL, kctf, 1.5
asigR     K35_hpf   ainR, kctf, 1.5

ktype     =         gkDistType
kdbang1   changed   ktype

          if gkCompBypass == 0 then
acompL    compress2 asigL, asigL, -120, kthresh, kthresh+5, kratio, katk, krel, 0.001
acompR    compress2 asigR, asigR, -120, kthresh, kthresh+5, kratio, katk, krel, 0.001
kauto     =         abs(kthresh)
kauto     scale     kauto, 10, 1
kauto     =         log10(kauto)
; kauto = exp(kauto)
kauto     scale     kauto, 4, 1
acompL    =         acompL*kauto*kmk
acompR    =         acompR*kauto*kmk
asigL     delay     asigL, 0.001
asigR     delay     asigR, 0.001
acompL    ntrpol    asigL, acompL, kcompdw
acompR    ntrpol    asigR, acompR, kcompdw
          else
acompL    =         asigL
acompR    =         asigR
          endif

          if gkDistBypass == 0 then       ; distortion on
          if gkDistType == 1 then         ; Korg Saturation
; cabbageSet kdbang1, "DistSeries", "visible", 1              ; hide/show widgets

; cabbageSet kdbang1, "Compression", "visible", 0

; cabbageSet kdbang1, "AQLofi", "visible", 0
adistL    K35_lpf   acompL, 20000, 0, 1, ksat
adistR    K35_lpf   acompR, 20000, 0, 1, ksat
; asigL = asigL * 0.9
; asigR = asigR * 0.9
adistL    K35_lpf   adistL, 10000, 0, 1, kcrush
adistR    K35_lpf   adistR, 10000, 0, 1, kcrush
adistL    butterhp  adistL, kdctf
adistR    butterhp  adistR, kdctf
kbal      =         (ksat + kcrush) - 1
adistL    ntrpol    a(0), adistL, 1 - (0.025 * kbal) - (.15 * kdist) ; autogain
adistR    ntrpol    a(0), adistR, 1 - (0.025 * kbal) - (.15 * kdist)
          elseif gkDistType == 2 then     ; Distortion

; cabbageSet kdbang1, "Compression", "visible", 0

adistL    distort1  acompL, ksat, 1, kshape, kshape, 1
adistR    distort1  acompR, ksat, 1, kshape, kshape, 1
adistL    butterhp  adistL, kdctf
adistR    butterhp  adistR, kdctf
adistL    ntrpol    a(0), adistL, 1 - (0.05 * ksat) - (0.03 * kshape) ; autogain
adistR    ntrpol    a(0), adistR, 1 - (0.05 * ksat) - (0.03 * kshape)
adistL    compress2 adistL, adistL, kgate, -5, -5, 1000, 0.00001, 0.001, 0.001 ; limiter
adistR    compress2 adistR, adistR, kgate, -5, -5, 1000, 0.00001, 0.001, 0.001
adistL    =         adistL * 1.1
adistR    =         adistR * 1.1
acompL    delay     acompL, 0.001         ; delay dry signal by compressor lookahead to avoid phasing
acompR    delay     acompR, 0.001
          elseif gkDistType == 3 then     ; Fuzzy bit redux

; cabbageSet kdbang1, "Compression", "visible", 0

acompL2   compress2 acompL, asigL, kgate, -52, -32, 10, 0.01, 0.02, 0.005 ; compress for sustain
acompR2   compress2 acompR, asigR, kgate, -52, -32, 10, 0.01, 0.02, 0.005
acompL2   =         acompL2 * 3
acompR2   =         acompR2 * 3
acompL2   compress2 acompL2, acompL2, kgate, kgate, kgate, 0.5, 0.001, 0.001, 0.001 ; noise gate
acompR2   compress2 acompR2, acompR2, kgate, kgate, kgate, 0.5, 0.001, 0.001, 0.001
adistL    table     acompL2, gifn4, 1
adistR    table     acompR2, gifn4, 1
adistL    =         adistL * 0.48
adistR    =         adistR * 0.48
adistL    butterhp  adistL, kdctf
adistR    butterhp  adistR, kdctf
adistL    butterlp  adistL, kdlpf
adistR    butterlp  adistR, kdlpf
asigL     delay     acompL, 0.006         ; delay dry signal by compressor lookahead to avoid phasing
asigR     delay     acompR, 0.006
          elseif gkDistType == 4 then     ; Lofi bit redux

; cabbageSet kdbang1, "Compression", "visible", 1

; kgate = -100
; asigL  compress2 asigL, asigL, -100, -52, -32, 10, 0.01, 0.02, 0.02    ; compress for sustain
; asigR  compress2 asigR, asigR, -100, -52, -32, 10, 0.01, 0.02, 0.02

acompL2   compress2 acompL, acompL, kgate, kgate, kgate, 0.5, 0.001, 0.001, 0.001 ; noise gate
acompR2   compress2 acompR, acompR, kgate, kgate, kgate, 0.5, 0.001, 0.001, 0.001
kbd       =         powoftwo(kbits)
kbd       =         kbd * 0.5
adistL    =         round(acompL2 * kbd) / kbd
adistR    =         round(acompR2 * kbd) / kbd
adistL    butterhp  adistL, 20
adistR    butterhp  adistR, 20
kcomp     =         (0.05 * 0.1)+0.0005
adistL    ntrpol    a(0), adistL, kcomp
adistR    ntrpol    a(0), adistR, kcomp
; adistL   table     asigL, gifn4, 1
; adistR   table     asigR, gifn4, 1
adistL    compress2 adistL, adistL, kgate, -5, -5, 1000, 0.00001, 0.001, 0.001 ; limiter
adistR    compress2 adistR, adistR, kgate, -5, -5, 1000, 0.00001, 0.001, 0.001
kcomp     =         (kcomp * 0.1) - 0.1
adistL    =         adistL * (0.9+kcomp)
adistR    =         adistR * (0.9+kcomp)
adistL    butterhp  adistL, kdctf
adistR    butterhp  adistR, kdctf
adistL    butterlp  adistL, kdlpf
adistR    butterlp  adistR, kdlpf
asigL     delay     acompL, 0.002         ; delay dry signal by compressor lookahead to avoid phasing
asigR     delay     acompR, 0.002
          endif
adistL    =         adistL * 0.6
adistR    =         adistR * 0.6
adistL2   ntrpol    acompL, adistL, kdist
adistR2   ntrpol    acompR, adistR, kdist
          else
adistL2   =         acompL                ; pass signal down
adistR2   =         acompR
          endif
          if gkTempoSync == 1 then        ; tempo sync to DAW

          if gkDelayLink == 1 then        ; L & R linked
; L
          if gkSubDivisionL == 1 then
ksyncL    =         kbps/0.25             ; 1n
          endif
          if gkSubDivisionL == 2 then
ksyncL    =         kbps/0.5              ; 1/2n
          endif
          if gkSubDivisionL == 3 then
ksyncL    =         kbps + kbps/2         ; 1/4nd
          endif
          if gkSubDivisionL == 4 then
ksyncL    =         kbps                  ; 1/4n
          endif
          if gkSubDivisionL == 5 then
ksyncL    =         kbps/2 + kbps/4       ; 1/8nd
          endif
          if gkSubDivisionL == 6 then
ksyncL    =         kbps/2                ; 1/8n
          endif
          if gkSubDivisionL == 7 then
ksyncL    =         kbps/4 + kbps/8       ; 1/16nd
          endif
          if gkSubDivisionL == 8 then
ksyncL    =         kbps/4                ; 1/16n
          endif
          if gkSubDivisionL == 9 then
ksyncL    =         kbps/8                ; 1/32n
          endif
; R
          if gkSubDivisionR == 1 then
ksyncR    =         kbps/0.25             ; 1n
          endif
          if gkSubDivisionR == 2 then
ksyncR    =         kbps/0.5              ; 1/2n
          endif
          if gkSubDivisionR == 3 then
ksyncR    =         kbps + kbps/2         ; 1/4nd
          endif
          if gkSubDivisionR == 4 then
ksyncR    =         kbps                  ; 1/4n
          endif
          if gkSubDivisionR == 5 then
ksyncR    =         kbps/2 + kbps/4       ; 1/8nd
          endif
          if gkSubDivisionR == 6 then
ksyncR    =         kbps/2                ; 1/8n
          endif
          if gkSubDivisionR == 7 then
ksyncR    =         kbps/4 + kbps/8       ; 1/16nd
          endif
          if gkSubDivisionR == 8 then
ksyncR    =         kbps/4                ; 1/16n
          endif
          if gkSubDivisionR == 9 then
ksyncR    =         kbps/8                ; 1/32n
          endif
ksubL     =         gkSubDivisionL
ksubR     =         gkSubDivisionR
ktrigL    changed   ksubL
ktrigR    changed   ksubR
klnk      =         gkDelayLink
klink     changed   klnk

asyncL    =         a(ksyncL)
asyncR    =         a(ksyncR)
asyncL    =         asyncR
asyncR    =         asyncL
adltL     =         asyncL
adltR     =         asyncR

          else                            ; L & R Separate

; Left

          if gkSubDivisionL == 1 then
ksyncL    =         kbps/0.25             ; 1n
          endif
          if gkSubDivisionL == 2 then
ksyncL    =         kbps/0.5              ; 1/2n
          endif
          if gkSubDivisionL == 3 then
ksyncL    =         kbps + kbps/2         ; 1/4nd
          endif
          if gkSubDivisionL == 4 then
ksyncL    =         kbps                  ; 1/4n
          endif
          if gkSubDivisionL == 5 then
ksyncL    =         kbps/2 + kbps/4       ; 1/8nd
          endif
          if gkSubDivisionL == 6 then
ksyncL    =         kbps/2                ; 1/8n
          endif
          if gkSubDivisionL == 7 then
ksyncL    =         kbps/4 + kbps/8       ; 1/16nd
          endif
          if gkSubDivisionL == 8 then
ksyncL    =         kbps/4                ; 1/16n
          endif
          if gkSubDivisionL == 9 then
ksyncL    =         kbps/8                ; 1/32n
          endif
; Right
          if gkSubDivisionR == 1 then
ksyncR    =         kbps/0.25             ; 1n
          endif
          if gkSubDivisionR == 2 then
ksyncR    =         kbps/0.5              ; 1/2n
          endif
          if gkSubDivisionR == 3 then
ksyncR    =         kbps + kbps/2         ; 1/4nd
          endif
          if gkSubDivisionR == 4 then
ksyncR    =         kbps                  ; 1/4n
          endif
          if gkSubDivisionR == 5 then
ksyncR    =         kbps/2 + kbps/4       ; 1/8nd
          endif
          if gkSubDivisionR == 6 then
ksyncR    =         kbps/2                ; 1/8n
          endif
          if gkSubDivisionR == 7 then
ksyncR    =         kbps/4 + kbps/8       ; 1/16nd
          endif
          if gkSubDivisionR == 8 then
ksyncR    =         kbps/4                ; 1/16n
          endif
          if gkSubDivisionR == 9 then
ksyncR    =         kbps/8                ; 1/32n
          endif
adltL     =         a(ksyncL)
adltR     =         a(ksyncR)
          endif                           ; endif "TempoSync"
          else                            ; "free" ms delay time

          if gkDelayLink == 1 then        ; L & R linked, free ms time
kdltL     =         gkDelayTimeL
kdltR     =         gkDelayTimeR
ktrigL    changed   kdltL
ktrigR    changed   kdltR
ktrigL    metro     120
ktrigR    metro     125
klnk      =         gkDelayLink
klink     changed   klnk

kdltL     portk     kdltL, kporttime*50
kdltR     portk     kdltR, kporttime*50
adltL     =         a(kdltL)
adltR     =         a(kdltR)
          else                            ; unlinked L & R

kdltL     =         gkDelayTimeL
kdltR     =         gkDelayTimeR
kdltL     portk     kdltL, kporttime*50
kdltR     portk     kdltR, kporttime*50
adltL     =         a(kdltL)
adltR     =         a(kdltR)
          endif
          endif
          if gkDelayBypass == 0 then      ; delay on
RESTART:
          if gkFilterOrder == 1 then      ; filter in feedback (and input)
; Left
ahpfinL   K35_hpf   adistL2, khpcf, khpq
ahpfinL   K35_lpf   ahpfinL, klpcf, klpq  ; input filter
abufL     delayr    5
adelL     deltapi   adltL + alfo
adelLhp   K35_hpf   adelL, khpcf, khpq
adelLlp   K35_lpf   adelLhp, klpcf, klpq  ; double filtered sig L
adeldstL  distort1  adelLlp, kdelgain, -5, kshape1, kshape2
adelmixL  ntrpol    adelLlp, adeldstL, kdelmix
adelcompL compress2 adelmixL, adelmixL, -100, -1, -1, 1000, 0.001, 0.001, 0
          delayw    ahpfinL+(adelcompL*kfdbk)
; Right
ahpfinR   K35_hpf   adistR2, khpcf, khpq
ahpfinR   K35_lpf   ahpfinR, klpcf, klpq  ; input filter
abufR     delayr    5
adelR     deltapi   adltR + alfo
adelRhp   K35_hpf   adelR, khpcf, khpq
adelRlp   K35_lpf   adelRhp, klpcf, klpq  ; double filtered sig R
adeldstR  distort1  adelRlp, kdelgain, -5, kshape1, kshape2
adelmixR  ntrpol    adelRlp, adeldstR, kdelmix
adelcompR compress2 adelmixR, adelmixR, -100, -1, -1, 1000, 0.001, 0.001, 0
          delayw    ahpfinR+(adelcompR*kfdbk)
          elseif gkFilterOrder == 2 then  ; filter on input
; Left
ahpfinL   K35_hpf   adistL2, khpcf, khpq
alpfinL   K35_lpf   ahpfinL, klpcf, klpq  ; double filtered sig L
abufL     delayr    5
adelL     deltapi   adltL + alfo
adeldstL  distort1  adelL, kdelgain, -5, kshape1, kshape2
adelmixL  ntrpol    adelL, adeldstL, kdelmix
adelcompL compress2 adelmixL, adelmixL, -100, -1, -1, 1000, 0.001, 0.001, 0
          delayw    alpfinL+(adelcompL*kfdbk)
; Right
ahpfinR   K35_hpf   adistR2, khpcf, khpq
alpfinR   K35_lpf   ahpfinR, klpcf, klpq  ; double filtered sig L
abufR     delayr    5
adelR     deltapi   adltR + alfo
adeldstR  distort1  adelR, kdelgain, -5, kshape1, kshape2
adelmixR  ntrpol    adelR, adeldstR, kdelmix
adelcompR compress2 adelmixR, adelmixR, -100, -1, -1, 1000, 0.001, 0.001, 0
          delayw    alpfinR+(adelcompR*kfdbk)
          elseif gkFilterOrder == 3 then  ; filter on output
; Left
abufL     delayr    5
adelL     deltapi   adltL + alfo
adeldstL  distort1  adelL, kdelgain, -5, kshape1, kshape2
adelmixL  ntrpol    adelL, adeldstL, kdelmix
adelcompL compress2 adelmixL, adelmixL, -100, -1, -1, 1000, 0.001, 0.001, 0
          delayw    adistL2+(adelcompL*kfdbk)
adelLhp   K35_hpf   adelL, khpcf, khpq
adelL     K35_lpf   adelLhp, klpcf, klpq  ; double filtered sig L
; Right
abufR     delayr    5
adelR     deltapi   adltR + alfo
adeldstR  distort1  adelR, kdelgain, -5, kshape1, kshape2
adelmixR  ntrpol    adelR, adeldstR, kdelmix
adelcompR compress2 adelmixR, adelmixR, -100, -1, -1, 1000, 0.001, 0.001, 0
          delayw    adistR2+(adelcompR*kfdbk)
adelRhp   K35_hpf   adelR, khpcf, khpq
adelR     K35_lpf   adelRhp, klpcf, klpq  ; double filtered sig L
          endif
          rireturn
; Out
adelL3    ntrpol    adistL2, adelL, kdly  ; dry/wet
adelR3    ntrpol    adistR2, adelR, kdly  ; dry/wet
          else
adelL3    =         adistL2               ; pass signal down
adelR3    =         adistR2
          endif
; Shimmer
kphs      =         gkPitch
kphs      =         kphs + 2
kshim     =         gkShimmerAmt
kshim     portk     kshim, kporttime
aphs      phasor    kphs
; L
abufL2    delayr    5
ashimL    deltapi   aphs + alfo
          delayw    adelL3 + (abufL2*0.05)
ashimL2   ntrpol    adelL3, ashimL, kshim
; R
abufR2    delayr    5
ashimR    deltapi   aphs + alfo
          delayw    adelR3 + (abufR2*0.05)
ashimR2   ntrpol    adelR3, ashimR, kshim
          if gkReverbBypass == 0 then     ; reverb on
apbufL    delayr    1
apbufR    delayr    1
apreL     deltapi   kpre
apreR     deltapi   kpre
          delayw    ashimL2
          delayw    ashimR2
          if gkReverbType == 1 then       ; "Plate" verb
averbL, averbR freeverb  apreL, apreR, ksize, kHFDamp
          elseif gkReverbType == 2 then   ; "Room" verb
averbL, averbR reverbsc  apreL, apreR, ksize, 5000
averbL    =         averbL*0.9
averbR    =         averbR*0.9
          endif
averbLf   butterhp  averbL, khpctf
averbRf   butterhp  averbR, khpctf
averbLff  butterlp  averbLf, klpctf
averbRff  butterlp  averbRf, klpctf
averbL2   ntrpol    adelL3, averbLff, kverb
averbR2   ntrpol    adelR3, averbRff, kverb
          else
averbL2   =         adelL3                ; pass signal down
averbR2   =         adelR3
          endif
; Mix
aoutL     =         1 + (0.09*kverb) - (0.01*kdly)
aoutR     =         1 + (0.09*kverb) - (0.01*kdly)
aoutL     ntrpol    ainL, averbL2, kdw    ; Dry/Wet
aoutR     ntrpol    ainR, averbR2, kdw
aoutL2    ntrpol    a(0), aoutL, kgain    ; Gain
aoutR2    ntrpol    a(0), aoutR, kgain
          outs      aoutL2*3.6, aoutR2*3.6
          endin
</CsInstruments>
<CsScore>
i 1 0 14
e
</CsScore>
</CsoundSynthesizer>
