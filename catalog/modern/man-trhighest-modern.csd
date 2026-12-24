<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-trhighest-modern.csd: The Highest Partial
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

instr 1

  ain:a = diskin2:a("fox.wav", 1)
  fs1:f, fsi2:f pvsifd ain, 2048, 512, 1       // ifd analysis
  fst:f = partials(fs1, fsi2, 0.1, 1, 3, 500)  // partial tracking
  fhi:f, kfr:k, kamp:k trhighest fst, 1        // highest freq-track
  aout:a = tradsyn(fhi, 1, 1, 1, 1)            // resynthesis of highest frequency
  outs (aout * 40) * 2.1, (aout * 40) * 2.1    // compensate energy loss

endin
</CsInstruments>
<CsScore>
i 1 0 3

e
</CsScore>
</CsoundSynthesizer>
