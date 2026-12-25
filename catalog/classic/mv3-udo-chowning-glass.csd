<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-chowning-glass.csd: Chowning Glass
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    CHOWglass, a, kki

kamp, knote, ifunc xin

kgate     linenr    kamp, 0, .2, .01
imfreq    =         1.4 * 200
immax     =         10 * imfreq
kmenv     linseg    1, 5/6, 0, 5 - (5/6), 0
koenv     expseg    0.8, 5/6, 1, 5 - (5/6), .01
amod      poscil    kmenv * immax, 1.414*knote, ifunc
aout      poscil    koenv * 1, knote + amod, ifunc

          xout      aout*kgate

          endop

; Csd basic

          instr     1

iampmidi  =         10000*p5/127
ifreq     =         cpsmidinn(p4)

a1        CHOWglass iampmidi, ifreq, 1

          outs      a1/32768, a1/32768

          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1
f 2 0 4096 10 1 2 3 1 1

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
