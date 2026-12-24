<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05a04-modern.csd: Up and Down
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example by Iain McCurdy

gSine@global:i = ftgen(0, 0, 2^12, 10, 1)        // a sine wave

instr 1
  Env:a = linseg:a(0, p3 * 0.5, 1, p3 * 0.5, 0)  // rising then falling envelope
  Sig:a = poscil:a(Env, 500, gSine)
  outall Sig * 0.85
endin
</CsInstruments>
<CsScore>
// 3 notes of different durations are played
i 1 0 1
i 1 2 0.1
i 1 3 5
e
</CsScore>
</CsoundSynthesizer>
