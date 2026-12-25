<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// orc-syncloop-modern.csd: Synchronous Grain Loop
// Giorgio Zucco. From The Csound Catalog: Orchestras That Waited for a Score. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 4096, -20, 2)
Tab100@global:i = ftgen(100, 0, 0, 1, "fox.wav", 0, 0, 1)

gsig1@global:a init 0
gsig2@global:a init 0

ghanning@global:i = ftgen(0, 0, 8192, -20, 2) // Hanning

instr 1              // syncloop

  env:i = 2

  freq:k = p6        // density grain (1 a 100)
  kpitch:k = p5      // grain pitch(negative =backwards)
  grsize:k = p7      // grain size

  fun1:i = 100       // file audio in tabella
  fun2:i = ghanning  // inviluppo grano
  olaps:i = 10       // numero di sovrapposizioni

  kstart:k = p8
  end:k = p9

  amp:k = poscil:k(ampdb(p4), 1 / p3, env)

  ips:i = 1 / olaps
  istr:i = random:i(-0.5, 0.5)

  aout:a = syncloop(amp, freq, kpitch, grsize, ips * istr, kstart, end, fun1, fun2, olaps)

  aclip:a = clip(aout, 0, ampdb(90))

  ipan:i = random:i(0, 1)
  aL:a, aR:a pan2 aclip, ipan

  outs aL / 15604, aR / 15604

  vincr gsig1, aL
  vincr gsig2, aR

endin

instr 2              // reverb

  aL:a, aR:a reverbsc gsig1, gsig2, 0.8, 12000, sr, 0.5, 1

  outs aL / 15604, aR / 15604

  clear gsig1
  clear gsig2

endin
</CsInstruments>
<CsScore>
// score written for this library
i 1 0  5  80 1   20 0.08 0   0.5
i 1 3  5  80 0.7 40 0.06 0.4 0.9
i 1 6  5  80 1.5 12 0.12 0.8 1.2
i 1 9  5  80 -1  60 0.05 0.2 1.4
i 1 12 5  80 0.5 25 0.1  1   1.5
i 1 15 5  80 2   80 0.03 0   2
i 2 0  24
e
</CsScore>
</CsoundSynthesizer>
