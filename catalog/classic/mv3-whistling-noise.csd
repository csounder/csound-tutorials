<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-whistling-noise.csd: Noise that Sings
; Unknown author. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1999     ; the end
          event_i   "e", 0, 30
          endin

          instr     1        ; single moving band pass filtered noize / pitchbend, crontroler 74 = band width

iamp      =         3.05*p5/127
kcps      =         cpsmidinn(p4)
krnd      rspline   0, 1, 1, 8
a1        rand      iamp
kenv      expsegr   10, 1, 3, 1, 0.001

kbw       init      4.85827  ; controller 10, 1 to 50
af1       butterbp  a1, kcps, kbw
          outs      af1*(kenv*krnd), af1*(kenv*(1-krnd))
          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
f 1 4192 10 0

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
</CsScore>
</CsoundSynthesizer>
