<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-fm-voice-keys-modern.csd: Sing with fmvoice
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1
  cps:i = cpsmidinn(p4)
  amp:k init 0.144    // controller 16, 0 to .2
  vowel:k init 49.5   // controller 17, 0 to 99
  tilt:k init 49.5    // controller 18, 0 to 99
  vibamt:k init 49.5  // controller 19, 0 to 99
  vibrat:k init 49.5  // controller 71, 0 to 99
  sig:a = fmvoice(amp, cps, vowel, tilt, vibamt, vibrat, 1, 1, 1, 1, 1)
  mgate:k = linsegr:k(0, 0.01, 1, 0.25, 0)
  outall (sig * mgate) * 24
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
