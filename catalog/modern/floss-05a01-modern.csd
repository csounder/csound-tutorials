<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05a01-modern.csd: The First Envelope
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example by Iain McCurdy

gSine@global:i = ftgen(0, 0, 2^12, 10, 1)  // a sine wave

instr 1
  Env:a = line:a(0.5, 2, 0)                // amplitude envelope
  Sig:a = poscil:a(Env, 500, gSine)        // audio oscillator
  outall Sig                               // audio sent to output
endin
</CsInstruments>
<CsScore>
i 1 0 2  // instrument 1 plays a note for 2 seconds
e
</CsScore>
</CsoundSynthesizer>
