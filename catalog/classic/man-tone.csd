<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-tone.csd: Tone
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

asig      diskin2   "beats.wav", 1
          outs      asig*.85, asig*.85
          endin

          instr     2

kton      line      10000, p3, 0  ; all the way down to 0 Hz
asig      diskin2   "beats.wav", 1
asig      tone      asig, kton    ; half-power point at 500 Hz
          outs      asig*.85, asig*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 2
i 2 2 2

e
</CsScore>
</CsoundSynthesizer>
