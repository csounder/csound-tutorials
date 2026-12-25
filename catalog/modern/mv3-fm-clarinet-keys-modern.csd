<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-fm-clarinet-keys-modern.csd: FM Clarinet for the Keyboard
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab100@global:i = ftgen(100, 0, 128, 7, 0, 128, 1)

instr 1  // FM square synth
  cps:i = cpsmidinn(p4)
  amp:i = 10000 * p5 / 127
  iscale:i = amp / 2000
  attk:i = 0.1
  keg:k = expseg:k(0.001, attk, 1, 0.1, 0.6, 0.2, 0.9, 0.3, 0.6, 1, 0.001, 999, 0.001)
  keg = linenr:k(amp * keg, attk, 0.5, 0.25)
  meg:k = expseg:k(0.001, attk, iscale, 0.3, 0.9, 0.1, 0.6, 1, 0.001, 999, 0.001)
  sig:a = foscil(keg, cps, 1, 2.002, meg, 1)
  outall sig / 32768
endin
</CsInstruments>
<CsScore>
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
