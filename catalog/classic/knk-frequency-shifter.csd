<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-frequency-shifter.csd: Frequency Shifter
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    freqShift, a, ak
ain, kfreq xin

; Phase quadrature output derived from input signal.
areal, aimag hilbert   ain
; Sine table for quadrature oscillator.
; iSineTable ftgen 0, 0, 16384, 10, 1
; Quadrature oscillator.
asin      oscili    1, kfreq
acos      oscili    1, kfreq, -1, .25
; Use a trigonometric identity.
; See the references for further details.
amod1     =         areal * acos
amod2     =         aimag * asin
; Both sum and difference frequencies can be
; output at once.
; aupshift corresponds to the sum frequencies.
aupshift  =         (amod1 + amod2) * 0.7
; adownshift corresponds to the difference frequencies.
adownshift =         (amod1 - amod2) * 0.7
; Notice that the adding of the two together is
; identical to the output of ring modulation.
          xout      aupshift
          endop

          instr     1
kshift    init      80  ; Shift (Hz), -800 to 800
ain       diskin2   "sing.wav", 1, 0, 1
asig      freqShift ain, kshift
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
