<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-chowning-loop.csd: Chowning Loop
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    CHOWLoop, a, kki

gitemp1   ftgen     0, 0, 513, 5, .7, 16, .8, 48, 1, 64, .8, 128, .2, 256, .001

gitemp2   ftgen     0, 0, 513, 7, 0, 12, 1, 52, 0, 460, 0

kamp, kfreq, ifunc xin

kgate     linenr    kamp, 0, .2, .01
i1        =         1/.2
idev1     =         0 * 110
idev2     =         (25-0) * 110
ampcar    poscil    1, i1, gitemp1
ampmod    poscil    idev2, i1, gitemp2
amod      oscili    ampmod+idev1, kfreq*1, ifunc
asig      oscili    ampcar, kfreq+amod, ifunc

          xout      asig*kgate

          endop

          instr     1
iamp      =         3000*p5/127

ifreq     =         cpsmidinn(p4)

a1        CHOWLoop  iamp, ifreq, 1

          outs      a1/9930, a1/9930
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1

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
