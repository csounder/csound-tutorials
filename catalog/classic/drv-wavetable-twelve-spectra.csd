<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-wavetable-twelve-spectra.csd: Twelve Spectra
; Kerin Aranzamendi. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.
; Kerin Aranzamendi
; instrument will be triggered by keyboard widget

; ;;;;;;;;;;;;;;;wavetable

gif1      ftgen     1, 0, 16384, 10, 1                          ; Onda Seno
gif2      ftgen     2, 0, 16384, 10, 1, .5, .33, .25, .2        ; Onda Saw 5x
gif3      ftgen     3, 0, 16384, 10, 1, 0, .33, 0, .2, 0, .14   ; Onda Sqr 4x
gif4      ftgen     4, 0, 16384, 10, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, .2 ; ep1defuria
gif5      ftgen     5, 0, 16384, 9, 1, 1, 0, 13, .2, 0          ; ep1.2furia
gif6      ftgen     6, 0, 16384, 9, 1, 1, 0, 6.25, .2, 0, 17.4, .1, 0 ; ep2defuria
gif7      ftgen     7, 0, 16384, 9, 1, 1, 0, 2.7, .5, 0, 6.75, .2, 0 ; Vibrafono
gif8      ftgen     8, 0, 16384, 9, 1, 1, 0, 1.42, .8, 0, 1.53, .4, 0, 1.77, .2, 0, 1.94, .1, 0 ; timbal
gif9      ftgen     9, 0, 16384, 9, 1, 1, 0, 2.02, .5, 0, 2.35, 1, 0, 3.35, .6, 0, 4.27, .5, 0 ; tingsha bell
gif11     ftgen     11, 0, 16384, 9, 1, .2, 0, 1.51, .9, 0, 1.6, .9, 0, 3.01, 1, 0, 3.75, .5, 0, 5.67, .5, 0 ; piedra caÃÂ±on chaco
gif12     ftgen     12, 0, 16384, 9, .92, .51, 0, 1.19, .37, 0, 1.71, .65, 0, 2.74, .33, 0, 3.76, .68, 0, 4.07, .34, 0 ; Bell Tone. JC Risset. 1969-#430
gif13     ftgen     13, 0, 16384, 7, -1, 16384, 1               ; rampaasc
gif14     ftgen     14, 0, 16384, 7, 1, 16384, -1               ; rampadsc
gif15     ftgen     15, 0, 16384, 7, -1, 8192, 1, 8192, -1      ; tri
gif16     ftgen     16, 0, 16384, 7, 0, 4096, 1, 8192, -1, 4096, 0 ; tri2
gif17     ftgen     17, 0, 16384, 7, 1, 8492, 1, 0, -1, 8492, -1 ; square
gif18     ftgen     18, 0, 16384, 7, 1, 4096, 1, 0, -1, 12288, -1 ; pulse1/4

          instr     07
; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;modulo del generador de audio,

; ;;;;;;;;;;;;;;;afinador

kfine     init      0                                           ; Tuner: Fine, -1 to 1
krange    init      0                                           ; Tuner: Range, -3 to 3
kcoarse   init      0                                           ; Tuner: Coarse, -12 to 12
kfine     pow       2, (kfine / 12)
kcoarse   pow       2, (kcoarse / 12)
krange    pow       2, krange

; ;;;;;;;;;;;;;;;;;pitchEG

iA2       =         0.001                                       ; Pitch envelope: Attack, 0.001 to 10
iD2       =         0.001                                       ; Pitch envelope: Decay, 0.001 to 10
iS2       =         0.8                                         ; Pitch envelope: Sustain, 0 to 1
iR2       =         0.001                                       ; Pitch envelope: Release, 0.001 to 10
kBPiEG    init      0                                           ; Pitch envelope: On

kPiEG     madsr     iA2, iD2, iS2, iR2

; boton

          if kBPiEG == 0 then
kPiEG     =         1
          endif

; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;modulo de filtros

; ;;;;;;;;;;;;;;;;;;;;FILTROS
kcutoff   init      20000                                       ; Filters: Cutoff, 20 to 20000
kreson    init      0.004                                       ; Filters: Resonance, 0 to 1

; ;;;;;;;;;;;;;;;;;AEGfiltros

iA3       =         0.0001                                      ; Amplitude envelope filter: Attack, 0.001 to 10
iD3       =         0.001                                       ; Amplitude envelope filter: Decay, 0.001 to 10
iS3       =         1                                           ; Amplitude envelope filter: Sustain, 0 to 1
iR3       =         0.001                                       ; Amplitude envelope filter: Release, 0.001 to 10
kBFilEG   init      0                                           ; Amplitude envelope filter: On

kFilEG    madsr     iA3, iD3, iS3, iR3

; boton

          if kBFilEG == 0 then
kFilEG    =         1
          endif

; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;modulo del amplificador

; ;;;;;;;;;;;;;;;;amplitud

kvol      init      0.8                                         ; Amplitude: Volume, 0 to 1
kpan      init      0.8                                         ; Amplitude: Pan, 0 to 1

; ;;;;;;;;;;;;;;;;;AEGampli

iA1       =         0.001                                       ; Amplitude envelope: Attack, 0.001 to 10
iD1       =         0.001                                       ; Amplitude envelope: Decay, 0.001 to 10
iS1       =         0.8                                         ; Amplitude envelope: Sustain, 0 to 1
iR1       =         0.001                                       ; Amplitude envelope: Release, 0.001 to 10
kBAEG     init      0                                           ; Amplitude envelope: On

kAEG      madsr     iA1, iD1, iS1, iR1

; boton

          if kBAEG == 0 then
kAEG      =         1
          endif

; ;;;;;;;;;;;;;;;;;LFOampli

kLsw1     init      0                                           ; LFO to amplitude: On
iLWF1     =         1                                           ; LFO to amplitude: Wave, 1 to 6: Sine | Tri | Sqr bi | Sqr uni | saw up | saw down
kLrate1   init      2                                           ; LFO to amplitude: Rate, 0 to 20
kLamount1 init      0.25                                        ; LFO to amplitude: Amount, 0 to 1
iLWF1     =         iLWF1 - 1                                   ; cabbage envia 1 cs necesita 0

kLFO1     lfo       kLamount1, kLrate1, iLWF1
kLFO1     =         4 - (4 - 1)* (1 - kLFO1) * .5

          if kLsw1 == 0 then
kLFO1     =         1
          endif

iWF       =         1                                           ; Oscillator wave, 1 to 17: Sino | Sawx5 | Sqrx4 | EP1_deFuria | Ep1_gen9 | Ep2_deFuria | Vib_defuria | Timpani | Tingsha_bell | chaco_rock | Bell_tone | SAW_asc | SAW_dsc | tri_1 | tri_2 | square_line | pulse1/4
a1        oscili    (p5/127*0dbfs)*kAEG* kLFO1, cpsmidinn(p4) *kfine * krange * kcoarse*kPiEG, iWF
a2        moogladder a1, kcutoff * kFilEG, kreson
          outs      (a1 * kvol * (1-kpan))*.47, (a1 * kvol *kpan)*.47

          endin
</CsInstruments>
<CsScore>
; causes Csound to run for about 7000 years...

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 7 0   0.66 48 100
i 7 0.6 0.66 55 80
i 7 1.2 0.66 60 90
i 7 1.8 0.66 63 85
i 7 2.4 0.66 67 95
i 7 3   0.66 72 110
i 7 3.6 0.66 70 90
i 7 4.2 1.32 67 80
i 7 5.4 3    48 85
i 7 5.4 3    60 85
i 7 5.4 3    63 85
i 7 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
