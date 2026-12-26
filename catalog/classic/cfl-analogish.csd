<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-analogish.csd: Analogish
; Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ; Analogish
; ; by Colman O'Reilly
; ; www.csoundforlive.com
gkatt     init      0.03   ; Envelope: Attack, 0.001 to 6
gkdec     init      1      ; Envelope: Decay, 0 to 1
gksus     init      1      ; Envelope: Sustain, 0 to 1
gkrel     init      0.5    ; Envelope: Release, 0.001 to 6
gkfqtime  init      0      ; Frequency time
gkfqend   init      0      ; End frequency
gklfotype init      1      ; LFO: Shape, 0 to 5
gkleak    init      0.881  ; Leak, 0.001 to 1.001
gknyx     init      0.5    ; Saturation, 0 to 1
gkwave    init      1      ; Recall wave shape, 1 to 3
gkpw      init      0.5    ; Pulse width, 0.01 to 0.99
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

; Original effective GUI defaults in native channel units.

          seed      0

          turnon    22
          instr     1999   ; the end
          event_i   "e", 0, 9
          endin

          instr     1
klfoamp   tonek     gklfoamp, 10
klforate  tonek     gklforate, 10
kdelfo    madsr     i(gkdelfo), .001, 1, 1 ; lfo onset delay
; ;Tuning Block:
gkbend    init      0      ; pitch bend
imidinn   =         p4
kcent     =         gkcenttmp * 0.01
kfrq1     =         cpsmidinn(imidinn + gksemi + kcent + gkbend)
kfrq2     =         cpsmidinn(imidinn + gksemi + kcent + gkdetune + gkbend)
iamp      =         1*p5/127

kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
klfo      lfo       klfoamp*kdelfo, klforate, i(gklfotype)

kSwitch   changed   gkwave
          if kSwitch=1 then
          reinit    START
          endif

START:
iSafeLeak =         limit:i(i(gkleak), 0.001, 0.999999)
aout1     vco       iamp*kenv, kfrq1+klfo, i(gkwave), gkpw, 1, 1, iSafeLeak, i(gknyx)
aout2     vco       iamp*kenv, kfrq2+klfo, i(gkwave), gkpw, 1, 1, iSafeLeak, i(gknyx)
          rireturn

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

aoutL     clip      aoutL, 1, .99
aoutR     clip      aoutR, 1, .99
          outs      aoutL*.76, aoutR*.76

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
i 1999 0 9  ; stops after 9 seconds
f 1 0 16384 10 1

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
