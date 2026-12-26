<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-waveclar.csd: Wave Clarinet
; Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ; Wave Clarinet
; ; by Colman O'Reilly
; ; www.csoundforlive.com
gkatt     init      0.001  ; Envelope: Attack, 0.001 to 6
gkdec     init      1      ; Envelope: Decay, 0 to 1
gksus     init      1      ; Envelope: Sustain, 0 to 1
gkrel     init      1      ; Envelope: Release, 0.001 to 6
gklfotype init      1      ; LFO: Shape, 0 to 5
gkspread  init      0.5    ; Spread, 0 to 1
gkdetune  init      0      ; Detune, -0.05 to 0.05
gklfoamp  init      0      ; LFO: Amplitude, 0 to 2
gklforate init      4.7    ; LFO: Rate, 0 to 20
gkq       init      0      ; Resonance, 0 to 1
gkcenttmp init      0      ; Cents
gksemi    init      0      ; Semitones
gkvoices  init      12     ; Number of voices, 1 to 24
gkvibamp  init      0.06   ; Vibrato: Amount, 0 to 0.5
gktime    init      0      ; Time
gkvibf    init      0      ; Vibrato: Rate, 0 to 10
gknoise   init      0.3    ; Breath, 0 to 1.5
gkdet     init      0      ; Detune 2
gkdelfo   init      0.5    ; LFO: Onset delay, 0 to 30
gkfco     init      20000  ; Filter: Cutoff frequency, 20 to 20000
gkfiltatt init      1      ; Filter: Attack, 0.001 to 6
gkfiltdec init      1      ; Filter: Decay, 0 to 1
gkfiltsus init      1      ; Filter: Sustain, 0 to 1
gkfiltrel init      0.5    ; Filter: Release, 0.001 to 6
gkfiltadsrbypass init      0 ; Filter: ADSR bypass, 0 to 1

          turnon    2

; ; Voice "Stealing" Instrument
          instr     1999   ; the end
          event_i   "e", 0, 9
          endin

          instr     2
kinstr    init      3
kactive   active    kinstr
          if kactive > gkvoices then
          turnoff2  kinstr, 1, 0
          endif
          endin

          instr     3
klfoamp   tonek     gklfoamp, 10
klforate  tonek     gklforate, 10
kdelfo    madsr     i(gkdelfo), .001, 1, 1 ; lfo onset delay

iampfix   =         2.5
iamp      =         1*p5/127
kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
klfo      lfo       klfoamp*kdelfo, klforate, i(gklfotype)

; ; Thanks to Iain McCurdy for creating this pitch section I adapted for this instrument.

ioct      =         octmidinn(p4)
iSemitoneBendRange =         2
imin      =         0
imax      =         iSemitoneBendRange * .0833333
kbend     init      0
kfrq1     =         cpsoct(ioct+ kbend + (klfo/12))
kfrq2     =         cpsoct(ioct+ kbend + gkdetune + (klfo/12))

aout1     wgclar    iamp, kfrq1, -.33, i(gkatt), .05, gknoise, gkvibf, gkvibamp, 1
aout2     wgclar    iamp, kfrq2, -.33, i(gkatt), .05, gknoise, gkvibf, gkvibamp, 1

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

aoutL     dcblock2  aoutL
aoutR     dcblock2  aoutR
          outs      (aoutL*iampfix*kenv)*.82, (aoutR*iampfix*kenv)*.82
          endin
</CsInstruments>
<CsScore>
i 1999 0 9  ; stops after 9 seconds
f 1 0 4096 10 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 0   0.57 48 100
i 3 0.6 0.57 55 80
i 3 1.2 0.57 60 90
i 3 1.8 0.57 63 85
i 3 2.4 0.57 67 95
i 3 3   0.57 72 110
i 3 3.6 0.57 70 90
i 3 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
