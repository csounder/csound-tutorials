<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-statevar.csd: State Variable Filter
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kenv      linseg    0, 0.1, 1, p3-0.2, 1, 0.1, 0  ; declick envelope
asig      buzz      .6*kenv, 100, 100, 1
kf        expseg    100, p3/2, 5000, p3/2, 1000   ; envelope for filter cutoff
ahp, alp, abp, abr statevar  asig, kf, 4
          outs      alp*.88, ahp*.88              ; lowpass left, highpass right

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1  ; sine wave

i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
