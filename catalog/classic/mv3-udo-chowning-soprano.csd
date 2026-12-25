<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-chowning-soprano.csd: Chowning's Soprano as an Opcode
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    CHOWSoprano, a, kki

kveloc, knote, ifunc xin

kgate     linenr    kveloc, 0, 2, .01
k7        =         knote
k2        =         7000
k2        =         (k2/k7)+.5
k2        =         int(k2)
k3        =         .04
k4        =         .25
k5        =         5*.4
k6        =         5
k8        =         k5/k4
k9        =         exp(1.5*log(7000/32767))
k10       =         .00311*log(k7)
k11       =         sqrt(7000/32767)
k12       =         (1-k3)*k11
k13       =         k4*k7
k14       =         k9*k3
a1        linen     k12, .1, 3, .08
a2        poscil    k13, k7, ifunc
a8        =         k7+a2
a4        linenr    k10, .6, 3, .1
a4        poscil    a4, k6, ifunc
a5        randi     k10, 16
a6        linseg    -.03, .07, .03, .03, 0, 3-.1, 0
a6        =         a4+a5+a6+1.
a1        oscili    a1, (a8+a2)*a6, ifunc
a7        =         (a2*k8)+k2
a3        linseg    0, .07, .1, .03, 1., 3-.18, 1, .02, .1, .06, 0
a3        =         a3*(k9*k3)
a3        oscili    a3, a7*a6, ifunc

aout      =         (a1+a3)*kgate

          xout      aout

          endop

          instr     1

iampmidi  =         15000*p5/127
ifreq     =         cpsmidinn(p4)

klfo      lfo       6, .5, 5

a1        CHOWSoprano iampmidi, ifreq+klfo, 1

          outs      a1/32768, a1/32768

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 9 1 1 0 1 2 3 2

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
