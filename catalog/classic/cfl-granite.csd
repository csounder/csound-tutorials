<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-granite.csd: Granite
; Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  Granite
; ; by Colman O'Reilly
; ; www.csoundforlive.com
gkatt     init      0.001                  ; Envelope: Attack, 0.001 to 6
gkdec     init      1                      ; Envelope: Decay, 0 to 1
gksus     init      1                      ; Envelope: Sustain, 0 to 1
gkrel     init      0.4                    ; Envelope: Release, 0 to 6
gkfqstart init      0                      ; Start frequency
gkfqtime  init      0                      ; Frequency: Time
gkfqend   init      0                      ; End frequency
gkq       init      0                      ; Resonance, 0 to 1
gkspread  init      0.5                    ; Spread, 0 to 1
gkdetune  init      0                      ; Detune, -0.5 to 0.5
gklfoamp  init      0                      ; LFO: Amplitude, 0 to 50
gklforate init      4.7                    ; LFO: Rate, 0 to 20
gklfotype init      1                      ; LFO: Shape, 0 to 5
gkcenttmp init      0                      ; Cents, -100 to 100
gksemi    init      0                      ; Semitones, -12 to 12
gkvoices  init      8                      ; Number of voices, 1 to 16
gkgrrate  init      100                    ; Grain: Rate, 1 to 200
gkfrpow   init      0                      ; Frequency: Distribution, -1 to 1
gkwave    init      2                      ; Wave shape, 0 to 4
gkwin     init      3                      ; Envelope shape, 1 to 9
gkgdur    init      0.07                   ; Grain: Size, 0.001 to 0.1
gkrandfrq init      0.01                   ; Frequency: Variation, 0.001 to 2
gkdelfo   init      0.5                    ; LFO: Onset delay, 0 to 30
gkfco     init      20000                  ; Filter: Cutoff frequency, 20 to 20000
gkfiltatt init      1                      ; Filter: Attack, 0.001 to 6
gkfiltdec init      1                      ; Filter: Sustain, 0 to 1
gkfiltsus init      1                      ; Filter: Decay, 0 to 1
gkfiltrel init      0.5                    ; Filter: Release, 0.001 to 6
gkfiltadsrbypass init      0               ; Filter: ADSR bypass, 0 to 1

giWin1    ftgen     1, 0, 4096, 20, 1, 1   ; Hamming
giWin2    ftgen     2, 0, 4096, 20, 2, 1   ; von Hann
giWin3    ftgen     3, 0, 4096, 20, 3, 1   ; Triangle (Bartlett)
giWin4    ftgen     4, 0, 4096, 20, 4, 1   ; Blackman (3-term)
giWin5    ftgen     5, 0, 4096, 20, 5, 1   ; Blackman-Harris (4-term)
giWin6    ftgen     6, 0, 4096, 20, 6, 1   ; Gauss
giWin7    ftgen     7, 0, 4096, 20, 7, 1, 6 ; Kaiser
giWin8    ftgen     8, 0, 4096, 20, 8, 1   ; Rectangle
giWin9    ftgen     9, 0, 4096, 20, 9, 1   ; Sync
giWave1   ftgen     10, 0, 16384, 10, 1    ; Sine
giWave2   ftgen     11, 0, 16384, 7, 1, 16384, -1 ; Sawtooth
giWave3   ftgen     12, 0, 16384, 9, 1, 3, 0, 3, 1, 0, 9, 0, .3333, 180 ; square-ish
giWave4   ftgen     13, 0, 4096, 20, 3, 1  ; Triangle (Bartlett)
giWave5   ftgen     14, 0, 4096, 20, 6, 1  ; Gauss

          turnon    2

; ; Voice "Stealing" Instrument
          instr     1999                   ; the end
          event_i   "e", 0, 9
          endin

          instr     2
kinstr    init      3
kactive   active    kinstr
          if kactive > gkvoices then
          turnoff2  kinstr, 1, 0
          endif
          endin

          instr     3
; ;Tuning Block:
gkbend    init      0                      ; pitch bend
imidinn   =         p4
kcent     =         gkcenttmp * 0.01
kfrq1     =         cpsmidinn(imidinn + gksemi + kcent + gkbend)
kfrq2     =         cpsmidinn(imidinn + gksemi + kcent + gkdetune + gkbend)
iamp      =         1*p5/127
kdelfo    tonek     gkdelfo, 10
klfoamp   tonek     gklfoamp, 10
klforate  tonek     gklforate, 10

kenv      madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
kdelfo    madsr     i(gkdelfo), .001, 1, 1 ; lfo onset delay
klfo      lfo       klfoamp*kdelfo, klforate, i(gklfotype)

kphs      =         .5
kfmd      tonek     gkrandfrq, 20
kfmd1     =         kfmd * kfrq1
kfmd2     =         kfmd * kfrq2
kgdur     tonek     gkgdur, 20
kdens     tonek     gkgrrate, 20
imaxovr   =         100
kfrpow    tonek     gkfrpow, 20
kprpow    =         0
kpmd      =         0.5
kwave     =         gkwave + 10

kchange   changed   gkwin
          if kchange == 1 then
          reinit    START
          endif
START:
aout1     grain3    (kfrq1+klfo), kphs, kfmd1, kpmd, kgdur, kdens, imaxovr, kwave, i(gkwin), kfrpow, kprpow, 0, 64
aout2     grain3    (kfrq2+klfo), kphs, kfmd2, kpmd, kgdur, kdens, imaxovr, kwave, i(gkwin), kfrpow, kprpow, 0, 64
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
aout1     clip      aout1, 0, 1
aout2     clip      aout2, 0, 1
imoregain =         3
aout1     =         aout1 * imoregain
aout2     =         aout2 * imoregain
          endif

; ;Spread Section:
aoutL     =         ((aout1 * gkspread) + (aout2 * (1 - gkspread))) *.5
aoutR     =         ((aout1 * (1-gkspread)) + (aout2 * gkspread))   *.5

igainfix  =         .2
          outs      (aoutL*kenv*igainfix)*2.6, (aoutR*kenv*igainfix)*2.6
          endin
</CsInstruments>
<CsScore>
i 1999 0 9  ; stops after 9 seconds
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 0   0.57 48 100
i 3 0.6 0.57 55 80
i 3 1.2 0.57 60 90
i 3 1.8 0.57 63 85
i 3 2.4 0.57 67 95
i 3 3   0.57 72 110
i 3 3.6 0.57 70 90
i 3 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
