<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-mutator-modern.csd: After the Mutronics Mutator
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, -5, 20, 8192, 10000)  // Exponential convertor
Tab2@global:i = ftgen(2, 0, 8193, 9, 1, 1, 180)  // Sine
Tab3@global:i = ftgen(3, 0, 8193, 7, 0, 4096, 1, 4096, 0)  // Triangle
Tab4@global:i = ftgen(4, 0, 1025, 7, 1, 512, 1, 0, 0, 512, 0)  // Square
Tab5@global:i = ftgen(5, 0, 8193, 7, 0, 8192, 1)  // Ramp up
Tab6@global:i = ftgen(6, 0, 8193, 10, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // Fast and slow sines

instr 1                                     // Virtual Mutronics Mutator. (sans VCAs)

  igain:i = p4                              // Gain: >1=Overdrive
  freq:i = p5                               // Manual cutoff frequency (0 to 1)
  depth:i = p6 / 2                          // LFO depth
  rate1:i = p7                              // L LFO rate
  rate2:i = p8                              // R LFO rate
  phase:i = p9 / 360                        // R LFO phase
  wave:i = p10                              // LFO waveform
  rez:i = p11                               // Resonance

  ain:a = soundin("hamlet.aif")

  ain = ain * igain                         // Gain/Overdrive
  lfo1:k = oscili:k(depth, rate1, wave)     // l LFO
  lfo2:k = oscili:k(depth, rate2, wave, phase) // r LFO
  lfo1 = lfo1 + depth                       // Make unipolar
  lfo2 = lfo2 + depth                       // Make unipolar
  freq1:k = table:k(lfo1 + freq, 1, 1)      // L lin/exp convertor
  freq2:k = table:k(lfo2 + freq, 1, 1)      // R lin/exp convertor
  vcfl:a = moogvcf(ain, freq1, rez, 32768)  // l VCF
  vcfr:a = moogvcf(ain, freq2, rez, 32768)  // r VCF
  outs1 vcfl                                // L Output
  outs2 vcfr                                // R Output

endin
</CsInstruments>
<CsScore>
// Freq/Depth=0<1, PhseR=0<360 degrees
// LFOs
//  Strt Leng Gain Freq Depth RateL RateR PhseR Waves Rez(0<1)
i 1 0.00 1.47 1.25 0.25 0.75  0.36  0.36  180   3     0.75
e
</CsScore>
</CsoundSynthesizer>
