<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-sampler-strings.csd: The Simplest Sampler
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.8.2_sample player

          instr     1

ifrq      =         cpsmidinn(p4)  ; attiva controllo midi
a1, a2    diskin2   "strings.wav", ifrq/127
aenv      linsegr   0.0, 0.0015, 1.0, p3, 1.0, 0.002, 0.0
          outs      (a1*aenv)*.41, (a2*aenv)*.41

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
