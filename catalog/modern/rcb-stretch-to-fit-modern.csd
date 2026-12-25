<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-stretch-to-fit-modern.csd: Stretch a Sound to Fit
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  file:i = p8                               // name of audio file to be processed
  len:i = filelen(file)                     // duration of file in seconds

  istrch:i = (p4=0 ? p5 : p5 / len)         // time-stretching factor
  read:i = 1 / istrch                       // inverse of pitch-shifting factor
  transp:i = istrch * p6                    // pitch-shifting factor
  loop:i = p7                               // sample playback mode (with/without loop)

  ifft:i = 512                              // fft size
  hop:i = ifft * 0.2                        // hop size
  winsize:i = ifft * 2                      // analysis window size
  wintype:i = 0                             // window type (hamming)
  nbins:i = (ifft / 2) + 1

  sig:a, sig2:a diskin file, read, 0, loop  // play audio file
  fsrc:f = pvsanal(sig, ifft, hop, winsize, wintype) // phase-vocoding analyis of signal

  astrch:a = pvsadsyn(fsrc, nbins, transp)  // pitch-shifted resynthesis
  env:k = linen:k(1, 0.002, p3, 0.008)      // declick envelope
  aout:a = astrch * env

  outs aout, aout

endin
</CsInstruments>
<CsScore>
// p4 determines the meaning of p5 (istrch)

// 0 = a time compression/expansion factor

// 1 = total duration in seconds of resynthesized signal

// p5 time-stretching factor, according to p4

// p6 pitch-shifting factor

// p7 sample playback mode

// 0 = without loop

// 1 = with loop

// p8 name of audio file to be processed

// p1 p2 p3 p4 p5 p6 p7 p8

i 1 0 6 0 1 .5 0 "hamlet-stereo.aif"

e
</CsScore>
</CsoundSynthesizer>
