<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-chowning-clarinet.csd: Chowning's Clarinet as an Opcode
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    CHOWNClar, a, kk
gitemp1   ftgen     0, 0, 8192, -12, 8
gitemp2   ftgen     0, 0, 8192, 9, 1, 1, 0
gitemp3   ftgen     0, 0, 8192, 9, 1, 1, 90

kamp, knote xin
; inote          cpsmidib
; iveloc         ampmidi 1
kgate     linenr    kamp, 0, 1, .01
kenv      linseg    0, 0.1, 1, 2-0.3, 1, 0.2, 0
kramp     linseg    0, 2/2, 4, 2/2, 0
k1        =         kramp * (.8 - 1/.8)/2
k2a       =         kramp * (.8 + 1/.8)/2
k2b       =         200 * k2a
k3a       table     k1*2, gitemp1, 0, 0, 0
k3b       =         k3a * (-1/2)
a1        poscil    k2b, knote*2, gitemp3
a2        poscil    k1, knote*2, gitemp3
a3        =         kenv* exp(a2+k3b)
asig      poscil    a3, knote+a1, gitemp2
          xout      asig*kgate
          endop

          instr     1
iamp      =         3000*p5/127
ifreq     =         cpsmidinn(p4)
kadsr     madsr     1, .2, 1, .8
a1        CHOWNClar iamp*kadsr, ifreq
          outs      a1/32768, a1/32768
          endin
</CsInstruments>
<CsScore>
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
