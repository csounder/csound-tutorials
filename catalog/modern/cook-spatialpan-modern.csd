<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-spatialpan-modern.csd: Three Bands on Three Orbits
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 19, 1, .5, 0, .5)  // Sine from 0 to 1

instr 1                                  // Spatial Panning inspired by Red Sound's Federation BPM FX Pro

  levl:i = p4                            // Output level
  cut1:i = p5                            // Low/Mid crossover frequency
  cut2:i = p6                            // Mid/High crossover frequency
  rate1:i = p7                           // Low rate
  rate2:i = p8                           // Mid rate
  rate3:i = p9                           // High rate
  phse1:i = p10 / 360                    // Low phase
  phse2:i = p11 / 360                    // Mid phase
  phse3:i = p12 / 360                    // High phase
  imode:i = p13                          // Mode: 1=Normal 2=Mid/High inverted

  ain:a = soundin("dl_break1.aif")

  pan1:a = oscili:a(1, rate1, 1, phse1)  // LFO1
  apan2:a = oscili:a(1, rate2, 1, phse2) // LFO2
  pan3:a = oscili:a(1, rate3, 1, phse3)  // LFO3
  pan1 = sqrt(pan1)                      // L pan1
  apan2 = sqrt(apan2)                    // L pan2
  pan3 = sqrt(pan3)                      // L pan3
  pan4:a = sqrt(1 - pan1)                // R pan1
  pan5:a = sqrt(1 - apan2)               // R pan2
  pan6:a = sqrt(1 - pan3)                // R pan3
  alo:a = tone(ain, cut1)                // Low frequency signal
  atm:a = tone(ain, cut2)                // Not used (low + mid)
  amd:a = atone(atm, cut1)               // Mid frequency signal
  ahi:a = atone(ain, cut2)               // High frequency signal
  if imode == 2 goto invert              // Select normal or inverse phase
  mix1:a = alo * pan1 + amd * apan2 + ahi * pan3 // L panning - normal
  goto normal
invert:
  mix1 = alo * pan1 - amd * apan2 - ahi * pan3 // L panning - inverted
normal:
  mix2:a = alo * pan4 + amd * pan5 + ahi * pan6 // R panning
  outs1 mix1 * levl                      // L level and output
  outs2 mix2 * levl                      // R level and output

endin
</CsInstruments>
<CsScore>
// Mode: 1=Normal 2=Invert          Low   Mid   High  Low   Mid   High
//  Strt Leng Levl LoFrq HiFrq Rate Rate Rate Phase Phase Phase Mode
i 1 0.00 1.47 1.00 250   2500  0.68 0.68 0.68 0     120   240   2
e
</CsScore>
</CsoundSynthesizer>
