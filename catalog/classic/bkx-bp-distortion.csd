<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-bp-distortion.csd: Bohlen-Pierce: Distortion and Reverb
; Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

gaRevL    init      0
gaRevR    init      0

gaDis     init      0

; Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gipierce  ftgen     22, 0, 32, -2, 13, 3, 261.625565, 60, 1/1, 4825/4434, 5794/4893, 8989/6976, 11146/7949, 3691/2419, \
                      16310/9823, 1646/911, 7257/3691, 8680/4057, 19573/8407, 21451/8467, 25504/9251, 3/1

          turnon    19
          turnon    20
          instr     1999      ; the end
          event_i   "e", 0, 12
          endin

          instr     pierce

kvol      init      0.787402  ; controller 1, 0 to 1
; kvol  port  kvol, .1

kdis      init      0.944882  ; controller 21, 0 to 1

kcut      init      2.51181   ; controller 22, 1 to 4
; kcut  port  kcut, .06

kpan      init      0.503937  ; controller 23, 0 to 1
; kpan  port  kpan, .1

kjit      init      1.5748    ; controller 24, 0 to 5
; kjit   port  kjit, .1

kndx      init      6.31496   ; controller 25, 1 to 16
; kndx  port  kndx, .1

krvb      init      0.708661  ; controller 26, 0 to 1

katk      init      0.001     ; controller 27, .001 to 1
krel      init      0.853543  ; controller 28, .1 to 3

iamp      =         .5*p5/127
ifrq      cpstuni   p4, gipierce

kgate     madsr     i(katk), .2, .8, i(krel)

kjit1     jitter    kjit, .2, 22
kjit2     jitter    kjit, .3, 33

asig1     foscil    iamp*kgate, ifrq+kjit1, 1, 2, kndx+2, 1
asig2     foscil    iamp*kgate, ifrq+kjit2, 1, 2, kndx+4, 1
asig3     foscil    iamp*kgate, ifrq, 1, 1, kndx+3, 1

asig      =         (asig1 + asig2 + asig3) * kvol

asig      butlp     asig, ifrq*kcut*kgate

aLeft, aRight pan2      asig, kpan

          outs      aLeft*.63, aRight*.63

gaDis     =         gaDis + asig*kdis

gaRevL    =         gaRevL + aLeft*krvb
gaRevR    =         gaRevR + aRight*krvb

          endin

          instr     19
kpre      init      2
kpost     init      .125
kshap1    init      .14
kshap2    init      -.27
ar        distort1  gaDis, kpre, kpost, kshap1, kshap2, 1
ar        clip      ar, 0, .5
          outs      ar*.63, ar*.63
          clear     gaDis
          endin

          instr     20
          denorm    gaRevL, gaRevR
aL, aR    reverbsc  gaRevL, gaRevR, 0.850, 12000, sr, 0.5, 1
          outs      aL*.63, aR*.63
          clear     gaRevL, gaRevR
          endin
</CsInstruments>
<CsScore>
i 1999 0 12  ; stops after 12 seconds
f 1 0 8192 10 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i "pierce" 0   0.66 48 100
i "pierce" 0.6 0.66 55 80
i "pierce" 1.2 0.66 60 90
i "pierce" 1.8 0.66 63 85
i "pierce" 2.4 0.66 67 95
i "pierce" 3   0.66 72 110
i "pierce" 3.6 0.66 70 90
i "pierce" 4.2 1.32 67 80
i "pierce" 5.4 3    48 85
i "pierce" 5.4 3    60 85
i "pierce" 5.4 3    63 85
i "pierce" 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
