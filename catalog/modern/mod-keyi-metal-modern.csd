<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-keyi-metal-modern.csd: Marbles of Memory: Metal
// Keyi Ding. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// iamp ampmidi 1; midi amp
// ipitch cpsmidi; midi pitch

gsine@global:i = ftgen(0, 0, 4096, 10, 1)      // inpulsewave
seed 0
alwayson "trigger_notes"
alwayson "spatialise"
alwayson "reverb"
instr 1999                                     // the end
  event_i "e", 0, 45
endin

instr trigger_notes
  gmixL@global:a init 0
  gmixR@global:a init 0
  gsendL@global:a init 0
  gsendR@global:a init 0
  gmixL init 0
  gmixR init 0

  rate:k = rspline:k(0.1, 6, 0.1, 5)
  trig:k = metro(rate)                         // metro trigger notes
  oct:k = rspline:k(2.3, 9.5, 0.1, 1)          // random spline curve for octave
  cps:k = cpsoct(oct)                          // convert octave to cps
  wgoct1:k = rspline:k(6, 9, 0.05, 1)          // random octave
  amp:k = rand:k(0.5)                          // random amp
  kpan:k = rspline:k(0, 1, 0.1, 0.5)           // panning
  dur:k = rspline:k(1, 10, 1, 10)
  schedkwhennamed trig, 0, 0, "wguide1_note", 0, dur, cps, wgoct1, amp, kpan
endin

instr wguide1_note
  ptr:a = line:a(0, 1 / p4, 1)                 // pointer read through
  wavlet:a = tablei:a(ptr, gsine, 1)           // waveguide excite
  plk1:a = transeg:a(1 + rnd(1), 10, -15, 1)
  dmptim:k = randomh:k(0.5, 10, 30)
  cutoff:k = expseg:k(200, p3 - i(dmptim), 20000, i(dmptim), 2000, 1, 200) // waveguide cut-off
  feedback:k = rspline:k(0.5, 0.95, 0.1, 0.8)  // waveguide feedback

  wg1:a = wguide1(wavlet, cpsoct(p5) * plk1, cutoff, feedback)
  wg1 = dcblock2(wg1)
  rel:a = linseg:a(0, p3 - i(dmptim), 1, i(dmptim), 0)
  wg1 = wg1 * rel
  gsendL = gsendL + wg1 / 0.7
  gsendR = gsendR + wg1 / 0.7
  aL:a, aR:a pan2 wg1, p7
  gmixL = gmixL + gsendL
  gmixR = gmixR + gsendR

  outs gsendL * 0.42, gsendR * 0.42
endin

instr spatialise
  dlytim1:a = rspline:a(1, 20, 0.1, 0.4)
  dlytim2:a = rspline:a(1, 20, 0.1, 0.4)
  aL:a = vdelay(gmixL, dlytim1 + 50, 100)
  aR:a = vdelay(gmixR, dlytim2 + 50, 100)
  outs aL * 0.42, aR * 0.42
  gsendL = gsendL + aL / 5
  gsendR = gsendR + aR / 5
  clear gmixL, gmixR
endin

instr reverb
  aL:a, aR:a freeverb gsendL, gsendR, 0.6, 0.5
  outs aL * 0.42, aR * 0.42
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i 1999 0 45  // stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
