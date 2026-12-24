<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cla-reich-piano-phase.csd: Steve Reich: Piano Phase (1967)
; Iain McCurdy. From The Csound Catalog: Classic Works in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Steve Reich, Piano Phase (1967): two pianists play the same twelve notes. One keeps the tempo,
; the other gets a little faster until he or she is one sixteenth note ahead, and so on, twelve times.
; Csound realization by Iain McCurdy. The two pianos are phase vocoder analyses of one bar.
; Instrument 3, which plays the first section by itself, was added for this library.

gamixL    init      0
gamixR    init      0
gkshift   init      0
gkgo      init      1                               ; Piano 2 moves ahead by itself (1 = on), 0 to 1
gkhold    init      8                               ; Seconds together before each move, 1 to 30
gkmove    init      6                               ; Seconds for each move, 1 to 30
gkphs1    init      0                               ; Piano 1: ahead by (sixteenths), 0 to 12
gkphs2    init      0                               ; Piano 2: ahead by (sixteenths), 0 to 12
gkAutoPhase1 init      0                            ; Piano 1: endless drift (1 = on), 0 to 1
gkrate1   init      0                               ; Piano 1: speed of the drift, -1 to 1
gkAutoPhase2 init      0                            ; Piano 2: endless drift (1 = on), 0 to 1
gkrate2   init      0                               ; Piano 2: speed of the drift, -1 to 1
gktempo1  init      110                             ; Piano 1: tempo, 20 to 300
gktempo2  init      110                             ; Piano 2: tempo, 20 to 300
gkamp1    init      0.8                             ; Piano 1: volume, 0 to 1
gkamp2    init      0.8                             ; Piano 2: volume, 0 to 1
gkbal1    init      0.3                             ; Piano 1: left to right, 0 to 1
gkbal2    init      0.7                             ; Piano 2: left to right, 0 to 1
gktrans1  init      0                               ; Piano 1: transpose (semitones), -24 to 24
gktrans2  init      0                               ; Piano 2: transpose (semitones), -24 to 24
gkfine1   init      0                               ; Piano 1: fine tune (cents), -100 to 100
gkfine2   init      0                               ; Piano 2: fine tune (cents), -100 to 100
gkmix     init      0.3                             ; Reverb: dry to wet, 0 to 1

          instr     3                               ; the second pianist: stay together, move ahead by one sixteenth, stay again, until both are in unison
kpos      init      0                               ; in moves, 0 to 12
kpart     init      0                               ; where we are inside one move, 0 to 1
kwait     init      0
          if gkgo > .5 && kpos < 12 then
          if kwait < gkhold then
kwait     =         kwait + 1/kr
          else
kpart     =         kpart + 1/(kr*gkmove)
          if kpart >= 1 then
kpart     =         0
kwait     =         0
kpos      =         kpos + 1
          endif
          endif
          endif
gkshift   =         kpos + kpart
          endin

          instr     1

kporttime linseg    0, .01, .01, 1, .01             ; RAPMING UP VALUE THAT WILL BE USED FOR PORTAMENTO TIME

ilen      =         1.636                           ; LENGTH OF LOOP: 12 SEMIQUAVERS AT 110

; LOOP 1
kPBratio1 =         gktempo1/110                    ; PLAYBACK SPEED RATIO
          if gkAutoPhase1==0 then                   ; IF 'AUTO PHASE' IS NOT ACTIVE...
kphs1     portk     gkphs1/12, kporttime            ; PHASE WILL BE SLIDER PHASE VALUE (WITH PORTAMENTO SMOOTHING)
          elseif gkAutoPhase1==1 then               ; IF 'AUTO PHASE' IS ACTIVE...
kphs1     phasor    gkrate1                         ; PHASE WILL BE DERIVE FROM A MOVING PHASE VALUE GENERATOR

          endif                                     ; END OF CONDITIONAL BRANCHING
