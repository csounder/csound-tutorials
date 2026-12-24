<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-sndwarpst-modern.csd: Sndwarp in Stereo
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 1, "kickroll.wav", 0, 0, 0)
Tab2@global:i = ftgen(2, 0, 16384, 9, 0.5, 1, 0)  // half of a sine wave

instr 1

  timewarp:k = line:k(0, p3, 1)  // length of stereo file "kickroll.wav"
  resample:k init 1              // playback at the normal speed
  beg:i = 0
  wsize:i = 4410
  randw:i = 441
  overlap:i = p4
  timemode:i = 1                 // Use the ktimewarp parameter as a "time" pointer

  aL:a, aR:a sndwarpst 0.3, timewarp, resample, 1, beg, wsize, randw, overlap, 2, timemode
  aL = dcblock(aL)               // get rid of DC offsets for left channel &
  aR = dcblock(aR)               // right channel
  outs aL * 0.77, aR * 0.77

endin
</CsInstruments>
<CsScore>
i 1 0 7 2  // different overlaps
i 1 + 7 5
i 1 + 7 15
e
</CsScore>
</CsoundSynthesizer>
