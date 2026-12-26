<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-classicfm.csd: Classic FM
; Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  CsoundForLive FM Synthesizer
; ; by Colman O'Reilly
; ; www.csoundforlive.com
; ; Inspired by the work of John Chowning
gkatt     init      0.005  ; Envelope: Attack, 0.005 to 6
gkdec     init      0.8    ; Envelope: Decay, 0 to 1
gksus     init      0.8    ; Envelope: Sustain, 0 to 1
gkrel     init      0.5    ; Envelope: Release, 0 to 6
gkatt1    init      0.001  ; Modulation: Attack, 0.001 to 6
gkdec1    init      0.8    ; Modulation: Decay, 0 to 1
gksus1    init      0.8    ; Modulation: Sustain, 0 to 1
gkrel1    init      0.5    ; Modulation: Release, 0 to 6
gklfotype init      1      ; LFO: Shape, 0 to 5
gkindex   init      11     ; Modulation: Index, 0 to 40
gkCarRatio init      1     ; Carrier ratio master, 0 to 100
gkModRatio init      1     ; Modulation: Ratio master, 0 to 100
gkspread  init      0.5    ; Spread, 0 to 1
gkdetune  init      0      ; Detune, -0.5 to 0.5
gklfoamp  init      0      ; LFO: Amplitude, 0 to 50
gklforate init      4.7    ; LFO: Rate, 0 to 20
gkq       init      0      ; Resonance, 0 to 1
gkcenttmp init      0      ; Cents, -100 to 100
gksemi    init      0      ; Semitones, -12 to 12
gkvoices  init      12     ; Number of voices, 1 to 24
gkdelfo   init      0.5    ; LFO: Onset delay, 0 to 30
gkfco     init      20000  ; Filter: Cutoff frequency, 20 to 20000
gkfiltatt init      1      ; Filter: Attack, 0.001 to 6
gkfiltdec init      1      ; Filter: Decay, 0 to 1
gkfiltsus init      1      ; Filter: Sustain, 0 to 1
gkfiltrel init      0.5    ; Filter: Release, 0.001 to 6
gkfqstart init      0      ; Start frequency
gkfiltadsrbypass init      0 ; Filter: ADSR bypass, 0 to 1

          turnon    3
          instr     1999   ; the end
          event_i   "e", 0, 9
          endin

          instr     2
iampfix   =         .5
; ;Tuning Block:
gkbend    init      0      ; pitch bend
imidinn   =         p4
kcent     =         gkcenttmp * 0.01
kbasefreq1 =         cpsmidinn(imidinn + gksemi + kcent + gkbend)
kbasefreq2 =         cpsmidinn(imidinn + gksemi + kcent + gkdetune + gkbend)
iamp      =         1*p5/127

; ; Control Smoothing
klfoamp   tonek     gklfoamp, 10
klforate  tonek     gklforate, 10
kspread   tonek     gkspread, 10
kq        tonek     gkq, 10

kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
kenv1     madsr     i(gkatt1), i(gkdec1), i(gksus1), i(gkrel1) ; mod envg
kdelfo    madsr     i(gkdelfo), .001, 1, 1 ; lfo onset delay
klfo      lfo       klfoamp*kdelfo, klforate, i(gklfotype)

kindex    tonek     gkindex, 10
kpeakdeviation =         kbasefreq1 * kindex
aModulator poscil    kpeakdeviation*kenv1, kbasefreq1 * gkModRatio, 1

aout1     poscil    kenv, ((kbasefreq1 * gkCarRatio) + aModulator) + klfo, 1
aout2     poscil    kenv, ((kbasefreq2 * gkCarRatio) + aModulator) + klfo, 1

          if gkfiltadsrbypass == 0 then
aoutA     moogladder aout1, gkfco, gkq*.99
aoutB     moogladder aout2, gkfco, gkq*.99
aout1     balance   aoutA, aout1
aout2     balance   aoutB, aout2
          else
kfilt     madsr     i(gkfiltatt), i(gkfiltdec), i(gkfiltsus), i(gkfiltrel)
aout1     moogladder aout1, kfilt*gkfco, gkq
aout2     moogladder aout2, kfilt*gkfco, gkq
aout1     clip      aout1, 0, .99
aout2     clip      aout2, 0, .99
          endif

; ;Spread Section:
aoutL     =         ((aout1 * kspread) + (aout2 * (1 - kspread))) *.5
aoutR     =         ((aout1 * (1-kspread)) + (aout2 * kspread))   *.5
          outs      aoutL*iampfix, aoutR*iampfix
          endin

; ; Voice "Stealing" Instrument
          instr     3
kinstr    init      2
kactive   active    kinstr
          if kactive > gkvoices then
          turnoff2  kinstr, 1, 0
          endif
          endin
</CsInstruments>
<CsScore>
i 1999 0 9  ; stops after 9 seconds
f 1 0 4096 10 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