aptr1     osciliktp kPBratio1/ilen, 1, kphs1        ; CREATE POINTER FOR READING FFT ANALYSIS FILE
kptr1     downsamp  aptr1                           ; DOWN-SAMPLE TO K-RATE
fsig1L    pvsfread  kptr1*ilen, "PPhase1.pvx", 0    ; READ FFT ANALYSIS FILE
fsig1L2   pvscale   fsig1L, cpsoct(8+(gktrans1/12)+(gkfine1/1100))/cpsoct(8) ; RESCALE PITCH
asig1L    pvsynth   fsig1L2                         ; RESYNTHESIZE TO AN AUDIO SIGNAL
fsig1R    pvsfread  kptr1*ilen, "PPhase1.pvx", 1    ; READ FFT ANALYSIS FILE
fsig1R2   pvscale   fsig1R, cpsoct(8+(gktrans1/12)+(gkfine1/1100))/cpsoct(8) ; RESCALE PITCH
asig1R    pvsynth   fsig1R2                         ; RESYNTHESIZE TO AN AUDIO SIGNAL

; LOOP 2
kPBratio2 =         gktempo2/110                    ; PLAYBACK SPEED RATIO
          if gkAutoPhase2==0 then                   ; IF 'AUTO PHASE' IS NOT ACTIVE...
kphs2     portk     (gkphs2+gkshift)/12, kporttime  ; PHASE WILL BE SLIDER PHASE VALUE (WITH PORTAMENTO SMOOTHING)
          elseif gkAutoPhase2==1 then               ; IF 'AUTO PHASE' IS ACTIVE...
kphs2     phasor    gkrate2                         ; PHASE WILL BE DERIVE FROM A MOVING PHASE VALUE GENERATOR

          endif                                     ; END OF CONDITIONAL BRANCHING
aptr2     osciliktp kPBratio2/ilen, 1, kphs2        ; CREATE POINTER FOR READING FFT ANALYSIS FILE
kptr2     downsamp  aptr2                           ; DOWN-SAMPLE TO K-RATE
fsig2L    pvsfread  kptr2*ilen, "PPhase2.pvx", 0    ; READ FFT ANALYSIS FILE
fsig2L2   pvscale   fsig2L, cpsoct(8+(gktrans2/12)+(gkfine2/1100))/cpsoct(8) ; RESCALE PITCH
asig2L    pvsynth   fsig2L2                         ; RESYNTHESIZE TO AN AUDIO SIGNAL
fsig2R    pvsfread  kptr2*ilen, "PPhase2.pvx", 1    ; READ FFT ANALYSIS FILE
fsig2R2   pvscale   fsig2R, cpsoct(8+(gktrans2/12)+(gkfine2/1100))/cpsoct(8) ; RESCALE PITCH
asig2R    pvsynth   fsig2R2                         ; RESYNTHESIZE TO AN AUDIO SIGNAL

kamp1     lineto    gkamp1, 0.05                    ; SMOOTH VARIABLE FROM FLTK SLIDER
kamp2     lineto    gkamp2, 0.05                    ; SMOOTH VARIABLE FROM FLTK SLIDER
kbal1     lineto    gkbal1, 0.05                    ; SMOOTH VARIABLE FROM FLTK SLIDER
kbal2     lineto    gkbal2, 0.05                    ; SMOOTH VARIABLE FROM FLTK SLIDER

gamixL    sum       asig1L*kamp1*(1-kbal1), asig2L*kamp2*(1-kbal2) ; CREATE LEFT CHANNEL MIX
gamixR    sum       asig1R*kamp1*kbal1, asig2R*kamp2*kbal2 ; CREATE RIGHT CHANNEL MIX
          endin

          instr     2                               ; REVERB
gkRoomSize =         .85
gkHFDamp  =         .5
          denorm    gamixL, gamixR                  ; DENORMALIZE BOTH CHANNELS OF AUDIO SIGNAL
arvbL, arvbR freeverb  gamixL, gamixR, gkRoomSize, gkHFDamp, sr
amixL     ntrpol    gamixL, arvbL, gkmix            ; CREATE A DRY/WET MIX BETWEEN THE DRY AND THE REVERBERATED SIGNAL
amixR     ntrpol    gamixR, arvbR, gkmix            ; CREATE A DRY/WET MIX BETWEEN THE DRY AND THE REVERBERATED SIGNAL
          outs      amixL, amixR
          clear     gamixL, gamixR
          endin
</CsInstruments>
<CsScore>
f 1 0 1048576 7 0 1048576 1  ; one cycle of a rising sawtooth
i 1 0 185
i 3 0 185
i 2 0 190  ; reverb
</CsScore>
</CsoundSynthesizer>
