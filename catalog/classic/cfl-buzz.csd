<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-buzz.csd: Buzz
; Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ; Buzz
; ; by Colman O'Reilly
; ; www.csoundforlive.com
gkatt     init      0.07      ; Envelope: Attack, 0.001 to 6
gkdec     init      1         ; Envelope: Decay, 0 to 1
gksus     init      1         ; Envelope: Sustain, 0 to 1
gkrel     init      0.61      ; Envelope: Release, 0 to 6
gkatt1    init      0         ; Envelope: Attack 2
gkdec1    init      0         ; Envelope: Decay 2
gksus1    init      0         ; Envelope: Sustain 2
gkrel1    init      0         ; Envelope: Release 2
gkfqstart init      0         ; Start frequency
gkfqtime  init      0         ; Frequency time
gkfqend   init      0         ; End frequency
gklfotype init      1         ; LFO: Shape, 0 to 5
gkstart   init      1         ; Harm Start, 1 to 50
gkend     init      32        ; Harmonic end, 1 to 50
gktime    init      0.25      ; Duration, 0.0001 to 3600
gkspread  init      0.5       ; Spread, 0 to 1
gkdetune  init      0         ; Detune, -0.5 to 0.5
gklfoamp  init      0         ; LFO: Amplitude, 0 to 50
gklforate init      4.7       ; LFO: Rate, 0 to 20
gkcenttmp init      0         ; Cents, -100 to 100
gksemi    init      0         ; Semitones, -12 to 12
gkq       init      0         ; Resonance, 0 to 1
gkvoices  init      12        ; Number of voices, 1 to 24
gkdelfo   init      0.5       ; LFO: Onset delay, 0 to 30
gkfco     init      20000     ; Filter: Cutoff frequency, 20 to 20000
gkfiltatt init      1         ; Filter: Attack, 0.001 to 6
gkfiltdec init      1         ; Filter: Decay, 0 to 1
gkfiltsus init      1         ; Filter: Sustain, 0 to 1
gkfiltrel init      0.5       ; Filter: Release, 0 to 1
gkfiltadsrbypass init      1  ; Filter: End, 0 to 1

          seed      0

          turnon    22
          instr     1999      ; the end
          event_i   "e", 0, 9
          endin

          instr     2
iamp      =         1*p5/127
klfoamp   tonek     gklfoamp, 10
klforate  tonek     gklforate, 10
kdelfo    madsr     i(gkdelfo), .001, 1, 1 ; lfo onset delay

; Tuning Block:
gkbend    init      0         ; pitch bend
imidinn   =         p4
kcent     =         gkcenttmp * 0.01
kfrq1     =         cpsmidinn(imidinn + gksemi + kcent)
kfrq2     =         cpsmidinn(imidinn + gksemi + kcent + gkdetune + gkbend)
iamp      =         1*p5/127

kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
klfo      lfo       klfoamp*kdelfo, klforate, i(gklfotype)

kharm     linseg    i(gkstart), i(gktime), i(gkend), 6000, i(gkend)

kharm     tonek     kharm, 20

aout1     buzz      kenv*iamp, kfrq1+klfo, kharm, 1
aout2     buzz      kenv*iamp, kfrq2+klfo, kharm, 1

aout1     =         aout1 * (kharm /75 + 1) ; RMS adjust
aout2     =         aout2 * (kharm /75 + 1) ; RMS adjust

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

igain     =         1.3
          outs      aoutL*igain, aoutR*igain
          endin

; ; Voice "Stealing" Instrument
          instr     22
kinstr    init      2
kactive   active    kinstr
          if kactive > gkvoices then
          turnoff2  kinstr, 1, 0
          endif
          endin
</CsInstruments>
<CsScore>
i 1999 0 9  ; stops after 9 seconds
f 1 0 16384 10 1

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
