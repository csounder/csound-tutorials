<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-thing-modern.csd: Thing
// Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1, .9)

// p3 = duration
// p4 = start amplitude
// p5 = end amplitude
// p6 = frequency

instr 1
  env:k = line:k(p4, p3, p5)
  anoise:a = randi:a(env, 500)
  center:a = oscili:a(anoise, p6, 1)
  outall center
endin
</CsInstruments>
<CsScore>
// thing.sco

i 1 0 3 .885 .443 50
f 0 3.5
s
i 1 0 3 .885 .443 80
f 0 3.5
s
i 1 0 3 .885 .443 100
f 0 3.5
s
i 1 0 3 .885 .443 220
e
</CsScore>
</CsoundSynthesizer>
