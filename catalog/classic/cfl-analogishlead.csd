<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-analogishlead.csd: Analogish Lead
; Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ; AnalogishLead
; ; by Colman O'Reilly
; ; www.csoundforlive.com
gkatt     init      0.001  ; Envelope: Attack, 0.001 to 6
gkdec     init      1      ; Envelope: Decay, 0 to 1
gksus     init      1      ; Envelope: Sustain, 0 to 1
gkrel     init      0.001  ; Envelope: Release, 0.001 to 6
gkatt1    init      0      ; Envelope: Attack 2
gkdec1    init      0      ; Envelope: Decay 2
gksus1    init      0      ; Envelope: Sustain 2
gkrel1    init      0      ; Envelope: Release 2
gkfqstart init      100    ; Filter: Start, 20 to 20000
gkfqtime  init      0.015625 ; Duration, 0.0001 to 3600
gkfqend   init      20000  ; Filter: End, 20 to 20000
gklfotype init      1      ; LFO: Shape, 0 to 5
gkleak    init      1.001  ; Leak, 0.001 to 1.001
gknyx     init      0.5    ; Saturation, 0 to 1
gkwave    init      1      ; Recall wave shape, 1 to 3
gkpw      init      0.5    ; Pulse width, 0.01 to 0.99
gkspread  init      0.5    ; Spread, 0 to 1
gkdetune  init      0      ; Detune, -0.5 to 0.5
gklfoamp  init      0      ; LFO: Amplitude, 0 to 50
gklforate init      4.7    ; LFO: Rate, 0 to 20
gkq       init      0.05   ; Q, 0 to 0.99
gkcenttmp init      0      ; Cents, -100 to 100
gksemi    init      0      ; Semitones, -12 to 12
gkporttime init      0     ; Glide, 0 to 0.5

; Original effective GUI defaults in native channel units.

          seed      0

; schedkwhen max-count alone races when several MIDI notes arrive in one k-cycle.
          maxalloc  3, 1
          instr     1999   ; the end
          event_i   "e", 0, 8
          endin

          instr     2
; ;Tuning Block:

gkbend    init      0      ; pitch bend
imidinn   =         p4
kcent     =         gkcenttmp * 0.01
gkfrq1    =         cpsmidinn(imidinn + gksemi + kcent + gkbend)
gkfrq2    =         cpsmidinn(imidinn + gksemi + kcent + gkdetune + gkbend)
giamp     =         1*p5/127 ; velocity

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

kSwitch   changed   gkwave
          if kSwitch=1 then
          reinit    START
          endif

START:
iSafeLeak =         limit:i(i(gkleak), 0.001, 0.999999)
aout1     vco       giamp*gkenv, kfrq1+klfo, i(gkwave), gkpw, 1, 1, iSafeLeak, i(gknyx)
aout2     vco       giamp*gkenv, kfrq2+klfo, i(gkwave), gkpw, 1, 1, iSafeLeak, i(gknyx)
          rireturn

aoutA     moogladder aout1, kfilt, gkq
aoutB     moogladder aout2, kfilt, gkq

aout1     balance   aoutA, aout1
aout2     balance   aoutB, aout2

; ;Spread Section:
aoutL     =         ((aout1 * gkspread) + (aout2 * (1 - gkspread))) *.5
aoutR     =         ((aout1 * (1-gkspread)) + (aout2 * gkspread))   *.5

aoutL     clip      aoutL, 1, .99
aoutR     clip      aoutR, 1, .99
          outs      aoutL*.86, aoutR*.86
          endin
</CsInstruments>
<CsScore>
i 1999 0 8  ; stops after 8 seconds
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
