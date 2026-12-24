<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-switch-four-modern.csd: Four Instruments in One
// Gabriel Maldonado. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)  // SINE TABLE
Tab2@global:i = ftgen(2, 0, 2048, 10, 1, .5, .4, .2, 0, 0, 1)  // INSTR1 WAVEFORM
Tab5@global:i = ftgen(5, 0, 2048, 21, 1)  // RAND TABLE
Tab10@global:i = ftgen(10, 0, 2049, 5, .001, 2, 1, 126, .2)  // FM MOD ENVELOPE
Tab11@global:i = ftgen(11, 0, 2049, 7, .05, 20, 1, 108, .05)  // AM CLIP ENVELOPE

// Gabriel Maldonado
// "four in one" example of using MIDIC7 as a switch for several instruments
// Controller 7 - switch timbres
// Controller 72 - scale parameter1
// Controller 73 - scale parameter2
instr 1
  cps:i = cpsmidinn(p4)
  amp:i = 0.4 * p5 / 127

  // /////////////////////////////////////////////////////////////////////
  jump:i = 2                            // controller 21, 0 to 4
  // 1=instr1
  // 2=instr2
  // 3=instr3
  // 4=instr4
  // //////////////////////////////////////////////////////////////////////
  ctr1:k init 0.5                       // controller 22, 0 to 1
  ctr2:k init 0.5                       // controller 23, 0 to 1
  // //////////////////////////////////////////////////////////////////////
  if jump > 1 goto two                  // IMIDIC7 dependent jump
  // instrument 1 (simple oscillator plus amp envelope)
  kmp:k = linenr:k(amp, 0.01, 1, 0.03)  // ampenv
  a1:a = oscili:a(kmp, cps, 2)          // audio oscillator
  goto out
two:
  if jump > 2 goto three
  // instrument 2 (FM synthesis)
  ctr1 init 32
  ctr2 init 32
  kmp = linenr:k(amp, 0.04, 0.2, 0.03)  // ampenv
  ndx:k = oscil1i(0, 30, 0.6, 10)       // mod index control
  a1 = foscili(kmp, cps, 1, ctr1 * 8, ndx * ctr2, 1)
  goto out
three:
  if jump > 3 goto four
  // instrument 3 (ring modulation )
  kmp = linenr:k(amp, 0.04, 0.2, 0.03)  // ampenv
  ctr1 init 32
  ctr2 init 32
  am1:a = oscili:a(kmp, cps, 1)         // carrier
  am2:a = oscili:a(cps, cps * ctr2 * 2, 1) // modulator
  a1 = am1 * 4 + (ctr1 * am1 * am2 * 0.5) // ring modulation
  a1 = clip(a1, 2, amp)                 // clip modulation
  goto out
four:
  // instrument 4 (karplus-strong synthesis)
  kmp = linenr:k(amp, 0, 0.2, 0.03)     // ampenv
  a1 = pluck(kmp, cps, 10000, 5, 1)
out:
  outall a1 * 0.8
endin
</CsInstruments>
<CsScore>
// Use of imidic7 for switching several instruments

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
