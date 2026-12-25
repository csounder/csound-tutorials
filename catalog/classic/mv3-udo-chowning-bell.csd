<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-chowning-bell.csd: Chowning's Bell as an Opcode
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    CHOWrebell, a, kki

gifc2     ftgen     0, 0.0, 512, 7, 1, 512, 1
gifc3     ftgen     0, 0.0, 512, 7, .5, 512, .5
gifc4     ftgen     0, 0.0, 513, 7, 1, 512, 0, 1, 0
gifc5     ftgen     0, 0.0, 513, 7, 0, 512, 1, 1, 1
gifc6     ftgen     0, 0.0, 513, 7, 1, 256, 0, 256, 1, 1, 1

kamp, knote, ifunc xin

kgate     linenr    kamp, 0, 1.5, .01
kpitch1   =         knote
kpitch2   =         kpitch1 * 1.001
kpitch3   =         kpitch1 * 0.998
imodbase  =         (19 <= 5 ? 19 : 5)
imodmax   =         (19 <= 5 ? 5 : 19)
indxbase  =         (1 <= 2 ? 1 : 2)
indxmax   =         (1 <= 2 ? 2 : 1)
kmodchg   oscil1i   0.00, (imodmax - imodbase), p3, gifc4
kmod      =         imodbase + kmodchg
kndxchg   oscil1i   0.00, (indxmax - indxbase), 5, gifc5
kndx      =         indxbase + kndxchg
afm1      foscili   (1*.45), kpitch1, 1, kmod, kndx, ifunc
afm2      foscili   (1*.35), kpitch2, 1, kmod, kndx, ifunc
afm3      foscili   (1*.32), kpitch3, 1, kmod, kndx, ifunc
afmttl    =         afm1+afm2+afm3
aosc1     poscil    (1 *.45), kpitch1, ifunc
aosc2     poscil    (1 *.35), kpitch2, ifunc
aosc3     poscil    (1 *.32), kpitch3, ifunc
aoscttl   =         aosc1+aosc2+aosc3
afm       =         afmttl - aoscttl  ;
icfbase   =         (3000 <= 12000 ? 3000 : 12000)
icfmax    =         (3000 <= 12000 ? 12000 : 3000)
kcfchg    oscil1i   0.00, (icfmax - icfbase), 5, gifc6
kcf       =         icfbase + kcfchg
ibwbase   =         (100 <= 400 ? 100 : 400)
ibwmax    =         (100 <= 400 ? 400 : 100)
kbwchg    oscil1i   0.00, (ibwmax - ibwbase), 5, gifc6
kbw       =         ibwbase + kbwchg
aflt1     reson     afm, kcf, kbw, 1
aflt2     reson     afm, (kcf*.9), (kbw*1.11), 1
abal      balance   (aflt1+aflt2), afm
asig      envlpx    abal, .2, gifc5, (gifc5*.39), gifc5, 1, .01

          xout      asig*kgate

          endop

          instr     1

iampmidi  =         10000*p5/127
ifreq     =         cpsmidinn(p4)

a1        CHOWrebell iampmidi, ifreq, 1

          outs      a1/39010, a1/39010

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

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
