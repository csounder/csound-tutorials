<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-streams-modern.csd: Streams of Grains
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 8, 0, 512, 1, 512, 0)
Tab3@global:i = ftgen(3, 0, 1024, -7, 1000, 1024, 1000)
Tab4@global:i = ftgen(4, 0, 1024, -7, 0, 100, 400, 100, 1000, 200, 600, 500, 700, 124, 200)
Tab5@global:i = ftgen(5, 0, 1024, -7, 200, 1024, 200)
Tab6@global:i = ftgen(6, 0, 1024, -7, 0, 224, 30000, 200, 25000, 500, 25000, 100, 0)

instr 1

  p2 = p2 + p9
  amp:a = oscil:a(1, 1 / p3, p4)
  dens:a = oscil:a(1, 1 / p3, p5)
  lofr:a = oscil:a(1, 1 / p3, p6)
  hifr:a = oscil:a(1, 1 / p3, p7)
  wind:a = oscil:a(amp, dens, p8)
  afr:a = randi:a(hifr, dens)
  stream:a = oscil:a(wind, lofr + afr, 1)

  gsig@global:a = stream / p10
  outall gsig / 32768
endin

instr 2

  wet:a = reverb(gsig, p4)
  outall (wet / p5) / 32768
endin
</CsInstruments>
<CsScore>
//               revtime   revlevel
i 2 0 10 2 2
//                    fampenv   fdens     flofr     fhifr     fwindow   offset    norm
i 1 0 8 6 3 4 5 2 0    6
i 1 0 8 . . . . . .002 .
e
</CsScore>
</CsoundSynthesizer>
