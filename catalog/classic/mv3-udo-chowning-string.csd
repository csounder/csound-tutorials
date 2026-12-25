<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-chowning-string.csd: Chowning's String as an Opcode
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    CHOWString, a, kki

kamp, knote, ifunc xin
iveloc    =         1*p5/127

kgate     linenr    1, 0, .2, .01
ifc       =         cpspch(5.00)
ifm1      =         ifc
ifm2      =         ifc*3
ifm3      =         ifc*4
indx1     =         7.5/log(ifc)    ; RANGE FROM CA 2 TO 1
indx2     =         15/sqrt(ifc)    ; RANGE FROM CA 2.6 TO .5
indx3     =         1.25/sqrt(ifc)  ; RANGE FROM CA .2 TO .038
kvib      init      0
          timout    0, .75, transient

kvbctl    linen     1, .5, 2-.75, .1
krnd      randi     .0075, 15       ; RANDOM DEVIATION IN VIB WIDTH
kvib      poscil    kvbctl*.03+krnd, 5.5*kvbctl, ifunc

transient:
          timout    .2, 2, resume

ktrans    linseg    1, .2, 0, 1, 0  ; TRANSIENT ENVELOPE
anoise    randi     ktrans, .2*ifc  ; NOISE...
attack    poscil    anoise, knote, ifunc

resume:

amod1     poscil    ifm1*(indx1+ktrans), knote, ifunc
amod2     poscil    ifm2*(indx2+ktrans), knote*3, ifunc
amod3     poscil    ifm3*(indx3+ktrans), knote*4, ifunc
asig      poscil    kamp, (amod1+amod2+amod3)*(1+kvib), ifunc
asig      linen     asig+attack, .2, 2, .2

          xout      asig *kgate
          endop

          instr     1

iampmidi  =         10000*p5/127
ifreq     =         cpsmidinn(p4)

a1        CHOWString iampmidi, ifreq, 1

          outs      a1/148945, a1/148945

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1 1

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
