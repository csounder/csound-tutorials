<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2821a-modern.csd: From Alto Sax to Violin, Second Version
// Richard Karpen. From The Csound Book, chapter 28. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2821                                   // cross-synthesis: control over amplitude and pitch
  time:k = line(0, p3, 1.15)
  interp:k = line(0, p3, 1)
  pvbufread time, "violin.pvx"
  outall(pvinterp(time, 0.5, "altosax.pvx", 1, cpspch(8.03)/cpspch(8.00), line:k(2, p3, 1),
                  expon:k(1, p3, 4), interp, interp) * 0.8)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 2821  0     10
</CsScore>
</CsoundSynthesizer>
