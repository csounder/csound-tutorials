<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-stops-itself.csd: A Note That Ends Itself
; Unknown author. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; turnoff.orc
; Initialize the global variables.

; Instrument #1.
          instr     1
k1        expon     500, p3, 2000    ; begin gliss and continue
          if k1 < 1001 kgoto contin  ; until 1001Hz detected
          turnoff                    ; then quit

contin:
a1        oscil     .854, k1, 1
          outall    a1
          endin

; turnoff.orc
</CsInstruments>
<CsScore>
; turnoff.sco
; Table #1: an ordinary sine wave.
f 1 0 32768 10 1

; Play Instrument #1 for 4 seconds.
i 1 0 2
e
; turnoff.sco
</CsScore>
</CsoundSynthesizer>
