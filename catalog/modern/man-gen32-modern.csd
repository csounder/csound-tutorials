<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-gen32-modern.csd: Resampled Waveforms
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

tmp:i = ftgen(1, 0, 16384, 7, 1, 16384, -1)               // sawtooth
tmp = ftgen(2, 0, 8192, 10, 1)                            // sine
tmp = ftgen(5, 0, 4096, -32, -2, 1.5, 1.0, 0.25, 1, 2, 0.5, 0, 1, 3, -0.25, 0.5) // mix tables
tmp = ftgen(6, 0, 16384, 20, 3, 1)                        // window
// generate band-limited waveforms
note:i = 0
loop0:
cps:i = 440 * exp(log(2) * (note - 69) / 12)              // one table for
numh:i = sr / (2 * cps)                                   // each MIDI note number
ift:i = int(note + 256.5)
tmp = ftgen(ift, 0, 4096, -30, 5, 1, numh)
note = note + 1
if (note < 127.5) igoto loop0

instr 1

  cps:k = expon:k(20, p3, 16000)
  kft:k = int(256.5 + 69 + 12 * log(cps / 440) / log(2))
  kft = (kft > 383 ? 383 : kft)
  a1:a = phasor:a(cps)
  a1 = tableikt:a(a1, kft, 1, 0, 1)
  outs (a1 * 0.5) * 0.81, (a1 * 0.5) * 0.81
endin

instr 2

  cps:k = expon:k(20, p3, 16000)
  kft:k = int(256.5 + 69 + 12 * log(cps / 440) / log(2))
  kft = (kft > 383 ? 383 : kft)
  gdur:k = limit:k(10 / cps, 0.1, 1)
  a1:a = grain2(cps, 0.02, gdur, 30, kft, 6, -0.5)
  outs (a1 * 0.08) * 0.81, (a1 * 0.08) * 0.81

endin
</CsInstruments>
<CsScore>
t 0 60

i 1 0  10
i 2 12 10
e
</CsScore>
</CsoundSynthesizer>
