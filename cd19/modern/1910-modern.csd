<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1910-modern.csd: The Resonant Low-Pass Filter
// Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 19. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 32769, 10, 1)  // sine wave

// oversampling makes the filter response more reliable

instr 1                          // 24 db low-pass filter with resonance. it can self-oscillate
  // loosely based on some papers by stilson & smith (ccrma)
  aout:a init 0
  amp:i = 0.3                    // intended maximum amplitude
  freq:k = 100
  ifco:i = p4                    // keep it well below SR/4 or less
  env:k = linen:k(1, 0.05, p3, p3 - 0.25)
  res:k = env * 3.9              // resonance (0,4)
  // 4 for self-oscillation, but be careful
  kfco:k = freq + ifco * env     // filter cutoff frequency
  fcn:k = kfco / sr              // frequency normalized (0, 1/4)
  corr:k = 1 - 4 * fcn           // some empirical tuning...
  res = res / corr               // more feedback for higher frequencies
  // this is to compensate for the worse efficiency of the filter at high kfco
  // (phase resp. at kfco goes from PI/4 at ~ 0 HZ to 0 at SR/4 for a 1st order iir LPF)
  // this also makes impossible to use frequencies above SR/4
  sig:a = buzz(1, freq, sr / (2 * freq), 1) // sound source
  rez:a = sig - res * aout       // inverted feedback to the filter
  // as ph. resp. of a 4 stage LPF at kfco is 180 but at DC & SR/2 = 0
  // inverting it in the feedback loop causes the filter to emphasize kfco ("corner peaking")
  lpf:a = tone(rez, kfco)        // 4 cascaded 1st order iir LPF
  lpf = tone(lpf, kfco)
  lpf = tone(lpf, kfco)
  aout = tone(lpf, kfco)
  outall aout * amp * corr * 20  // a minimum equalisation
  // 20 is empirical, you may have to remove it for other sound sources
  // but even thus the amplitude obviously increases with kfco
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  cutoff
i 1    0     3    380
i 1    3     3    570
i 1    6     3    1067
i 1    9     3    2473
i 1    12    3    5062
i 1    15    3    7041
</CsScore>
</CsoundSynthesizer>
