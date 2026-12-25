<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-udo-chowning-vibraphone.csd: Chowning's Three Modulators
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    CHOWVibr, a, kki
kamp, kifc, ifunc xin
gitemp100 ftgen     0, 0, 128, 7, 0, 128, 1
kifm1     =         kifc
kifm2     =         kifc*3
kifm3     =         kifc*4
kindx1    =         7.5/log(kifc)        ; RANGE FROM CA 2 TO 1
kindx2    =         15/sqrt(kifc)        ; RANGE FROM CA 2.6 TO .5
kindx3    =         1.25/sqrt(kifc)      ; RANGE FROM CA .2 TO .038
kvib      init      0

          timout    0, 0.75, transient   ; DELAYS VIBRATO FOR P8 SECONDS
kvbctl    linen     1, .5, 10, .1        ; VIBRATO CONTROL ENVELOPE
krnd      randi     .0075, 15            ; RANDOM DEVIATION IN VIB WIDTH
kvib      oscili    kvbctl*.03+krnd, 5.5*kvbctl, ifunc ; VIBRATO GENERATOR

transient:
          timout    .2, 10, resume       ; EXECUTE FOR .2 SECS ONLY
ktrans    linseg    1, .2, 0, 1, 0       ; TRANSIENT ENVELOPE
anoise    randi     ktrans, .2*kifc      ; NOISE...
attack    poscil    anoise, 2000, ifunc  ; ...CENTERED AROUND 2KHZ

resume:
amod1     oscili    kifm1*(kindx1+ktrans), kifm1, ifunc
amod2     oscili    kifm2*(kindx2+ktrans), kifm2, ifunc
amod3     oscili    kifm3*(kindx3+ktrans), kifm3, ifunc
asig      oscili    kamp, (kifc+amod1+amod2+amod3)*(1+kvib), ifunc
asig      linen     asig+attack, .26, 10, .2
imax      =         1*p5/127
kgate     linenr    imax, 0, 1, .01
aout      =         asig * kgate

          xout      aout
          endop

          instr     1

iampmidi  =         10000*p5/127
ifreq     =         cpsmidinn(p4)

a1        CHOWVibr  iampmidi, ifreq, 1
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
