<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-sine.csd: Sine
; Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ; Sine
; ; by Colman O'Reilly
; ; www.csoundforlive.com

gkcenttmp init      0     ; Cents, -100 to 100
gksemi    init      0     ; Semitones, -12 to 12
gkspread  init      0.5   ; Spread, 0 to 1
gkdetune  init      0     ; Detune, -0.5 to 0.5
gklfoamp  init      0     ; LFO: Amplitude, 0 to 20
gklforate init      4.7   ; LFO: Rate, 0 to 20
gkdelfo   init      0.5   ; LFO: Onset delay, 0 to 30
gklfotype init      1     ; LFO: Shape, 0 to 5
gkatt     init      0.02  ; Envelope: Attack, 0.001 to 6
gkdec     init      0     ; Envelope: Decay, 0 to 1
gksus     init      1     ; Envelope: Sustain, 0 to 1
gkrel     init      1     ; Envelope: Release, 0.001 to 6
gkvoices  init      12    ; Number of voices, 1 to 24
          seed      0

          turnon    22
          instr     1999  ; the end
          event_i   "e", 0, 9
          endin

          instr     2
kdetune   tonek     gkdetune, 10
; Tuning Block:
gkbend    init      0     ; pitch bend
imidinn   =         p4
kcent     =         gkcenttmp * 0.01
kfrq1     =         cpsmidinn(imidinn + gksemi + kcent + gkbend)
kfrq2     =         cpsmidinn(imidinn + gksemi + kcent + kdetune +gkbend)
iamp      =         1*p5/127

kspread   tonek     gkspread, 10
klfoamp   tonek     gklfoamp, 10
klforate  tonek     gklforate, 10
kdelfo    madsr     i(gkdelfo), .001, 1, 1 ; lfo onset delay

kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
klfo      lfo       klfoamp*kdelfo, klforate, i(gklfotype)

aout1     poscil    kenv*iamp, (kfrq1+klfo), 1
aout2     poscil    kenv*iamp, (kfrq2+klfo), 1

; ;Spread Section:
aoutL     =         ((aout1 * gkspread) + (aout2 * (1 - gkspread))) *.5
aoutR     =         ((aout1 * (1-gkspread)) + (aout2 * gkspread))   *.5

          outs      aoutL, aoutR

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
