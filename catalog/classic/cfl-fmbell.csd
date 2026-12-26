<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-fmbell.csd: FM Bell
; Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ; FmBell
; ; by Colman O'Reilly
; ; www.csoundforlive.com

gkatt     init      0.001  ; Envelope: Attack, 0.001 to 3
gkdec     init      1      ; Envelope: Decay, 0 to 1
gksus     init      1      ; Envelope: Sustain, 0 to 1
gkrel     init      2.5    ; Envelope: Release, 0.001 to 6
gklfotype init      1      ; LFO: Shape, 0 to 5
gkmeth1   init      0      ; Method
gkfn      init      0      ; Table
gkspread  init      0.5    ; Spread, 0 to 1
gkdetune  init      0      ; Detune, -0.5 to 0.5
gklfoamp  init      0      ; LFO: Amplitude, 0 to 20
gklforate init      4.7    ; LFO: Rate, 0 to 20
gkq       init      0      ; Resonance, 0 to 1
gkcenttmp init      0      ; Cents, -100 to 100
gksemi    init      0      ; Semitones, -12 to 12
gkvoices  init      12     ; Number of voices, 1 to 16
gkindex1  init      5      ; Strike tone, 1 to 50
gkcrossfade init      0.9  ; Ring tone, 0.001 to 3
gkvdepth  init      0      ; Vibrato: Depth, 0 to 12
gkvrate   init      0      ; Vibrato: Rate, 0 to 12
gkrev     init      0.8    ; Reverb: Amount, 0.001 to 1
gkmix     init      0.5    ; Reverb: Mix, 0.001 to 1
gkdelfo   init      0.5    ; LFO: Onset delay, 0.01 to 30
gkfco     init      20000  ; Filter: Cutoff frequency, 20 to 20000
gkfiltatt init      1      ; Filter: Attack, 0.001 to 6
gkfiltdec init      1      ; Filter: Decay, 0 to 1
gkfiltsus init      1      ; Filter: Sustain, 0 to 1
gkfiltrel init      0.5    ; Filter: Release, 0.001 to 6
gkfqstart init      0      ; Start frequency
gkfiltadsrbypass init      0 ; Filter: ADSR bypass, 0 to 1
          seed      0

giWin1    ftgen     1, 0, 16384, 10, 1 ; Sine

garevL    init      0
garevR    init      0

          turnon    22
          turnon    3
          instr     1999   ; the end
          event_i   "e", 0, 10
          endin

          instr     1
; Tuning Block:
gkbend    init      0      ; pitch bend
imidinn   =         p4
kcent     =         gkcenttmp * 0.01
kfrq1     =         cpsmidinn(imidinn + gksemi + kcent + gkbend)
kfrq2     =         cpsmidinn(imidinn + gksemi + kcent + gkdetune +gkbend)
iamp      =         1*p5/127

klfoamp   tonek     gklfoamp, 10
klforate  tonek     gklforate, 10
kdelfo    madsr     i(gkdelfo), .001, 1, 1 ; lfo onset delay

kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
klfo      lfo       klfoamp*kdelfo, klforate, i(gklfotype)

kindex    tonek     gkindex1, 20
kindex    =         int(kindex)

aout1     fmbell    kenv*iamp, (kfrq1+klfo), kindex, gkcrossfade, gkvdepth, gkvrate, 1, 1, 1, 1, 1
aout2     fmbell    kenv*iamp, (kfrq2+klfo), kindex, gkcrossfade, gkvdepth, gkvrate, 1, 1, 1, 1, 1

          if gkfiltadsrbypass == 0 then
aoutA     moogladder aout1, gkfco, gkq*.99
aoutB     moogladder aout2, gkfco, gkq*.99
aout1     balance   aoutA, aout1
aout2     balance   aoutB, aout2
          else
kfilt     madsr     i(gkfiltatt), i(gkfiltdec), i(gkfiltsus), i(gkfiltrel)
aout1     moogladder aout1, kfilt*gkfco, gkq
aout2     moogladder aout2, kfilt*gkfco, gkq
aout1     clip      aout1, 0, .99
aout2     clip      aout2, 0, .99
imoregain =         3
aout1     =         aout1 * imoregain
aout2     =         aout2 * imoregain
          endif

; ;Spread Section:
aoutL     =         ((aout1 * gkspread) + (aout2 * (1 - gkspread))) *.5
aoutR     =         ((aout1 * (1-gkspread)) + (aout2 * gkspread))   *.5

          outs      aoutL, aoutR

garevL    =         aoutL*gkmix
garevR    =         aoutR*gkmix

          endin

          instr     3
aoutL, aoutR reverbsc  garevL, garevR, gkrev, 12000

          outs      aoutL, aoutR

          clear     garevL, garevR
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
