<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2821-modern.csd: From Alto Sax to Violin
// Richard Karpen. From The Csound Book, chapter 28. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2821                                   // cross-synthesis: control over amplitude and pitch
  time:k = line(0, p3, 1)
  interp:k = line(0, p3, 1)
  pvbufread time, "violin.pvx"
  outall(pvinterp(time, 0.5, "altosax.pvx", 1, cpspch(8.00)/cpspch(8.03), line:k(1, p3, 2),
                  expon:k(2, p3, 3), interp, interp) * 0.44)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 2821  0     6
</CsScore>
</CsoundSynthesizer>
