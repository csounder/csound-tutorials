<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-mandolin-synth-modern.csd: Mandolin Synthesizer
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 8192, 1, "mandpluk.aiff", 0, 0, 0)

// Author: Giorgio Zucco (2012)

ga1@global:a init 0

instr 1
  gsemi@global:k init -12   // Semitones, -12 to 12
  gsize@global:k init 1.35  // Size, 0.2 to 2
  gdetune@global:k init 1   // Detune, 0.8 to 1
  ggain@global:k init 0.9   // Gain, 0.9 to 1
  gfilt@global:k init 12000 // Filter, 100 to 20000
  amp:i = 1 * p5 / 127
  note:i = p4
  freq:k = cpsmidinn(note + int(gsemi))
  mand:a = mandol(amp, freq, 0.4, gdetune, ggain, gsize, 2, 60)
  filt:a = clfilt(mand, gfilt, 0, 20)
  aout:a = clip(filt, 0, 0dbfs)
  env:k = mxadsr:k(0.001, 0.8, 0.5, 0.2)
  outs (aout * env) * 0.55, (aout * env) * 0.55
  vincr ga1, aout * env

endin

instr 10                    // reverb
  trig:k init 0             // onoff
  level:k init 0.8          // Reverb level, 0 to 1
  size:k init 0.7           // Reverb size, 0.1 to 0.99
  if trig=1 then

  al:a, ar:a reverbsc ga1, ga1, size, 12000, sr, 0
  sum1:a = dcblock2(al)
  sum2:a = dcblock2(ar)
  else
  sum1 = 0
  sum2 = 0
  endif

  outs (sum1 * level) * 0.55, (sum2 * level) * 0.55
  clear ga1
endin
</CsInstruments>
<CsScore>
i 10 0 14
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
</CsScore>
</CsoundSynthesizer>
