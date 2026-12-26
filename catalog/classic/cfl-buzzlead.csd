<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-buzzlead.csd: Buzz Lead
; Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ; Buzz Lead
; ; by Colman O'Reilly
; ; www.csoundforlive.com
gkatt     init      0.001     ; Envelope: Attack, 0.001 to 1
gkdec     init      1         ; Envelope: Decay, 0 to 1
gksus     init      1         ; Envelope: Sustain, 0 to 1
gkrel     init      0.05      ; Envelope: Release, 0 to 3
gkatt1    init      0         ; Envelope: Attack 2
gkdec1    init      0         ; Envelope: Decay 2
gksus1    init      0         ; Envelope: Sustain 2
gkrel1    init      0         ; Envelope: Release 2
gkfqstart init      20000     ; Filter: Start, 20 to 20000
gkfqtime  init      1         ; Filter: Duration, 0.01 to 5
gkfqend   init      20000     ; Filter: End, 20 to 20000
gklfotype init      0         ; LFO: Shape, 0 to 5
gkcut     init      0         ; Kcut
gkharm    init      30        ; Number of harmonics, 1 to 50
gkspread  init      0.5       ; Spread, 0 to 1
gkdetune  init      0         ; Detune, -0.5 to 0.5
gklfoamp  init      0.5       ; LFO: Amplitude, 0 to 50
gklforate init      0.5       ; LFO: Rate, 0 to 50
gkq       init      0.05      ; Q, 0 to 0.99
gkcenttmp init      0         ; Cents, -100 to 100
gksemi    init      0         ; Semitones, -12 to 12
gkvoices  init      0         ; Voices
gkporttime init      0.01     ; Glide, 0 to 0.5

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
kporttime linseg    0, (.01), 1, (1), 1
kporttime =         kporttime * gkporttime
kfrq1     portk     gkfrq1, kporttime
kfrq2     portk     gkfrq2, kporttime

; ;Monophonic Part:
kreltrig  release
gkinstrcount active    2
          if gkinstrcount!=0||kreltrig=1 kgoto GO
          turnoff
GO:

klfo      lfo       gklfoamp, gklforate, i(gklfotype)
kfilt     expseg    i(gkfqstart), i(gkfqtime), i(gkfqend), 6000, i(gkfqend)

aout1     buzz      gkenv*giamp, kfrq1+klfo, gkharm, 1
aout2     buzz      gkenv*giamp, kfrq2+klfo, gkharm, 1

aout1     =         aout1 * (gkharm /75 + 1) ; RMS adjust
aout2     =         aout2 * (gkharm /75 + 1) ; RMS adjust

aoutA     moogladder aout1, kfilt, gkq
aoutB     moogladder aout2, kfilt, gkq

aout1     balance   aoutA, aout1
aout2     balance   aoutB, aout2

; ;Spread Section:
aoutL     =         ((aout1 * gkspread) + (aout2 * (1 - gkspread))) *.5
aoutR     =         ((aout1 * (1-gkspread)) + (aout2 * gkspread))   *.5

igain     =         2
          outs      (aoutL*igain)*.74, (aoutR*igain)*.74

          endin
</CsInstruments>
<CsScore>
i 1999 0 8  ; stops after 8 seconds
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
