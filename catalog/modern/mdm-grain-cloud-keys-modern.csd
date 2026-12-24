<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-grain-cloud-keys-modern.csd: Grain Cloud, Five Knobs
// Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab3@global:i = ftgen(3, 0, 4097, 20, 2, 1)

instr 100
  icps:i = cpsmidinn(p4)
  amp:i = 10000 * p5 / 127
  vol:k init 0.866142     // controller 7, 0 to 1
  kcps:k init 0           // controller 73, 0 to 10000
  dens:k init 7.88394     // controller 72, .01 to 1000
  ampoff:k init 19842.5   // controller 74, .01 to 20000
  ptchoff:k init 9921.26  // controller 71, .01 to 10000
  gdur:k init 0.49152     // controller 5, .001 to .6
  a1:a = grain(amp, icps + kcps, dens, ampoff, ptchoff, gdur, 1, 3, 0.1)
  a2:a = linenr:a(a1 * vol, 0.01, 2, 0.01)
  outall a2 / 86232
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 100 0   0.66 48 100
i 100 0.6 0.66 55 80
i 100 1.2 0.66 60 90
i 100 1.8 0.66 63 85
i 100 2.4 0.66 67 95
i 100 3   0.66 72 110
i 100 3.6 0.66 70 90
i 100 4.2 1.32 67 80
i 100 5.4 3    48 85
i 100 5.4 3    60 85
i 100 5.4 3    63 85
i 100 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
