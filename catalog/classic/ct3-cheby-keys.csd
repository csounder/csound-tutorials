<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-cheby-keys.csd: Chebyshev Tones
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

inote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc, 0, .5, .01

i1        =         inote
; LONG OR SHORT CHEBY VARIANT
k1        linen     .5, 3*.4, 3, 5*.2                           ; DRIVING OSCIL ENV
k2        line      1, 3, .5
k1        =         k2*k1
k10       expseg    .0001, 3/20, .142, .85*3, .142*.8, 3, .0001 ; AMP ENV
a1        oscili    k1, i1, 3
a2        tablei    a1, 32, 1, .5                               ; TABLES A1 TO FN13, OTHERS NORMALIZE
a3        balance   a2, a1
a4        comb      a3, 1, 1/i1
a5        =         ((a3*.15)+(a4*.25))*k10
          outall    a5*kgate
          endin
</CsInstruments>
<CsScore>
f 1 0 513 10 1  ; SINE
f 3 0 513 10 3 1 0 .25 .3 .76
f 4 0 513 9 1 1 90  ; COSINE
f 5 0 513 10 1 .2 0 .06 0 .4  ; ALTERED SINE
f 8 0 256 7 0 0 1 128 1 0 -1 128 -1  ; SQUARE
f 31 0 513 13 1 1 .9 .8 .7 .6 .5 .4 .3 .2 .1  ; GEN 13 FOR TABLE LOOK UP
f 32 0 513 13 1 1 .9 .8 .7 .6 .7 .8 .9 1  ; GEN 13 FOR TABLE LOOK UP

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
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
e
</CsScore>
</CsoundSynthesizer>
