<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-zucco-wgpluck.csd: Waveguide String
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.10.2_wgpluck.csd

gk1       init      .5                       ; kpick, .1 to 2

gk2       init      1                        ; iplk(point-plucked), 0.1 to 1

gk3       init      10                       ; damping, 1 to 100

gk4       init      1000                     ; Filter, 1 to 10000
; settings init

          instr     1
ifrq      =         cpsmidinn(p4)            ; controllo midi
iamp      =         12000*p5/127
kenv      linsegr   1, .1, 1, .3, .5, .2, 0  ; inviluppo d'ampiezza
axcite    oscil     1, 1, 1                  ; segnale eccitatore
apluck    wgpluck   ifrq, iamp, gk1, i(gk2), i(gk3), i(gk4), axcite
          outs      ((apluck)*kenv)/32768, ((apluck)*kenv)/32768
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
