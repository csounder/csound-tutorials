<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05b01-modern.csd: Four Laws of Panning
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example by Iain McCurdy

instr 1
  method:i = p4                            // read panning method variable from score (p4)
  // generate a source sound
  a1:a = pinkish(0.3)                      // pink noise
  a1 = reson(a1, 500, 30, 1)               // bandpass filtered
  aPan:a = lfo:a(0.5, 1, 1)                // panning controlled by an lfo
  aPan = aPan + 0.5                        // offset shifted +0.5

  if method=1 then
  // method 1
  PanL:a = aPan
  PanR:a = 1 - aPan
  endif

  if method=2 then
  // method 2
  PanL = sqrt(aPan)
  PanR = sqrt(1 - aPan)
  endif

  if method=3 then
  // method 3
  PanL = sin(aPan * 1.5707963)
  PanR = cos(aPan * 1.5707963)
  endif

  if method=4 then
  // method 3
  PanL = sin((aPan + 0.5) * 1.5707963)
  PanR = cos((aPan + 0.5) * 1.5707963)
  endif

  outs (a1 * PanL) * 30, (a1 * PanR) * 30  // audio sent to outputs
endin
</CsInstruments>
<CsScore>
// 4 notes one after the other to demonstrate 4 different methods of panning
//p1 p2 p3  p4(method)
i 1  0  4.5 1
i 1  5  4.5 2
i 1  10 4.5 3
i 1  15 4.5 4
e
</CsScore>
</CsoundSynthesizer>
