<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-waveterrain.csd: Wave Terrain
; Iain McCurdy, Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  WaveTerrain
; ; by Iain McCurdy
; ; Expanded for CsoundForLive by Colman O'Reilly
; ; www.csoundforlive.com
gkcx      init      0.2   ; X: Center, 0 to 1
gkcy      init      0.7   ; Y: Center, 0 to 1
gkrx      init      2.3   ; X: Radius, 0 to 5
gkry      init      0.3   ; Y: Radius, 0 to 5
gkAtt     init      1.3   ; Envelope: Attack, 0.001 to 6
gkRel     init      2     ; Envelope: Release, 0.001 to 6
gksus     init      1     ; Envelope: Sustain, 0 to 1
gkdec     init      1     ; Envelope: Decay, 0 to 1
gkRvbSnd  init      0     ; Reverb
gkJitX    init      0.1   ; X: Jitter, 0 to 5
gkJitY    init      0.1   ; Y: Jitter, 0 to 5
gk1_1     init      1     ; X partials: Partial, 0 to 1
gk1_2     init      0     ; X partials: Partial 2, 0 to 1
gk1_3     init      0.33  ; X partials: Partial 3, 0 to 1
gk1_4     init      0     ; X partials: Partial 4, 0 to 1
gk1_5     init      0.2   ; X partials: Partial 5, 0 to 1
gk1_6     init      0     ; X partials: Partial 6, 0 to 1
gk1_7     init      0.14  ; X partials: Partial 7, 0 to 1
gk1_8     init      0     ; X partials: Partial 8, 0 to 1
gk1_9     init      0.11  ; X partials: Partial 9, 0 to 1
gk1_10    init      0     ; X partials: Partial 10, 0 to 1
gk1_11    init      0     ; X partials: Partial 11, 0 to 1
gk1_12    init      0     ; X partials: Partial 12, 0 to 1
gk2_1     init      1     ; Y partials: Partial, 0 to 1
gk2_2     init      0     ; Y partials: Partial 2, 0 to 1
gk2_3     init      0     ; Y partials: Partial 3, 0 to 1
gk2_4     init      0     ; Y partials: Partial 4, 0 to 1
gk2_5     init      0     ; Y partials: Partial 5, 0 to 1
gk2_6     init      0     ; Y partials: Partial 6, 0 to 1
gk2_7     init      0     ; Y partials: Partial 7, 0 to 1
gk2_8     init      0     ; Y partials: Partial 8, 0 to 1
gk2_9     init      0     ; Y partials: Partial 9, 0 to 1
gk2_10    init      0     ; Y partials: Partial 10, 0 to 1
gk2_11    init      0     ; Y partials: Partial 11, 0 to 1
gk2_12    init      0     ; Y partials: Partial 12, 0 to 1
gklfotype init      1     ; LFO: Shape, 0 to 5
gkcenttmp init      0     ; Cents, -100 to 100
gksemi    init      0     ; Semitones, -12 to 12
gkdetune  init      0     ; Detune, -0.5 to 0.5
gkspread  init      0.5   ; Spread, 0 to 1
gklfoamp  init      0     ; LFO: Amplitude, 0 to 50
gklforate init      4.7   ; LFO: Rate, 0 to 20
gkq       init      0     ; Resonance, 0 to 1
gkvoices  init      10    ; Number of voices, 1 to 12
gkdelfo   init      0.5   ; LFO: Onset delay, 0 to 30
gkfco     init      20000 ; Filter: Cutoff frequency, 20 to 20000
gkfiltatt init      1     ; Filter: Attack, 0.001 to 6
gkfiltdec init      1     ; Filter: Decay, 0 to 1
gkfiltsus init      1     ; Filter: Sustain, 0 to 1
gkfiltrel init      0.5   ; Filter: Release, 0.001 to 6
gkfqstart init      0     ; Start frequency
gkfiltadsrbypass init      0 ; Filter: ADSR bypass, 0 to 1

          turnon    22

giKybdScaling ftgen     0, 0, 128, 5, 1, 32, 1, 96, 0.4
giExp1    ftgen     0, 0, 129, -25, 0, 1.0, 128, 8000.0

giwave1   ftgen     1, 0, 8192, 10, i(gk1_1), i(gk1_2), i(gk1_3), i(gk1_4), i(gk1_5), i(gk1_6), i(gk1_7), i(gk1_8), \
                      i(gk1_9), i(gk1_10), i(gk1_11), i(gk1_12)
