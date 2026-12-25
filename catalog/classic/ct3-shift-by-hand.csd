<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-shift-by-hand.csd: A Frequency Shifter in Nine Lines
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    freqShift, a, ak

ain, kfreq xin

; Phase quadrature output derived from input signal.
areal, aimag hilbert   ain

; Sine table for quadrature oscillator.
iSineTable ftgen     0, 0, 16384, 10, 1

; Quadrature oscillator.
asin      oscili    1, kfreq, iSineTable
acos      oscili    1, kfreq, iSineTable, .25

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

; asig1, asig2 ins
asig      soundin   "808loopMono.wav"
asig2     soundin   "808loopMono.wav"
kpitch    line      -100, p3, 600
aout      freqShift asig, kpitch

          outs      aout, aout

          endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
