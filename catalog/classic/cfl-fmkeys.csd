<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-fmkeys.csd: FM Keys
; Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  FM Keys
; ; by Colman O'Reilly
; ; www.colmanoreilly.com
gkcenttmp init      0      ; Cents, -100 to 100
gksemi    init      0      ; Semitones, -12 to 12
gkatt     init      0.01   ; Envelope: Attack, 0.001 to 6
gkdec     init      0.8    ; Envelope: Decay, 0 to 1
gksus     init      0.8    ; Envelope: Sustain, 0 to 1
gkrel     init      0.08   ; Envelope: Release, 0.001 to 6
gkspread  init      0.5    ; Spread, 0 to 1
gkdetune  init      0      ; Detune, -0.5 to 0.5
gklfoamp  init      0      ; LFO: Amplitude, 0 to 50
gklforate init      4.7    ; LFO: Rate, 0 to 20
gkq       init      0      ; Resonance, 0 to 1
gklfotype init      1      ; LFO: Shape, 0 to 5
gkvoices  init      12     ; Number of voices, 1 to 24
gkinstr   init      0      ; Instrument select, 0 to 2
gkc1      init      6.77   ; Modulation index, 0.001 to 10
gkvdepth  init      0.005  ; Vibrato: Depth, 0.001 to 5
gkvrate   init      6      ; Vibrato: Rate, 0.001 to 10
gkdelfo   init      0.5    ; LFO: Onset delay, 0 to 30
gkfco     init      20000  ; Filter: Cutoff frequency, 20 to 20000
gkfiltatt init      1      ; Filter: Attack, 0.001 to 6
gkfiltdec init      1      ; Filter: Decay, 0 to 1
gkfiltsus init      1      ; Filter: Sustain, 0 to 1
gkfiltrel init      0.5    ; Filter: Release, 0 to 1
gkfqstart init      0      ; Start frequency
gkfiltadsrbypass init      0 ; Filter: End, 0 to 1

          turnon    3
          instr     1999   ; the end
          event_i   "e", 0, 9
          endin

          instr     2
gkbend    init      0      ; pitch bend
imidinn   =         p4
kcent     =         gkcenttmp * 0.01
kfrq1     =         cpsmidinn(imidinn + gksemi + kcent + gkbend)
kfrq2     =         cpsmidinn(imidinn + gksemi + kcent + gkdetune + gkbend)
kfrqb31   =         cpsmidinn(imidinn + gksemi + kcent + gkbend - 19)
kfrqb32   =         cpsmidinn(imidinn + gksemi + kcent + gkdetune + gkbend - 19)
iamp      =         .2*p5/127

igain     =         2.5
kc1       tonek     gkc1, 10
kvdepth   tonek     gkvdepth, 10
kvrate    tonek     gkvrate, 10
kdelfo    tonek     gkdelfo, 10
klfoamp   tonek     gklfoamp, 10
klforate  tonek     gklforate, 10

kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
kdelfo    madsr     i(gkdelfo), .001, 1, 1 ; lfo onset delay
klfo      lfo       klfoamp*kdelfo, klforate, i(gklfotype)

          if gkinstr == 0 then
aout1     fmb3      iamp*kenv, kfrqb31+klfo, kc1, 5, kvdepth, kvrate, 1, 1, 1, 1, 1
aout2     fmb3      iamp*kenv, kfrqb32+klfo, kc1, 5, kvdepth, kvrate, 1, 1, 1, 1, 1
          elseif gkinstr == 1 then
aout1     fmrhode   iamp*kenv, kfrq1+klfo, kc1, 0, gkvdepth, gkvrate, 1, 1, 1, 2, 1
aout2     fmrhode   iamp*kenv, kfrq2+klfo, kc1, 0, gkvdepth, gkvrate, 1, 1, 1, 2, 1
          elseif gkinstr == 2 then
aout1     fmwurlie  iamp*kenv, kfrq1+klfo, kc1, 1, kvdepth, kvrate, 1, 1, 1, 2, 1
aout2     fmwurlie  iamp*kenv, kfrq2+klfo, kc1, 1, kvdepth, kvrate, 1, 1, 1, 2, 1
          endif

          if gkfiltadsrbypass == 0 then
aoutA     moogladder aout1, gkfco, gkq*.99
aoutB     moogladder aout2, gkfco, gkq*.99
aout1     balance   aoutA, aout1
aout2     balance   aoutB, aout2
          else
kfilt     madsr     i(gkfiltatt), i(gkfiltdec), i(gkfiltsus), i(gkfiltrel)
aout1     moogladder aout1, kfilt*gkfco, gkq
aout2     moogladder aout2, kfilt*gkfco, gkq
aout1     clip      aout1, 0, 1
aout2     clip      aout2, 0, 1
imoregain =         3
aout1     =         aout1 * imoregain
aout2     =         aout2 * imoregain
          endif

; ;Spread Section:
aoutL     =         ((aout1 * gkspread) + (aout2 * (1 - gkspread))) *.5
aoutR     =         ((aout1 * (1-gkspread)) + (aout2 * gkspread))   *.5
          outs      aoutL*igain, aoutR*igain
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
f 1 0 32768 10 1
f 2 0 256 1 "fwavblnk.aiff" 0 0 0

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
