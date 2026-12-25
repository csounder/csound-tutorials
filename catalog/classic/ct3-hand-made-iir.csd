<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-hand-made-iir.csd: A Resonant Filter in Two Lines
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
          setksmps  1
ia        =         1.02
iw        =         (2000/(sr/2))*(3.14159)
ainput    rand      .0305
aprev1    init      0
aprev2    init      0
; y[n] = x[n]+b1*y[n-1]+b2*y[n-2]
aoutput   =         ainput+((2/ia)*cos(iw))*aprev1-((1/ia)^2)*aprev2
aprev2    =         aprev1
aprev1    =         aoutput
          outall    aoutput
          endin
</CsInstruments>
<CsScore>
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
