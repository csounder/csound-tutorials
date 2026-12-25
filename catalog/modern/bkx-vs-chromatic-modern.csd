<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-vs-chromatic-modern.csd: Virtual Sound: One Note Plays a Scale
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, .3, .3, .2, 0, .4)

// chromscale.orc

instr 1
  amp:i = ampdb(p4)
  ipitch:i = p5                 // start pitch
  octst:i = int(p5)             // octave of start pitch
  octend:i = int(p6)            // octave of end pitch
  semist:i = frac(p5) * 100     // start pitch class
  semiend:i = frac(p6) * 100    // end pitch class
  semirng:i = (octend - octst) * 12 + (semiend - semist) + 1
  // total number of pitches to play
  dur:i = p3 / semirng          // duration for each partial event

from_there:
  frq:i = cpspch(ipitch)        // pitch to Hz conversion
  env:k = linseg:k(0, 0.01, amp, dur - 0.01, 0) // envelope
  timout 0, dur, contin         // re-init instrument every idur seconds
  ipitch = ipitch + 0.01        // and increment pitch for next event

  reinit from_there
contin:
  rireturn
  a1:a = oscili:a(env, frq, 1)  // sound synthesis
  outall a1 / 12136
endin
</CsInstruments>
<CsScore>
// chromscale.sco
// p1 p2 p3 p4 p5 p6
//ins act dur dB start end
i 1   0   3   80 8     8.07
</CsScore>
</CsoundSynthesizer>
