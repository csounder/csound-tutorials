<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-backwards-live-modern.csd: Live Sound, Backwards
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

dur:i = 5
samps:i = round(dur * sr / ksmps) * ksmps
gifn@global:i = ftgen(0, 0, -samps, 2, 0)

instr 1
  pos:k init 0
  sig:a = diskin2:a("fox.wav", 1, 0, 1)  // the recording that goes in
  tablew sig, a(pos), gifn
  pos += ksmps
  pos = pos == ftlen(gifn) ? 0 : pos
endin

instr 2
  pos:k init ftlen(gifn)
  sig:a = table:a(a(pos), gifn)
  pos -= ksmps
  pos = pos == 0 ? ftlen(gifn) : pos
  outall sig * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 20
i 2 0 20
e
</CsScore>
</CsoundSynthesizer>
