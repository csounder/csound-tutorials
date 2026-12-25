<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// orc-morphing-sampler-modern.csd: Morphing Sampler
// Giorgio Zucco. From The Csound Catalog: Orchestras That Waited for a Score. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 4096, -7, 0, 1024, 1, 2048, .6, 1024, 0)
Tab100@global:i = ftgen(100, 0, 0, 1, "sing.wav", 0, 0, 1)
Tab101@global:i = ftgen(101, 0, 0, 1, "celloop1.wav", 0, 0, 1)

gsig1@global:a init 0
gsig2@global:a init 0

instr 1

  func1:i = 100
  func2:i = 101
  env:i = 2

  a2:a = poscil:a(ampdb(p4), 1 / p3, env)
  sn1:a loscil3 a2, p5 / 127, func1, 1
  sn2:a loscil3 a2, p5 / 127, func2, 1

  fftsize:i = 1024
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1            // von-Hann window

  fftin1:f = pvsanal(sn1, fftsize, overlap, winsize, winshape)
  fftin2:f = pvsanal(sn2, fftsize, overlap, winsize, winshape)

  freq:k = linseg:k(0, p3 / 2, 1, p3 / 2, 0)
  amp:k = linseg:k(0, p3 / 2, 1, p3 / 2, 0)

  fmorph:f = pvsmorph(fftin1, fftin2, amp, freq)

  aout:a = pvsynth(fmorph)  // resynthesis

  aclip:a = clip(aout, 0, ampdb(90))

  ipan:i = random:i(0, 1)
  aL:a, aR:a pan2 aclip, ipan

  outs aL / 10240, aR / 10240

  vincr gsig1, aL
  vincr gsig2, aR

endin

instr 2                     // reverb

  aL:a, aR:a reverbsc gsig1, gsig2, 0.8, 12000, sr, 0.5, 1

  outs aL / 10240, aR / 10240

  clear gsig1
  clear gsig2

endin
</CsInstruments>
<CsScore>
// score written for this library
i 1 0  6  82 127
i 1 4  6  82 95.25
i 1 8  6  82 152.4
i 1 12 6  82 127
i 2 0  24
e
</CsScore>
</CsoundSynthesizer>
