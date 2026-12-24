<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-lphasor-modern.csd: A Pointer for Loops
// Jonathan Murphy. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 262144, 1, "beats.wav", 0, 4, 1)

// Example by Jonathan Murphy Dec 2006

instr 1

  ifn:i = 1       // table number
  len:i = nsamp(ifn) // return actual number of samples in table
  trns:i = 1      // no transposition
  lps:i = 0       // loop starts at index 0
  lpe:i = len     // ends at value returned by nsamp above
  imode:i = 3     // loop forwards & backwards
  strt:i = 10000  // commence playback at index 10000 samples
  // lphasor provides index into f1
  lphs:a = lphasor(trns, lps, lpe, imode, strt)
  atab:a = tablei:a(lphs, ifn)
  // amplify signal
  atab = atab * 10000

  outall atab / 11703

endin
</CsInstruments>
<CsScore>
i 1 0 30
e
</CsScore>
</CsoundSynthesizer>
