<CsoundSynthesizer>
<CsOptions>
-odac -Fmidi401.mid
</CsOptions>
<CsInstruments>
// 403-modern.csd: Simple Optimized MIDI
// Paris Smaragdis. From The Csound Book, chapter 4. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)

massign(1, 403)
instr 403                                    // simple optimized MIDI
  wheel:k = midictrl(1)
  ratio:k = 127 / wheel                      // the two divisions fused into one
  sig:a = oscil(0.3, 440 * ratio, Sine)
  outall(sig)
endin
</CsInstruments>
<CsScore>
f0 16   // wait for the MIDI file to finish
</CsScore>
</CsoundSynthesizer>
