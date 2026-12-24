<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-two-instruments-connected.csd: One Instrument Bends Another
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          connect   "bender", "bendout", "guitar", "bendin"

          instr     bender

kbend     line      p4, p3, p5
          outletk   "bendout", kbend
          endin

          instr     guitar

kbend     inletk    "bendin"
kpch      =         2^(kbend/12)
asig      oscili    .4, 440*kpch, 1
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1

i "guitar" 0 5  8.00
i "bender" 3 .2 -12  12
i "bender" 4 .1 -17  40
e
</CsScore>
</CsoundSynthesizer>
