<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-cookfilter-modern.csd: Low-Pass Above, High-Pass Below
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1        // lowpass (+)Signal, highpass (-)Signal (Unusual distortion)

  levl:i = p4  // Output level
  freq:i = p5  // Crossover frequency in Hz

  ain:a = soundin("marimba.aif")

  flt1:a = butterlp(ain, freq)
  flt2:a = butterhp(ain, freq)

  pos:a = limit:a(flt1, 0, 1)
  neg:a = limit:a(flt2, -1, 0)

  mix:a = pos + neg

  outall mix * levl

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Freq(Hz)
i 1 0.00 1.47 1.00 1000
e
</CsScore>
</CsoundSynthesizer>
