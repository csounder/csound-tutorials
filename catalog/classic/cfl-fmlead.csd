<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-fmlead.csd: FM Lead
; Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  CsoundForLive FM Synthesizer
; ; by Colman O'Reilly
; ; www.csoundforlive.com
; ; Inspired by the work of John Chowning
gkatt     init      0.001001  ; Envelope: Attack, 1e-06 to 6
gkdec     init      0.8       ; Envelope: Decay, 0 to 1
gksus     init      0.8       ; Envelope: Sustain, 0 to 1
gkrel     init      0         ; Envelope: Release, 0 to 6
gkatt1    init      0.001001  ; Modulation: Attack, 1e-06 to 6
gkdec1    init      0.8       ; Modulation: Decay, 0 to 1
gksus1    init      0.8       ; Modulation: Sustain, 0 to 1
gkrel1    init      0         ; Modulation: Release, 0 to 6
gkfqstart init      20000     ; Filter: Start, 20 to 20000
gkfqtime  init      1         ; Filter: Duration, 0.01 to 5
gkfqend   init      20000     ; Filter: End, 20 to 20000
gklfotype init      1         ; LFO: Shape, 0 to 5
gkindex   init      13        ; Modulation: Index, 0 to 40
gkCarRatio init      1        ; Carrier: Ratio master, 0 to 100
gkModRatio init      1        ; Modulation: Ratio master, 0 to 100
gkCarAmp  init      0.5       ; Carrier: Volume number of box, 0 to 1
gkspread  init      0.5       ; Spread, 0 to 1
gkdetune  init      0         ; Detune, -0.5 to 0.5
gklfoamp  init      0         ; LFO: Amplitude, 0 to 50
gklforate init      4.7       ; LFO: Rate, 0 to 50
gkq       init      0.05      ; Q, 0 to 0.99
gkcenttmp init      0         ; Cents, -100 to 100
gksemi    init      0         ; Semitones, -12 to 12
gkporttime init      0        ; Glide time, 0 to 0.5

          maxalloc  3, 1
          instr     1999      ; the end
          event_i   "e", 0, 8
          endin

          instr     2
; ;Tuning Block:

gkbend    init      0         ; pitch bend
imidinn   =         p4
kcent     =         gkcenttmp * 0.01
gkfrq1    =         cpsmidinn(imidinn + gksemi + kcent + gkbend)
gkfrq2    =         cpsmidinn(imidinn + gksemi + kcent + gkdetune + gkbend)
giamp     =         1*p5/127  ; velocity

gkenv     madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
          schedkwhen 1, 0, 1, 3, 0, 3600
          endin

          instr     3
igainfix  =         1         ; original 5 clipped the default carrier

; ;Monophonic Part:
kporttime linseg    0, (.01), 1, (1), 1
kporttime =         kporttime * gkporttime
kfrq1     portk     gkfrq1, kporttime
kfrq2     portk     gkfrq2, kporttime

kreltrig  release
gkinstrcount active    2
          if gkinstrcount!=0||kreltrig=1 kgoto GO
          turnoff
GO:

iamp      =         giamp
kenv1     adsr      i(gkatt1), i(gkdec1), i(gksus1), i(gkrel1) ; mod envg
klfo      lfo       gklfoamp, gklforate, i(gklfotype)
kfilt     expseg    i(gkfqstart), i(gkfqtime), i(gkfqend), 6000, i(gkfqend)

kpeakdeviation =         kfrq1 * gkindex
aModulator oscili    kpeakdeviation*kenv1, kfrq1 * gkModRatio, 1

aCarrier1 oscili    gkCarAmp*gkenv, ((kfrq1 * gkCarRatio) + aModulator) + klfo, 1
aCarrier2 oscili    gkCarAmp*gkenv, ((kfrq2 * gkCarRatio) + aModulator) + klfo, 1
; rireturn

aoutA     moogladder aCarrier1, kfilt, gkq
aoutB     moogladder aCarrier2, kfilt, gkq

aout1     balance   aoutA, aCarrier1
aout2     balance   aoutB, aCarrier2

; ;Spread Section:
aoutL     =         ((aout1 * gkspread) + (aout2 * (1 - gkspread))) *.5
aoutR     =         ((aout1 * (1-gkspread)) + (aout2 * gkspread))   *.5
          outs      (aoutL*igainfix)*3.3, (aoutR*igainfix)*3.3
          endin
</CsInstruments>
<CsScore>
i 1999 0 8  ; stops after 8 seconds
f 1 0 8192 10 1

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
