<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-risset-flute-keys.csd: Risset's Flute, No. 100
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0

; FLUTE-LIKE #100

          instr     1

knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc/2, 0, .2, .01

i1        =         .74

k1        randi     (800*.01), 5
k1        =         k1 + 800
k2        oscil     k1, 1/.24, 12
k2        =         k2 + i1
k3        oscil     k2, 1/.12, 5
a1        oscili    k3, knote, 2
a2        =         a1*10
ga1       =         ga1+(.5*a2)  ; p13 = rvb send level
          outall    (a2*kgate)/32768
          endin

          instr     2
knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc/2, 0, .2, .01

k1        oscil     1200, 1/.15, 6
a1        oscili    k1, knote, 1
a2        =         a1*10
ga1       =         ga1+(.5*a2)  ; p9 = rvb send level
          outall    (a2*kgate)/32768
          endin

; GLOBAL REVERB INSTRUMENT

          instr     6
ga1       init      0
a1        reverb    ga1, 1.3     ; p4=reverb time in seconds
a2        =         a1*.5        ; p5=reverb return level
          outall    a2/32768
ga1       =         0
          endin
</CsInstruments>
<CsScore>
; Score for risset's "flute-like" instrument(s)

; WAVEFORMS: INSTRUMENT 1

f 1 0 512 9 1 1 0  ; FUNDAMENTAL

f 2 0 512 10 1 .2 .08 .07  ; FOUR HARMONICS

f 3 0 512 10 1 .4 .2 .1 .1 .05  ; SIX HARMONICS

; Amplitude envelope functions: instrument 1

f 4 0 512 7 0 1 0 49 .2 90 .6 40 .99 25 .9 45 .5 50 .25 50 .12 50 .06 50 .02 62 0

f 5 0 512 7 0 1 0 49 .2 100 .6 50 .99 150 .2 162 0

f 6 0 512 7 0 1 0 49 .2 200 .5 100 .2 162 0

f 7 0 512 7 0 1 0 79 .5 60 .5 20 .99 120 .4 140 .6 92 0

; Amplitude envelope fynctions: instrument 2

f 8 0 512 7 0 1 0 149 .4 200 .99 50 .5 50 .24 62 0

; PITCH ENVELOPE FUNCTIONS: INSTRUMENT 2

f 9 0 512 7 0 1 .895 511 .99

f 10 0 512 7 0 1 .99 511 .99

; DC BIAS FUNCTIONS

f 12 0 512 9 1 .26 0

f 13 0 512 9 1 .3 0
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 6 0   19
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85
</CsScore>
</CsoundSynthesizer>
