<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-drc-pluck-bass-modern.csd: Dr.C: Plucked FM Bass
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

gEcho@global:a init 0

instr 1
  Freq:i = cpsmidinn(p4)
  Amp:i = 0.6

  CarEnv:k = expsegr(1, 0.001, 1, 0.2, 0.0001)
  ModEnv:k = expsegr(1, 0.0005, 0.3, 0.08, 0.01, 0.3, 0.0001)
  ModIndex:k = ModEnv * 8
  aFM:a = foscili(CarEnv * Amp, Freq, 1, 2.01, ModIndex, 1)
  Fat:a = butterlp(aFM, Freq * 6)

  gEcho += Fat * 0.4
  outs Fat * 0.51, Fat * 0.51
endin

instr 99
  DelL:a = vdelay3(gEcho, 280, 1000)
  DelR:a = vdelay3(gEcho, 420, 1000)
  FbL:a = vdelay3(DelR * 0.38, 280, 1000)
  FbR:a = vdelay3(DelL * 0.4, 420, 1000)
  EchoL:a = gEcho * 0.6 + (DelL + FbL) * 0.6
  EchoR:a = gEcho * 0.6 + (DelR + FbR) * 0.6
  outs EchoL * 0.51, EchoR * 0.51
  clear gEcho
endin
</CsInstruments>
<CsScore>
i 99 0 10

i 1 0 1.5 36
i 1 1 1.5 43
i 1 2 1.5 48
i 1 3 2   36

e
</CsScore>
</CsoundSynthesizer>
