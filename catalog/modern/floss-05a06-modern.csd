<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05a06-modern.csd: A Straight Fade and a Curved Fade
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example by Iain McCurdy

gSine@global:i = ftgen(0, 0, 2^12, 10, 1)  // a sine wave

instr 1                                    // line envelope
  Env:a = line:a(1, p3, 0)
  Sig:a = poscil:a(Env, 500, gSine)
  outall Sig * 0.85
endin

instr 2                                    // expon envelope
  Env:a = expon:a(1, p3, 0.0001)
  Sig:a = poscil:a(Env, 500, gSine)
  outall Sig * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 2  // line envelope
i 2 2 1  // expon envelope
e
</CsScore>
</CsoundSynthesizer>
