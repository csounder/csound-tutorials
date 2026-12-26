<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-pluckedstringlead.csd: Plucked String Lead
; Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ; Pluck Lead
; ; by Colman O'Reilly
; ; www.csoundforlive.com
gkatt     init      0.001  ; Envelope: Attack, 0.001 to 6
gkdec     init      1      ; Envelope: Decay, 0 to 1
gksus     init      1      ; Envelope: Sustain, 0 to 1
gkrel     init      0      ; Envelope: Release, 0 to 6
gkatt1    init      0      ; Envelope: Attack 2
gkdec1    init      0      ; Envelope: Decay 2
gksus1    init      0      ; Envelope: Sustain 2
gkrel1    init      0      ; Envelope: Release 2
gkfqstart init      20000  ; Filter: Start, 20 to 20000
gkfqtime  init      0.25   ; Duration, 0.0001 to 3600
gkfqend   init      20000  ; Filter: End, 20 to 20000
gklfotype init      1      ; LFO: Shape, 0 to 5
gkmeth1   init      1      ; Method, 0 to 6
gkfn      init      0      ; Table number, 0 to 10
gkspread  init      0.5    ; Spread, 0 to 1
gkdetune  init      0      ; Detune, -0.5 to 0.5
gklfoamp  init      0      ; LFO: Amplitude, 0 to 50
gklforate init      4.7    ; LFO: Rate, 0 to 20
gkq       init      0.05   ; Q, 0 to 0.99
gkcenttmp init      0      ; Cents, -100 to 100
gksemi    init      0      ; Semitones, -12 to 12
gkvoices  init      0      ; Voices
gkporttime init      0     ; Glide, 0 to 0.5

giWin1    ftgen     1, 0, 16384, 10, 1
giWin2    ftgen     2, 0, 16384, 20, 6, 1
giWin3    ftgen     3, 0, 16384, 20, 3, 1
giWin4    ftgen     4, 0, 16384, 11, 50, 1, 1
giWin5    ftgen     5, 0, 16384, 9, 1, 3, 0, 3, 1, 0, 9, 0.3333, 180

          maxalloc  3, 1

gkmeth    init      1

          instr     1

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

          instr     2
; ;Tuning Block:

gkbend    init      0      ; pitch bend
imidinn   =         p4
kcent     =         gkcenttmp * 0.01
gkfrq1    =         cpsmidinn(imidinn + gksemi + kcent + gkbend)
gkfrq2    =         cpsmidinn(imidinn + gksemi + kcent + gkdetune + gkbend)
giPluckBase =         cpsmidinn(imidinn+i(gksemi)+.01*i(gkcenttmp))
giamp     =         1*p5/127 ; velocity

gkenv     madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
          schedkwhen 1, 0, 1, 3, 0, 3600
          endin

          instr     3
igainfix  =         2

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
aout1     pluck     gkenv*giamp, kfrq1+klfo, max:i(giPluckBase, 1), i(gkfn), i(gkmeth), 1, 0
aout2     pluck     gkenv*giamp, kfrq2+klfo, max:i(giPluckBase*powoftwo(i(gkdetune)/12), 1), i(gkfn), i(gkmeth), 1, 0

aoutA     moogladder aout1, kfilt, gkq
aoutB     moogladder aout2, kfilt, gkq

aout1     balance   aoutA, aout1
aout2     balance   aoutB, aout2

; ;Spread Section:
aoutL     =         ((aout1 * gkspread) + (aout2 * (1 - gkspread))) *.75
aoutR     =         ((aout1 * (1-gkspread)) + (aout2 * gkspread))   *.75

aoutL     dcblock2  aoutL
aoutR     dcblock2  aoutR
          outs      (aoutL*igainfix)*.62, (aoutR*igainfix)*.62

          endin
</CsInstruments>
<CsScore>
i 1 0 7.5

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
