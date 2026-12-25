<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-echo-at-random-pitch.csd: Each Key Starts Its Own Echoes
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.4.8_midi_delay

gifn      ftgen     1, 0, 1024, 10, 1

          instr     1

giamp     =         .2*p5/127
gifreq    =         cpsmidinn(p4)
idur      =         2   ; durata di ogni evento

; random pitch (positivo e negativo tra -10 e 10)
idevpitch1 =         gifreq+birnd(10)
idevpitch2 =         gifreq+birnd(10)
idevpitch3 =         gifreq+birnd(10)
idevpitch4 =         gifreq+birnd(10)
idevpitch5 =         gifreq+birnd(10)
idevpitch6 =         gifreq+birnd(10)
idevpitch7 =         gifreq+birnd(10)

; random delay (range tra 0 e 1)
idelay1   =         0
idelay2   =         rnd(1)
idelay3   =         rnd(1)
idelay4   =         rnd(1)
idelay5   =         rnd(1)
idelay6   =         rnd(1)
idelay7   =         rnd(1)
idelay8   =         rnd(1)

instrument =         2  ; controlla strumento 2

; quattro istanze di "instr 2" con trasposizioni e ritardi
          event_i   "i", instrument, idelay1, idur, giamp, gifreq
          event_i   "i", instrument, idelay2, idur, giamp, idevpitch1
          event_i   "i", instrument, idelay3, idur, giamp, idevpitch2
          event_i   "i", instrument, idelay4, idur, giamp, idevpitch3
          event_i   "i", instrument, idelay5, idur, giamp, idevpitch4
          event_i   "i", instrument, idelay6, idur, giamp, idevpitch5
          event_i   "i", instrument, idelay7, idur, giamp, idevpitch6
          event_i   "i", instrument, idelay8, idur, giamp, idevpitch7

          endin

          instr     2   ; corda pizzicata

a1        pluck     p4, p5, i(gifreq), 0, 1
irel      =         2
kenv      mxadsr    0.01, .8, .4, 1
          outs      (a1*kenv)*2.5, (a1*kenv)*2.5

          endin
</CsInstruments>
<CsScore>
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
