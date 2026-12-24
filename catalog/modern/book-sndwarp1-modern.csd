<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-sndwarp1-modern.csd: Stretch Without a New Pitch
// Richard Karpen. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab71@global:i = ftgen(71, 0, 65536, -1, "speech1.aiff", 0, 4, 0)  // soundfile
Tab81@global:i = ftgen(81, 0, 512, 20, 1)  // Hamming Window

instr 01
  amp:i = p4       // amplitude scaling of samp
  atim:i = p5      // starting time factor
  btim:i = p6      // ending time factor
  apch:i = p7      // starting pitch factor
  bpch:i = p8      // ending pitch factor
  wsize:i = p9     // window size in samps
  randw:i = p10    // rand window size bw (in samps)
  overlap:i = p11  // dens of overlapping windows
  fn1:i = 71       // ftable sound
  fn2:i = 81       // ftable window
  beg:i = 0        // where to start reading ftable
  timemode:i = 0   // MAKE atimewarp SCALING FACTOR
  timewarp:a = line:a(atim, p3, btim) // time scaling
  resample:a = line:a(apch, p3, bpch) // pitch scaling
  a1:a sndwarp amp, timewarp, resample, fn1, beg, wsize, randw, overlap, fn2, timemode
  outall a1
endin
</CsInstruments>
<CsScore>
// p4 AMPLITUDE SCALING OF SAMP
// p5 STARTING TIME FACTOR
// p6 ENDING TIME FACTOR
// p7 STARTING PITCH FACTOR
// p8 ENDING PITCH FACTOR
// p9 WINDOW SIZE IN SAMPS
// p10    RAND WINDOW SIZE BW (IN SAMPS)
// p11    DENS OF OVERLAPPING WINDOWS

i 1 0 4 1 1 1 1 1 2000 200 10
</CsScore>
</CsoundSynthesizer>
