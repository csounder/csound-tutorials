<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-pluckedstring.csd: Plucked String
; Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ; Plucked String
; ; by Colman O'Reilly
; ; www.csoundforlive.com
gkatt     init      0.001  ; Envelope: Attack, 0.001 to 6
gkdec     init      1      ; Envelope: Decay, 0 to 1
gksus     init      1      ; Envelope: Sustain, 0 to 1
gkrel     init      1      ; Envelope: Release, 0.001 to 6
gkatt1    init      0      ; Envelope: Attack 2
gkdec1    init      0      ; Envelope: Decay 2
gksus1    init      0      ; Envelope: Sustain 2
gkrel1    init      0      ; Envelope: Release 2
gklfotype init      1      ; LFO: Shape, 0 to 5
gkmeth1   init      1      ; Method, 0 to 6
gkfn      init      0      ; Table number, 0 to 10
gkspread  init      0.5    ; Spread, 0 to 1
gkdetune  init      0      ; Detune, -0.5 to 0.5
gklfoamp  init      3.54   ; LFO: Amplitude, 0 to 50
gklforate init      4.7    ; LFO: Rate, 0 to 20
gkq       init      0      ; Resonance, 0 to 1
gkcenttmp init      0      ; Cents, -100 to 100
gksemi    init      0      ; Semitones, -12 to 12
gkvoices  init      12     ; Number of voices, 1 to 24
gkdelfo   init      5.11   ; LFO: Onset delay, 0 to 30
gkfco     init      20000  ; Filter: Cutoff frequency, 20 to 20000
gkfiltatt init      1      ; Filter: Attack, 0.001 to 6
gkfiltdec init      1      ; Filter: Decay, 0 to 1
gkfiltsus init      1      ; Filter: Sustain, 0 to 1
gkfiltrel init      0.5    ; Filter: Release, 0.001 to 6
gkfqstart init      0      ; Start frequency
gkfiltadsrbypass init      0 ; Filter: ADSR bypass, 0 to 1

giWin1    ftgen     1, 0, 16384, 10, 1
giWin2    ftgen     2, 0, 16384, 20, 6, 1
giWin3    ftgen     3, 0, 16384, 20, 3, 1
giWin4    ftgen     4, 0, 16384, 11, 50, 1, 1
giWin5    ftgen     5, 0, 16384, 9, 1, 3, 0, 3, 1, 0, 9, 0.3333, 180

          turnon    22
gkmeth    init      1
          instr     1999   ; the end
          event_i   "e", 0, 10
          endin

          instr     10

ktrig     metro     100
          if (ktrig == 1) then

; ;conversions to make up for method 4 not working in this configuration
          if (gkmeth1 == 1) then
gkmeth    =         1
          elseif (gkmeth1 == 2) then
gkmeth    =         2
          elseif(gkmeth1 == 3) then
gkmeth    =         3
          elseif (gkmeth1 == 4) then
gkmeth    =         5
          elseif (gkmeth1 == 5) then
gkmeth    =         6
          endif

          endif

          endin

          instr     1

klfoamp   tonek     gklfoamp, 10
klforate  tonek     gklforate, 10
kdelfo    madsr     i(gkdelfo), .001, 1, 1 ; lfo onset delay

; Tuning Block:
gkbend    init      0      ; pitch bend
imidinn   =         p4
kcent     =         gkcenttmp * 0.01
kfrq1     =         cpsmidinn(imidinn + gksemi + kcent + gkbend)
kfrq2     =         cpsmidinn(imidinn + gksemi + kcent + gkdetune +gkbend)
iamp      =         1*p5/127

kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
klfo      lfo       klfoamp*kdelfo, klforate, i(gklfotype)

aout1     pluck     kenv*iamp, kfrq1+klfo, cpsmidinn(imidinn+i(gksemi)+.01*i(gkcenttmp)), i(gkfn), i(gkmeth), 1, 0
aout2     pluck     kenv*iamp, kfrq2+klfo, cpsmidinn(imidinn+i(gksemi)+.01*i(gkcenttmp)+i(gkdetune)), i(gkfn), i(gkmeth), 1, 0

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
          outs      aoutL*2.2, aoutR*2.2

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
i 1999 0 10  ; stops after 10 seconds
i 10   0 7.5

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
