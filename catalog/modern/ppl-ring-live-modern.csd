<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ppl-ring-live-modern.csd: Ring Modulation in Three Lines
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1999                               // the end
  event_i "e", 0, 36
endin

instr Live_RM

  Mic:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  Sine:a = poscil:a(1, 400)
  aRM:a = Mic * Sine
  outs aRM, aRM

endin

schedule "Live_RM", 0, 999
</CsInstruments>
<CsScore>
i 1999 0 36  // stops after 36 seconds
</CsScore>
</CsoundSynthesizer>
