<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-pluck-cubic-modern.csd: A String with Cubic Interpolation
// Victor Lazzarini. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// extended KS model
// using cubic interpolation
// instead of allpass filter
instr 1999  // the end
  event_i "e", 0, 30
endin

instr 1
  // amplitude
  amp:i = p4
  // frequency
  ifo:i = p5
  // decay rate
  dec:i = p6
  // pluck position
  pos:i = p7 * 0.5
  // pickup position
  // (0 is bridge, no delay between taps)
  ipk:i = (1 - p8) * 0.5
  // delay adjusted by 1/2 sample LP delay
  del:i = 1 / ifo - 1 / (2 * sr)
  // decay shortening
  iG:i = pow(10, -dec / (20 * ifo))
  iA:i = cos(3.1415927 * ifo / sr)
  ig:i = iG / iA

  // excitation signal
  // unlike line, linseg holds the last value
  exc:a = linseg:a(0, del * pos, amp, del * (0.5 - pos), 0, del * (0.5 - pos), -amp, pos * del, 0)

  // maximum delay T=1/20
  adp:a delayr 1 / 20
  // delay feedback output
  aks:a = deltap3(del)
  // pickup forward wave
  pk1:a = deltap3(ipk * del)
  // pickup backward wave
  pk2:a = deltap3((1 - ipk) * del)
  // delay feedback with LP filter
  delayw exc + ig * (aks + delay1(aks)) * 0.5
  // tidy up note envelope
  sig:a = linenr:a((pk1 + pk2) * 0.5, 0, 0.1, 0.01)
  outall sig
endin

ii:i = 0
while ii <= 48 do
schedule(1, ii / 8, 2, 0.5, cpsmidinn(36 + ii), 12, 0.001, 0.1)
ii += 3
od
event_i("e", 0, ii / 8 + 2)
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
