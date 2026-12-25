<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-chowning-wow.csd: Chowning's Swelling Spectrum
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; chowning.o

; THIS INSTRUMENT IMPLEMENTS SIMPLE FREQUENCY MODULATION TO PRODUCE

; TIME-VARYING SPECTRA.

; THE SPECIFIC VALUES AND INSTRUMENT DESIGN COME FROM JOHN M. CHOWNING'S ARTICLE

; "THE SYNTHESIS OF COMPLEX AUDIO SPECTRA BY MEANS OF FREQUENCY MODULATION"

          opcode    CHOWNwown, a, kki

gitemp1   ftgen     0, 0, 513, 7, 0, 100, 1, 392, .9, 20, 0
gitemp2   ftgen     0, 0, 513, 7, 0, 100, 1, 412, 1

kamp, knote, ifunc xin

kgate     linenr    kamp, 0, 2, .01

k1        randi     5, 10                       ; 5,100 =BUZZY
k2        linseg    1, 5, 10
i1        =         1/5                         ; ONE CYCLE PER DURATION OF NOTE
i2        =         1 * 440                     ; CALCULATES DEVIATION FOR INDEX 1
i3        =         (10-1) * (440*.5)+11        ; CALCULATES DEVIATION FOR INDEX 2

ampcar    poscil    1, i1, gitemp1              ; AMPLITUDE ENVELOPE FOR THE CARRIER
ampmod    poscil    i3+k2, i1, gitemp2          ; AMPLITUDE ENVELOPE FOR THE MODULATOR
amod      poscil    ampmod+i2+k1, knote, ifunc  ; MODULATING OSCILLATOR ALSO K1+P6
k3        linseg    440, 5, 440*.9
asig      poscil    ampcar, k3+amod, ifunc      ; CARRIER OSCILLATOR
k1        linseg    1, 5*.9, 1, 5*.1, 1*.1
          xout      asig *k1*kgate

          endop

          instr     1
iamp      =         12000*p5/127

ifreq     =         cpsmidinn(p4)

a1        CHOWNwown iamp, ifreq, 1

          outs      a1/36818, a1/36818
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
