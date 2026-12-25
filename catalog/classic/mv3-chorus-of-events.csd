<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-chorus-of-events.csd: A Chorus Made of Events
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.4.7_midi_chorus

          instr     1

giamp     =         .2*p5/127
idur      =         2   ; durata di ogni evento
gifreq    =         cpsmidinn(p4)
idelay    =         0   ; attacco
instrument =         2  ; strumento da controllare

; varie istanze di "instr 2" con trasposizioni

          event_i   "i", instrument, idelay, idur, giamp, gifreq
          event_i   "i", instrument, idelay, idur, giamp, gifreq+2
          event_i   "i", instrument, idelay, idur, giamp, gifreq+4
          event_i   "i", instrument, idelay, idur, giamp, gifreq+6
          event_i   "i", instrument, idelay, idur, giamp, gifreq+8
          event_i   "i", instrument, idelay, idur, giamp, gifreq+10
          event_i   "i", instrument, idelay, idur, giamp, gifreq-2
          event_i   "i", instrument, idelay, idur, giamp, gifreq-4
          event_i   "i", instrument, idelay, idur, giamp, gifreq-6
          event_i   "i", instrument, idelay, idur, giamp, gifreq-8
          event_i   "i", instrument, idelay, idur, giamp, gifreq-10

          endin

          instr     2   ; corda pizzicata

a1        pluck     p4, p5, i(gifreq), 0, 1
irel      =         2
kenv      mxadsr    0.01, .8, .4, 1
          outs      a1*kenv, a1*kenv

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
