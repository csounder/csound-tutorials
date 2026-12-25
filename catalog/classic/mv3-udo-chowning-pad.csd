<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-chowning-pad.csd: Chowning Pad
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    CHOWPad, a, kkii

kamp, knote, ifilter, ifunc xin

gitemp1   ftgen     0, 0, 4096, 10, 1

kamp2     linenr    kamp, .2, 2, .01
aop1      foscil    kamp2, 1, knote, knote, 2, ifunc
aop2      foscil    kamp2, 1, knote+2, knote+2, 2, ifunc
aop3      foscil    kamp2, 1, knote-2, knote-2, 2, ifunc
aouf      =         aop1 + aop2 + aop3
kfrs      oscil     200, .2, gitemp1
kfr       =         kfrs + 500
aoul      tone      aouf, kfr
aour      reson     aouf, kfr*4, ifilter
aout      =         (aour/3 + aoul)/20
          xout      aout
          endop

; Csd basic

          instr     1

iampmidi  =         12000*p5/127
ifreq     =         cpsmidinn(p4)
klfo      oscil     8, 1, 2, -1
a1        CHOWPad   iampmidi, ifreq+klfo, 100, 3
          outs      a1/64251, a1/64251
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
f 2 0 4096 10 1 2 3 1 1
f 3 0 4096 7 0 512 1 512 0 512 1 1024 -1 512 0 512 -1 512 0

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
