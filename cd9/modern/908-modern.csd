<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 908-modern.csd: A Noise Synth
// Matt Ingalls. From The Csound Book, CD-ROM chapter 9. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i     = ftgen(1, 0, 8192, 10, 1)  // sine wave
Triangle@global:i = ftgen(2, 0, 512, 5, .01, 256, 1, 256, .01)  // triangle
Square@global:i   = ftgen(3, 0, 512, 10, 1, 0, .9, 0, .8, 0, .7, 0, .6, 0, .5, 0, .4, 0, .3, 0, .2, 0, .1)  // square
Noise@global:i    = ftgen(4, 0, 512, 21, 1, 1)  // noise
Saw1@global:i     = ftgen(5, 0, 512, 7, -1, 500, 1, 12, -1)  // sawtooth 1
Saw2@global:i     = ftgen(6, 0, 512, 10, 1, .95, .9, .85, .8, .75, .7, .65, .6, .55, .5, .45, .4, .35, .3, .25, .2, .15, .1, .05)  // sawtooth 2
Buzz1@global:i    = ftgen(7, 0, 512, 10, 1, 1, 1, 1, 1)  // buzz 1
Buzz2@global:i    = ftgen(8, 0, 512, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)  // buzz 2

instr 908                                                 // the sliders of the original are envelopes here
  pit:k = linseg:k(0.2, 4, 0.85, 4, 0.4, 4, 0.95, p3 - 12, 0.1) // pitch slider
  fac:k = linseg:k(0.3, p3 * 0.5, 0.9, p3 * 0.5, 0.5)     // pitch factor slider
  lfor:k = linseg:k(0.1, 6, 1, 6, 0.3, p3 - 12, 1)        // LFO pitch slider
  lfoa:k = linseg:k(0, 3, 0.5, 5, 4, p3 - 8, 0.5)         // LFO amplitude slider
  kpan:k = randh:k(0.5, 5, 0.5)
  kpan = port(kpan + 0.5, 0.05, 0.5)
  wave:k = line:k(2, p3, 8.99)                            // wave menu: tables 2 to 8
  // A "WRONG" WAY TO USE cpspch, TO GET INTERESTING RESULTS
  kpitch:k = port(cpspch(pit * 15 * fac), 0.005)
  klfo:k = oscili:k(lfoa * kpitch / 10, lfor * 20, 1)
  aphs:a = phasor:a(kpitch + klfo)
  sig:a = tablekt:a(aphs, int(wave), 1)
  sig = sig * 0.25
  revl:a = reverb(sig, 1.5)
  revr:a = reverb(sig, 2.5)
  env:k = linseg:k(0, 0.05, 1, p3 - 1.05, 1, 1, 0)
  outch 1, (revl * 0.1 + sig * (1 - kpan)) * env, 2, (revr * 0.1 + sig * kpan) * env
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 908  0     20
</CsScore>
</CsoundSynthesizer>
