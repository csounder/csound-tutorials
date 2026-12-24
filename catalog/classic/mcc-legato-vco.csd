<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-legato-vco.csd: A Legato Synth in Two Instruments
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; instrument will be triggered by keyboard widget
          instr     1999                          ; the end
          event_i   "e", 0, 8
          endin

          instr     1
icps      =         cpsmidinn(p4)
gkcps     =         icps                          ; set global variable for oscillator frequency to MIDI freq.
; coexisting notes are piled up so that the lasat note played will dictate the value of gkcps

; only turn instr 2 on for the first note of a legato phrase
          if active:i(p1) == 1 then
          turnon    2
          endif

          endin

          instr     2
kport     =         0.05 * linseg:k(0, 0.001, 1)  ; change 0.05 for longer or shorter portamento times
kcps      portk     gkcps, kport
a1        vco2      0.2, kcps
a1        *=        linsegr:a(0, 0.01, 1, 0.01, 0)
          outs      a1*3.6, a1*3.6

; when all MIDI notes (instr 1) have been released, turn this instrument off
          if active:k(1) == 0 then
          turnoff
          endif

          endin
</CsInstruments>
<CsScore>
i 1999 0 8  ; stops after 8 seconds
; causes Csound to run for about 7000 years...

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
