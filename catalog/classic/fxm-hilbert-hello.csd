<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-hilbert-hello.csd: Hello, Up and Down
; Sean Costello. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

idur      =         p3
ibegshift =         p4                          ; initial amount of frequency shift - can be positive or negative
iendshift =         p5                          ; final amount of frequency shift - can be positive or negative

kfreq     linseg    ibegshift, idur, iendshift  ; A simple envelope for determining the amount of frequency shift.

ain       soundin   "sp_hellorcb.aif"           ; Use the sound of your choice.

areal, aimag hilbert   ain                      ; Phase quadrature output derived from input signal.

asin      oscili    1, kfreq, 1                 ; Quadrature oscillator.
acos      oscili    1, kfreq, 1, .25

amod1     =         areal * acos                ; Trigonometric identity - see references for further details.
amod2     =         aimag * asin

; Both sum and difference frequencies can be output at once.
aupshift  =         (amod1 + amod2) * 0.7       ; aupshift corresponds to the sum frequencies, while
adownshift =         (amod1 - amod2) * 0.7      ; adownshift corresponds to the difference frequencies.
; Notice that the adding of the two together is identical
          outs      aupshift, aupshift          ; to the output of ring modulation.

          endin
</CsInstruments>
<CsScore>
; a simple score
f 1 0 16384 10 1  ; sine table for quadrature oscillator
i 1 0 20 0 400  ; starting with no shift, ending with all
; frequencies shifted up by 200 Hz.
i 1 21 20 0 -400  ; starting with no shift, ending with all
; frequencies shifted up by 200 Hz.
e
</CsScore>
</CsoundSynthesizer>
