<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-pinkish.csd: Pink Noise
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; Instrument #1.
          instr     1
awhite    unirand   2.0

; Normalize to +/-1.0
awhite    =         awhite - 1.0

apink     pinkish   awhite, 1, 0, 0, 1

          outall    apink * .916
          endin
</CsInstruments>
<CsScore>
; Play Instrument #1 for one second.
i 1 0 1
e
</CsScore>
</CsoundSynthesizer>
