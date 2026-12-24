<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05a07-modern.csd: How Close to Zero?
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example by Iain McCurdy

gSine@global:i = ftgen(0, 0, 2^12, 10, 1)  // a sine wave

instr 1                                    // expon envelope
  EndVal:i = p4                            // variable 'iEndVal' retrieved from score
  Env:a = expon:a(1, p3, EndVal)
  Sig:a = poscil:a(Env, 500, gSine)
  outall Sig * 0.85
endin
</CsInstruments>
<CsScore>
//p1 p2 p3 p4
i 1  0  1  0.001
i 1  1  1  0.000001
i 1  2  1  0.000000000000001
e
</CsScore>
</CsoundSynthesizer>
