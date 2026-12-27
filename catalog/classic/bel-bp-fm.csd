<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bel-bp-fm.csd: Bohlen-Pierce FM, Side to Side
; Richard Boulanger. From The Csound Catalog: Dr.B's Bela Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga2       init      0
giSine    ftgen     1, 0, 16384, 10, 1
; the Bohlen-Pierce scale: 13 steps in a twelfth (3 to 1)
giPierce  ftgen     22, 0, -32, -2, 13, 3, 261.625565, 60, 1/1, 4825/4434, 5794/4893, 8989/6976, 11146/7949, \
                      3691/2419, 16310/9823, 1646/911, 7257/3691, 8680/4057, 19573/8407, 21451/8467, 25504/9251, 3/1
          instr     1
kvol      init      .7   ; Volume, 0 to 1
kdet      init      2.4  ; Detuning of the right side in Hz, 0.1 to 3
kpan      init      7.2  ; Speed of the panning, 1 to 13.3
kjit      init      .6   ; Drift in Hz, 0 to 10
kndx      init      3.4  ; Index, 1 to 6
kAtk      init      .02  ; Attack in seconds, 0.01 to 1
kRel      init      .8   ; Release in seconds, 0.5 to 2
krvb      init      .35  ; Reverb send, 0 to 1
iamp      =         p5/127*.3
ifrq      cpstuni   p4, giPierce
kgate     madsr     i(kAtk), .21, .78, i(kRel)
klfo      lfo       .5, kpan, 2
klfo      =         klfo+.5
kjit1     jitter    kjit, 12, 18
kjit2     jitter    kjit, 13, 33
asig1     foscil    iamp*kgate, ifrq+kjit1, 1, 2, kndx+2, 1
asig2     foscil    iamp*kgate, ifrq+kjit2, 1, 2, kndx+4, 1
asig3     foscil    iamp*kgate, ifrq+kdet, 1, 2, kndx+3, 1
asigL     =         (asig1+asig2)*kvol
asigR     =         (asig1+asig3)*kvol
kpl       port      sqrt(klfo), .005
kpr       port      sqrt(1-klfo), .005
aLeft     =         asigL*kpl
aRight    =         asigR*kpr
ga1       =         ga1+aLeft*krvb
ga2       =         ga2+aRight*krvb
          outs      aLeft, aRight
          endin

          instr     20
          denorm    ga1, ga2
aL, aR    reverbsc  ga1, ga2, .85, 12000, 44100, .5, 1
          outs      aL, aR
          clear     ga1, ga2
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   0.66 47 100
i 1  0.6 0.66 53 80
i 1  1.2 0.66 60 90
i 1  1.8 0.66 66 85
i 1  2.4 0.66 69 95
i 1  3   0.66 73 110
i 1  3.6 0.66 69 90
i 1  4.2 0.66 66 80
i 1  4.8 3    47 80
i 1  4.8 3    60 80
i 1  4.8 3    66 80
i 1  4.8 3    70 80
i 20 0   11
e
</CsScore>
</CsoundSynthesizer>
