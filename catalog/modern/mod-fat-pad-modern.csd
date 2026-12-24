<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-fat-pad-modern.csd: A Fat Pad
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 1024, 7, 0, 2, 1, 1022, 0)

gDelL@global:a init 
gDelR@global:a init 

gRvbL@global:a init 
gRvbR@global:a init 

alwayson "Reverb"
alwayson "Delay"
instr 1999  // the end
  event_i "e", 0, 37
endin

instr 6
  note:i = cpspch(p4)
  amp:k = linen:k(0.2, 0.1, p3, 0.1)
  a1:a = oscil:a(10000, note - 0.5, 2)
  a2:a = oscil:a(10000, note + 0.5, 2)
  a3:a = oscil:a(10000, note / 2, 2)
  freq:k = line:k(4000, 4.1, 100)
  fil:a = butterlp((a1 + a2 + a3), freq)
  fil2:a = butterbp(fil, freq, 50)

  Sig:a = amp * (5 * fil2 + fil)

  aL:a, aR:a pan2 Sig * 0.9, 0.5

  gDelL += aL * 0.35
  gDelR += aR * 0.35
  gRvbL += aL * 0.12
  gRvbR += aR * 0.12
  outs aL / 55539, aR / 55539
endin

instr Delay
  denorm gDelL, gDelR
  DelL:a = multitap(gDelL, 0.75, 0.95, 0.75 * 3, 0.70, 0.75 * 5, 0.43, 0.75 * 7, 0.15)
  DelR:a = multitap(gDelR, 0.75 * 2, 0.83, 0.75 * 4, 0.57, 0.75 * 6, 0.31, 0.75 * 8, 0.05)
  outs DelL / 55539, DelR / 55539
  clear gDelL, gDelR
endin

instr Reverb
  denorm gRvbL, gRvbR
  aL:a, aR:a reverbsc gRvbL, gRvbR, 0.94, 12000
  outs aL / 55539, aR / 55539
  clear gRvbL, gRvbR
endin
</CsInstruments>
<CsScore>
i 1999 0 37  // stops after 37 seconds
i 6 0   4   7.00
i 6 0   4   6.00
i 6 4   4   7.00
i 6 4   4   6.00
i 6 3   1.5 7.08
i 6 3   1.5 8.00
i 6 3   1.5 8.03
i 6 4.5 1.5 7.10
i 6 4.5 1.5 8.02
i 6 4.5 1.5 8.05
i 6 6   2   8.00
i 6 6   3   8.04
i 6 6   3   8.07
</CsScore>
</CsoundSynthesizer>
