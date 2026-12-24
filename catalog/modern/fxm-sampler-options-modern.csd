<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-sampler-options-modern.csd: A Sampler with All the Options
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab31@global:i = ftgen(31, 0, 262144, 1, "basmba.aif", 0, 0, 0)
Tab19@global:i = ftgen(19, 0, 65537, 19, .5, .5, 270, .5)
Tab8@global:i = ftgen(8, 0, 513, 7, 1, 512, 1)
Tab7@global:i = ftgen(7, 0, 513, 7, 0, 256, 1, 256, 0)

// smpl-3.orc
// sampler storing a sound file in a table [GEN01] / mono
// reading samples from the table / normalized between 0 and 1
// amplitude envelope with POSCIL3 + cosine in-out
// this sampler will start the file again, if it reaches the end of the table
// so beware of long notes or high transposition factors
// p1 = instrument number
// p2 = action time [sec]
// p3 = duration [sec]
// p4 = max amplitude [linear, >0.0-1000.0 or dB, <= 0.0]
// p5 = transposition factor [1=same frequency as the file]
// p6 = sound file [GEN01] (tbn_96.aif)
// p7 = starting point in file [sec, 0.0]
// p8 = amp envelope [GEN, straight line (8)]
// p9 = duration of the local attack/decay time [sec, 0.01]
// compulsory GEN functions :
// f19 sigmoid rise/decay

instr 1                            // -------------------------------------------------------------

  dur:i = p3
  durosc:i = 1 / dur
  amp:i = (ampdbfs(p4))
  file:i = p6                      // must be a GEN01
  xpf:i = p5 * (sr / ftlen(file))  // to match the SI of the table with transposition

  skip:i = p7                      // in secs
  filesize:i = nsamp(file)         // size of the sound file (samples)
  filedur:i = filesize / sr        // duration of the sound file
  iphs:i = skip / filedur          // convert iskip to phase (0-1)

  aenv:i = p8                      // global amplitude envelope
  ixin:i = (p9 > dur / 2 ? dur / 2 : p9) // local envelope
  ixout:i = (p9 > dur / 2 ? dur / 2 : p9)

  xmode:i = 1                      // index between 0 and 1
  xoff:i = 0                       // index offset
  iwrap:i = 0                      // do not wrap around if the end of the table is reached

  sigfun:i = 19                    // sigmoid function

  // local envelope (for the grain)
  k1:k = linen:k(1, ixin, dur, ixout)
  k2:k = tablei:k(k1, sigfun, xmode, xoff, iwrap)

  // global envelope
  k3:k = poscil:k(amp, durosc, aenv)

  // file reading
  a1:a = poscil3:a(1.0, xpf, file, iphs)
  sound:a = a1 * k2 * k3

  outc sound

endin
</CsInstruments>
<CsScore>
// sound file

// envelope for the local rise/decay

// straight line

// triangle line

//             iamp   if0 ifile iskip iaenv iwin
i 1 0 1 0.0 1.0 31 0.0 8 0.01
s 2
i 1 0 1 0.0 0.5 31 0.0 8 0.01
s 2
i 1 0 1 0.0 0.1 31 0.0 8 0.01
s 2
i 1 0 1 0.0 2.0 31 0.0 8 0.01
s 2
i 1 0 1 0.0 3.0 31 0.0 7 0.01  // triangle aenv
s 2
i 1 0 1 0.0 3.0 31 0.0 8 0.5
s 2
i 1 0 1 0.0 1.0 31 0.0 8 0.01
s 2
i 1 0 1 -1.0 1.0 31 0.1 8 0.01  // start after 0.1 secs
s 2
i 1 0 1 -1.0 1.0 31 0.5 8 0.01  // start after 0.5 secs
s 2
i 1 0 1 -1.0 -1.0 31 1.0 8 0.01  // backwards
e
</CsScore>
</CsoundSynthesizer>