giwave2   ftgen     2, 0, 8192, 10, i(gk2_1), i(gk2_2), i(gk2_3), i(gk2_4), i(gk2_5), i(gk2_6), i(gk2_7), i(gk2_8), \
                      i(gk2_9), i(gk2_10), i(gk2_11), i(gk2_12)
          instr     1999  ; the end
          event_i   "e", 0, 10
          endin

          instr     10

ktrig     metro     10
          if (ktrig == 1) then

gkamp     =         2
; X Wave
; Y Wave

          endif
          endin

          instr     2
ktrig     changed   gk1_1, gk1_2, gk1_3, gk1_4, gk1_5, gk1_6, gk1_7, gk1_8, gk1_9, gk1_10, gk1_11, gk1_12, gk2_1, \
                      gk2_2, gk2_3, gk2_4, gk2_5, gk2_6, gk2_7, gk2_8, gk2_9, gk2_10, gk2_11, gk2_12
          if ktrig=1 then
          reinit    UPDATE
          endif
UPDATE:

giwave1   ftgen     1, 0, 8192, 10, i(gk1_1), i(gk1_2), i(gk1_3), i(gk1_4), i(gk1_5), i(gk1_6), i(gk1_7), i(gk1_8), \
                      i(gk1_9), i(gk1_10), i(gk1_11), i(gk1_12)
giwave2   ftgen     2, 0, 8192, 10, i(gk2_1), i(gk2_2), i(gk2_3), i(gk2_4), i(gk2_5), i(gk2_6), i(gk2_7), i(gk2_8), \
                      i(gk2_9), i(gk2_10), i(gk2_11), i(gk2_12)
          rireturn        ; RETURN FROM REINITIALIZATION PASS
          endin

          instr     1
klfoamp   tonek     gklfoamp, 10
klforate  tonek     gklforate, 10
kdelfo    madsr     i(gkdelfo), .001, 1, 1 ; lfo onset delay

ioutfix   =         .15
iporttime =         0.05
kporttime linseg    0, 0.01, iporttime
iMIDIActiveValue =         1
iMIDIflag =         0

; ;Tuning Block:
gkbend    init      0     ; pitch bend
imidinn   =         p4
kcent     =         gkcenttmp * 0.01
kfrq1     =         cpsmidinn(imidinn + gksemi + kcent + gkbend)
kfrq2     =         cpsmidinn(imidinn + gksemi + kcent + gkdetune + gkbend)
iamp      =         1*p5/127

kRadEnv   madsr     i(gkAtt), i(gkdec), i(gksus), i(gkRel)

klfo      lfo       klfoamp*kdelfo, klforate, i(gklfotype)

kcx       portk     gkcx, kporttime
kcy       portk     gkcy, kporttime
krx       portk     gkrx, kporttime
kry       portk     gkry, kporttime

krxJit    jspline   gkJitX, 1, 10
kryJit    jspline   gkJitY, 1, 10

asigL     wterrain  gkamp, kfrq1+klfo, kcx, kcy, krx*kRadEnv*(1+krxJit), kry*kRadEnv*(1+kryJit), giwave1, giwave2
asigR     wterrain  gkamp, kfrq2+klfo, kcx, kcy, krx*kRadEnv*(1+krxJit), kry*kRadEnv*(1+kryJit), giwave1, giwave2
asigL     dcblock   asigL
asigR     dcblock   asigR

aenv      expseg    0.001, 0.01, 1, 1, 1
aout1     =         asigL * aenv
aout2     =         asigR * aenv

          if gkfiltadsrbypass == 0 then
aoutA     moogladder aout1, gkfco, gkq*.99
aoutB     moogladder aout2, gkfco, gkq*.99
aout1     balance   aoutA, aout1
aout2     balance   aoutB, aout2
          else
kfilt     madsr     i(gkfiltatt), i(gkfiltdec), i(gkfiltsus), i(gkfiltrel)
aout1     moogladder aout1, kfilt*gkfco, gkq*.99
aout2     moogladder aout2, kfilt*gkfco, gkq*.99
aout1     clip      aout1, 0, .99
aout2     clip      aout2, 0, .99
          endif

; ;Spread Section:
aoutL     =         ((aout1 * gkspread) + (aout2 * (1 - gkspread))) *.5
aoutR     =         ((aout1 * (1-gkspread)) + (aout2 * gkspread))   *.5
          outs      aoutL*ioutfix, aoutR*ioutfix
          endin

; ; Voice "Stealing" Instrument

          instr     22
kinstr    init      1
kactive   active    kinstr
          if kactive > gkvoices then
          turnoff2  kinstr, 1, 0
          endif
          endin
</CsInstruments>
<CsScore>
i 1999 0   10  ; stops after 10 seconds
i 10   0   7.5
i 2    .01 7.49

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
