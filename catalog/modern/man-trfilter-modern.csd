<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-trfilter-modern.csd: Filter the Partials
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

gifn@global:i = ftgen(2, 0, -22050, 5, 1, 1000, 1, 4000, 0.000001, 17050, 0.000001) // low-pass filter curve of 22050 points

instr 1

  kam:k = line:k(1, p3, p4)
  ain:a = diskin2:a("beats.wav", 1, 0, 1)
  fs1:f, fsi2:f pvsifd ain, 2048, 512, 1                  // ifd analysis
  fst:f = partials(fs1, fsi2, 0.003, 1, 3, 500)           // partial tracking
  fscl:f = trfilter(fst, kam, gifn)                       // filtering using function table 2
  aout:a = tradsyn(fscl, 1, 1, 500, 1)                    // resynthesis
  outs aout, aout

endin
</CsInstruments>
<CsScore>
i 1 0 4 1
i 1 5 4 0  // reduce filter effect
e
</CsScore>
</CsoundSynthesizer>
