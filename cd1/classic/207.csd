<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 207.csd: Every Note Tuned to the One before It
; Bill Alves. From The Csound Book, CD-ROM chapter 1. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giref1    init      440
giref2    init      440
giref3    init      440

          instr     207               ; VOICE 1
          if        p7 == 0 igoto suc
giref1    =         p7                ; IF p7 IS NOT 0, IT IS THE NEW 1/1
ifreq     =         giref1*p5/p6      ; CALCULATE THE FREQUENCY
          igoto     cont              ; GO ON TO THE REST OF THE INSTRUMENT
suc:
ifreq     =         giref1*p5/p6      ; IF p7 IS 0, USE THE LAST REFERENCE
cont:
giref1    =         ifreq             ; AND SET IT TO THE CURRENT FREQUENCY
kenv      linseg    0, .02, p4, p3-.04, p4*.6, .02, 0
asig      vco2      kenv, ifreq, 12
asig      butterlp  asig, ifreq*5
          outall    asig
          endin

          instr     2072               ; VOICE 2
          if        p7 == 0 igoto suc
giref2    =         p7                ; IF p7 IS NOT 0, IT IS THE NEW 1/1
ifreq     =         giref2*p5/p6      ; CALCULATE THE FREQUENCY
          igoto     cont              ; GO ON TO THE REST OF THE INSTRUMENT
suc:
ifreq     =         giref2*p5/p6      ; IF p7 IS 0, USE THE LAST REFERENCE
cont:
giref2    =         ifreq             ; AND SET IT TO THE CURRENT FREQUENCY
kenv      linseg    0, .02, p4, p3-.04, p4*.6, .02, 0
asig      vco2      kenv, ifreq, 12
asig      butterlp  asig, ifreq*5
          outall    asig
          endin

          instr     2073               ; VOICE 3
          if        p7 == 0 igoto suc
giref3    =         p7                ; IF p7 IS NOT 0, IT IS THE NEW 1/1
ifreq     =         giref3*p5/p6      ; CALCULATE THE FREQUENCY
          igoto     cont              ; GO ON TO THE REST OF THE INSTRUMENT
suc:
ifreq     =         giref3*p5/p6      ; IF p7 IS 0, USE THE LAST REFERENCE
cont:
giref3    =         ifreq             ; AND SET IT TO THE CURRENT FREQUENCY
kenv      linseg    0, .02, p4, p3-.04, p4*.6, .02, 0
asig      vco2      kenv, ifreq, 12
asig      butterlp  asig, ifreq*5
          outall    asig
          endin
</CsInstruments>
<CsScore>
; THE FIRST TWO MEASURES OF LOU HARRISON'S SIMFONY IN FREE STYLE
; ins  strt  dur   amp  num  den  ref
i 207  0     0.6   .25  1    1    396
i 207  0.6   0.06  .25  10   9    0
i 207  0.66  0.06  .25  9    8    0
i 207  0.72  1.08  .25  8    9    0
i 207  1.8   0.6   .25  9    8    0
i 207  2.4   0.6   .25  8    7    0
i 207  3     3     .25  7    6    0
; ins   strt  dur   amp  num  den  ref
i 2072  3.6   0.6   .25  6    5    396
i 2072  4.2   0.06  .25  10   9    0
i 2072  4.26  0.06  .25  9    8    0
i 2072  4.32  1.08  .25  8    9    0
i 2072  5.4   0.6   .25  9    8    0
i 2072  6     0.6   .25  8    7    0
; ins   strt  dur  amp  num  den  ref
i 2073  4.2   1.2  .25  1    1    110
i 2073  5.4   1.2  .25  6    5    0
</CsScore>
</CsoundSynthesizer>
