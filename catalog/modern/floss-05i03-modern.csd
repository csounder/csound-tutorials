<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05i03-modern.csd: A Voice in Slow Motion
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// store the sample "fox.wav" in a function table (buffer)
gfil@global:i = ftgen(0, 0, 0, 1, "fox.wav", 0, 0, 1)

// general values for the pvstanal opcode
gamp@global:i = 1             // amplitude scaling
gpitch@global:i = 1           // pitch scaling
gdet@global:i = 0             // onset detection
gwrap@global:i = 0            // no loop reading
gskip@global:i = 0            // start at the beginning
gfftsiz@global:i = 1024       // fft size
govlp@global:i = gfftsiz / 8  // overlap size
gthresh@global:i = 0          // threshold

instr 1
  fsig:f = pvstanal:f(p4, gamp, gpitch, gfil, gdet, gwrap, gskip, gfftsiz, govlp, gthresh)
  aout:a = pvsynth(fsig)
  outall aout
endin

instr 2
  speed:k = randi:k(2, 2, 2)  // speed randomly between -2 and 2
  kpitch:k = randi:k(p4, 2, 2) // pitch between 2 octaves lower or higher
  fsig:f = pvstanal:f(speed, 1, octave(kpitch), gfil)
  aout:a = pvsynth(fsig)
  env:a = linen:a(aout, 0.003, p3, 0.1)
  outall aout
endin
</CsInstruments>
<CsScore>
// speed
i 1 0 3  1
i . + 10 .33
i . + 2  3
s
i 2 0  10 0  // random scratching without ...
i . 11 10 2  // ... and with pitch changes
</CsScore>
</CsoundSynthesizer>
