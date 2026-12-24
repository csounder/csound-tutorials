<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mit-r-modern.csd: Snapping Impulses
// Kopyc. From The Csound Catalog: MIT, students of Barry Vercoe. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, 10, 1)

// experiment with snapping impulses through resonating filters

gmaxamp@global:i = 13

instr 1
  env:k = linseg:k(0, 0.1, 1, 0.1, 0, (p3 - 0.2), 0)
  imp:a = rand:a(env)

  // k1            rand      200
  // aimp          randh     1, k1

  res1:a = reson(imp, 100, 50, 1)
  res2:a = reson(imp, 356, 50, 1)
  res3:a = reson(imp, 1020, 100, 1)
  res4:a = reson(imp, 4063, 100, 1)

  dry:a = (res1 + res2 + res3 + res4) * gmaxamp / 4
  // arevb         reverb    adry, 0.5
  // arev          =         arevb / 2.3
  // display   arev, p3

  // asig          =         (adry * 0.6) + (arev * 0.4)
  sig:a = dry
  outs sig, sig
endin
</CsInstruments>
<CsScore>
i 1 0 2
i 1 1 2
e
</CsScore>
</CsoundSynthesizer>
