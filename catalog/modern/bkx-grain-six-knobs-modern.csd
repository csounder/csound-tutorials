<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-grain-six-knobs-modern.csd: Grains with Six Knobs
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab3@global:i = ftgen(3, 0, 4097, 20, 2, 1)

// turn default MIDI routing off

// route note events on channel 1 to instr 1

// Define MIDI controllers

instr 1
  icps:i = cpsmidinn(p4)
  amp:i = 1 * p5 / 127
  vol:k init 0.5          // controller 21, 0 to 1
  kcps:k init 50.5        // controller 22, 1 to 100
  dens:k init 500.005     // controller 23, .01 to 1000
  ampoff:k init 0.205     // controller 24, .01 to .4
  ptchoff:k init 5000.01  // controller 25, .01 to 10000
  gdur:k init 0.5005      // controller 26, .001 to 1

  a1:a = grain(amp, icps + kcps, dens, ampoff, ptchoff, gdur, 1, 3, 0.1)

  a2:a = linenr:a(a1 * vol, 0.01, 2, 0.01)
  outs a2 * 0.078, a2 * 0.078
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
