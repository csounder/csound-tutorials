<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-voice-crossed-modern.csd: One Voice Speaks, Another Colors It
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1
  amp1:i = 1
  amp2:i = 0
  ifmod:i = 1
  k1:k = line:k(0, p3, 2)
  k2:k = line:k(0, p3, 5)
  pvbufread k2, "hamlet.pvc"
  a1:a = pvcross(k1, 1, "perotin.pvc", amp1, amp2)
  outs a1, a1
endin
</CsInstruments>
<CsScore>
i 1 0 2.047

i 1 3 1.982

e
</CsScore>
</CsoundSynthesizer>
