<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-fmgranular.csd: FM Granular
; Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  FMgranular
; ; by Colman O'Reilly
; ; www.csoundforlive.com

gkatt     init      0.005     ; Envelope: Attack, 0.005 to 6
gkdec     init      0.8       ; Envelope: Decay, 0 to 1
gksus     init      0.8       ; Envelope: Sustain, 0 to 1
gkrel     init      0.5       ; Envelope: Release, 0 to 6
gkatt1    init      3.75      ; Modulator: Modulation attack, 0.001 to 6
gkdec1    init      0.35      ; Modulator: Modulation decay, 0 to 1
gksus1    init      0.2       ; Modulator: Modulation sustain, 0 to 1
gkrel1    init      0.5       ; Modulator: Modulation release, 0 to 6
gklfotype init      0         ; LFO: Shape, 0 to 5
gkindex   init      5         ; Modulator: Modulation index, 0 to 50
gkCarRatio init      1        ; Carrier: Ratio master, 0 to 100
gkModRatio init      1        ; Modulator: Modulation ratio master, 0 to 100
gkspread  init      0.5       ; Spread, 0 to 1
gkdetune  init      0         ; Detune, -0.5 to 0.5
gklfoamp  init      0         ; LFO: Amplitude, 0 to 50
gklforate init      4.7       ; LFO: Rate, 0 to 20
gkq       init      0         ; Resonance, 0 to 1
gkcenttmp init      0         ; Cents, -100 to 100
gksemi    init      0         ; Semitones, -12 to 12
gkvoices  init      4         ; Number of voices, 1 to 5
gkmoddens init      30        ; Modulator: Modulation grain rate, 1 to 100
gkmodampdev init      0.1     ; Modulator: Modulation amplitude deviation, 0 to 1
gkmodpitchdev init      0     ; Modulator: Modulation pitch deviation, -10 to 10
gkmodsize init      0.01      ; Modulator: Modulation grain size, 0.001 to 0.01
gkcardens init      100       ; Carrier: Grain rate, 1 to 100
gkcarampdev init      0.1     ; Carrier: Amplitude deviation, 0 to 1
gkcarpitchdev init      0     ; Carrier: Pitch deviation, -10 to 10
gkcarsize init      0.09      ; Carrier: Grain size, 0.001 to 0.1
gkdelfo   init      0.5       ; LFO: Onset delay, 0 to 30
gkfco     init      20000     ; Filter: Cutoff frequency, 20 to 20000
gkfiltatt init      1         ; Filter: Attack, 0.001 to 6
gkfiltdec init      1         ; Filter: Decay, 0 to 1
gkfiltsus init      1         ; Filter: Sustain, 0 to 1
gkfiltrel init      0.5       ; Filter: Release, 0.001 to 6
gkfqstart init      0         ; Start frequency
gkfiltadsrbypass init      0  ; Filter: ADSR bypass, 0 to 1
          seed      0

          turnon    3

giWin1    ftgen     1, 0, 4096, 20, 1, 1 ; Hamming
giWave1   ftgen     10, 0, 16384, 10, 1 ; Sine
          instr     1999      ; the end
          event_i   "e", 0, 10
          endin

          instr     1
gkCarAmp  =         .5

          endin

          instr     2

; ;Tuning Block:
gkbend    init      0         ; pitch bend
imidinn   =         p4
kcent     =         gkcenttmp * 0.01
kbasefreq1 =         cpsmidinn(imidinn + gksemi + kcent + gkbend)
kbasefreq2 =         cpsmidinn(imidinn + gksemi + kcent + gkdetune + gkbend)
klfoamp   tonek     gklfoamp, 10
klforate  tonek     gklforate, 10
kdelfo    madsr     i(gkdelfo), .001, 1, 1 ; lfo onset delay

kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
kenv1     madsr     i(gkatt1), i(gkdec1), i(gksus1), i(gkrel1) ; mod envg
klfo      lfo       klfoamp*kdelfo, klforate, i(gklfotype)

kmoddens  tonek     gkmoddens, 20
kmodampdev tonek     gkmodampdev, 20
kmodpitchdev tonek     gkmodpitchdev, 20
kmodsize  tonek     gkmodsize, 20
kcardens  tonek     gkcardens, 20
kcarampdev tonek     gkcarampdev, 20
kcarpitchdev tonek     gkcarpitchdev, 20
kcarsize  tonek     gkcarsize, 20
kModRatio tonek     gkModRatio, 20
kCarRatio tonek     gkCarRatio, 20
kCarAmp   tonek     gkCarAmp, 20

kpeakdeviation =         kbasefreq1 * gkindex

; ; Modulator Section:
aModulator grain     kpeakdeviation*kenv1, kbasefreq1 * kModRatio, kmoddens, kmodampdev, kmodpitchdev, kmodsize, 10, 1, .5, 1

; ; Carrier Section:
aout1     grain     kCarAmp, ((kbasefreq1 * kCarRatio) + aModulator) + klfo, kcardens, kcarampdev, kcarpitchdev, kcarsize, 10, 1, .5
aout2     grain     kCarAmp, ((kbasefreq2 * kCarRatio) + aModulator) + klfo, kcardens, kcarampdev, kcarpitchdev, kcarsize, 10, 1, .5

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
          endif

; ;Spread Section:
aoutL     =         ((aout1 * gkspread) + (aout2 * (1 - gkspread))) *.5
aoutR     =         ((aout1 * (1-gkspread)) + (aout2 * gkspread))   *.5

iampfix   =         .7

          outs      aoutL*iampfix*kenv, aoutR*iampfix*kenv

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
i 1999 0 10  ; stops after 10 seconds
f 1 0 16384 10 1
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
