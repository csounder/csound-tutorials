<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-note-clusters-modern.csd: Clusters of Notes
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(0, 0, 4096, 10, 1)  // a sine wave

instr 10                                   // gui
  trig:k = metro(10)
  if (trig == 1) then
  gClusterFrq@global:k init 0.5            // Cluster frequency, 0.1 to 10
  gOctMin@global:k init 9                  // Octave minimum, 4 to 14
  gOctMax@global:k init 12                 // Octave maximum, 4 to 14
  gSpread@global:k init 0.5                // Event spread, 0 to 10
  gDurMin@global:k init 1                  // Duration minimum, 0.01 to 10
  gDurMax@global:k init 3                  // Duration maximum, 0.01 to 10
  gPanSprd@global:k init 0.5               // Panning spread, 0 to 0.5
  gGainMin@global:k init 0.1               // Gain minimum, 0 to 1
  gGainMax@global:k init 0.9               // Gain maximum, 0 to 1
  gAttTim@global:k init 0                  // Attack time, 0 to 0.5
  gEvents@global:k init 3                  // Number of events, 1 to 100
  endif
endin

instr 1                                    // trigger cluster generator
  kTrigger:k = metro(gClusterFrq)
  schedkwhen kTrigger, 0, 0, 2, 0, 0.001   // trigger instr 2 for a very short time
endin

instr 2                                    // trigger events within a cluster
  seed 0                                   // random number generators seeded from system clock
  ncr:k = 1                                // counter increment
  ndx:k init 1                             // counter initial value
LABEL:                                     // point of code to leap back to
  amp:k = random:k(gGainMin, gGainMax)     // amplitude
  kstart:k init 0                          // initial start time
  oct:k = random:k(gOctMin, gOctMax)       // pitch random range
  kpan:k = random:k(0.5 - gPanSprd, 0.5 + gPanSprd) // panning random range
  dur:k = random:k(gDurMin, gDurMax)       // duration random range
  // p4    p5    p6
  event "i", 3, kstart, dur, amp, oct, kpan // trigger note event in instr 2
  kstart = random:k(0, gSpread)            // RANDOM START TIME - RANGE DEFINED BY GUI 'Spread' SLIDER VALUE
  ndx = ndx + ncr                          // INCREASE THE COUNTER (kndx) BY THE DEFINED INCREMENT AMOUNT (kncr)
  if (ndx <= gEvents) kgoto LABEL          // check if we have reached our maximum number of events in this cluster
  turnoff                                  // turnoff this instrument immediately
endin

instr 3                                    // sound producing instrument
  env:a = expseg:a(0.001, 0.005 + (p3 * i(gAttTim)), 1, (p3 * (1 - i(gAttTim))) - 0.005, 0.001) // create amplitude envelope
  sig:a = oscili:a(0.2 * env * p4, cpsoct(p5), gsine) // audio oscillator
  outs (sig * p6) * 3.2, (sig * (1 - p6)) * 3.2 // send audio to outputs
endin

instr 100                                  // init

endin
</CsInstruments>
<CsScore>
i 10  0   36  // GUI
i 100 0.1 0.01  // INIT
i 1   0   12
</CsScore>
</CsoundSynthesizer>
