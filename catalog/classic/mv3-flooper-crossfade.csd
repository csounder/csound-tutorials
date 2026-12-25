<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-flooper-crossfade.csd: Four Loops Dissolve
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Esempio Cap.8.5_flooper2(crossfading)

          turnon    2               ; reverb sempre attivo
gasig1    init      0               ; inizializzo la variabile globale
gasig2    init      0
          instr     1999            ; the end
          event_i   "e", 0, 39
          endin

          instr     1

kpitch1   randomi   .5, 10, .1      ; variazioni random pitch
kpitch2   randomi   .5, 10, 1.2
kpitch3   randomi   .5, 10, .3
kpitch4   randomi   .5, 10, 1.4

gkstart1  randomh   .01, 2, .1      ; punto d'inizio lettura
gkstart2  randomh   .01, 2, .2
gkstart3  randomh   .01, 2, .3
gkstart4  randomh   .01, 2, .4

gkend1    randomh   2.1, 5, .5      ; punto finale lettura
gkend2    randomh   2.1, 5, .6
gkend3    randomh   2.1, 5, .7
gkend4    randomh   2.1, 5, .8

; imode : 0 forward, 1 backward, 2 back-and-forth
imode     =         rnd(2)          ; punto finale lettura

; asig flooper2 kamp, kpitch, kloopstart, kloopend, kcrossfade, ifn
ain1      flooper2  1, kpitch1, gkstart1, gkend1, .0005, 10, 0, imode
ain2      flooper2  1, kpitch2, gkstart2, gkend2, .0005, 11, 0, imode
ain3      flooper2  1, kpitch3, gkstart3, gkend3, .0005, 12, 0, imode
ain4      flooper2  1, kpitch4, gkstart4, gkend4, .0005, 13, 0, imode

; tecnica di dissolvenza incrociata

kx        randomi   0, 1, .5
ky        randomi   0, 1, 2

k1        =         (1-kx)*(1-ky)
k2        =         kx*(1-ky)

aout      =         ain1*k1 + ain2*k2 + ain3*k1 + ain4*k2 ; uscita globale

; moog filtro
kcf       randomi   100, 12000, 5
kres      randomi   .1, .9, 1

afilt     moogladder aout, kcf, kres

; autopan
kpan      randi     1, 1, -1

aL, aR    pan2      afilt, kpan

          outs      aL, aR

          vincr     gasig1, aL      ; invia il segnale al riverbero
          vincr     gasig2, aR

          endin

          instr     2               ; reverb

aL, aR    reverbsc  gasig1, gasig2, .9, 12000, sr, 0.5, 1
          outs      aL, aR
          clear     gasig1, gasig2  ; azzera la memoria per evitare accumulo

          endin
</CsInstruments>
<CsScore>
i 1999 0 39  ; stops after 39 seconds
f 10 0 0 1 "loop1.wav" 0 0 0
f 11 0 0 1 "loop2.wav" 0 0 0
f 12 0 0 1 "loop3.wav" 0 0 0
f 13 0 0 1 "loop4.wav" 0 0 0

i 1 0 36
</CsScore>
</CsoundSynthesizer>
