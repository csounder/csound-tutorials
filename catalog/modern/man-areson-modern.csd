<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-areson-modern.csd: Areson
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                    // unfiltered noise

  sig:a = rand:a(0.5)      // white noise signal.
  outs sig * 0.77, sig * 0.77
endin

instr 2                    // filtered noise

  kcf:k init 1000
  kbw:k init 100
  sig:a = rand:a(0.5)
  fil:a = areson(sig, kcf, kbw)
  fil = balance(fil, sig)  // afil = very loud
  outs fil * 0.77, fil * 0.77
endin
</CsInstruments>
<CsScore>
i 1 0 2
i 2 2 2
e
</CsScore>
</CsoundSynthesizer>
