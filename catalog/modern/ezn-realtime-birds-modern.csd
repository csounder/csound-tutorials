<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-realtime-birds-modern.csd: Birds on the Keyboard
// Hans Mikelson. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 128, -5, 100, 128, 5000)  // Fco
Tab3@global:i = ftgen(3, 0, 128, -7, 2000, 128, 10000)  // Amp
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// Real Time Midi Controlled Csound
// by Hans Mikelson  February 2000
// Tested with Maldonado's Csound on a 300 MHz Pentium
// I use the following one line batch file csm.bat:
// csound -+K2 -+q -b128 -+p4 -+O %1.orc %1.sco
// Called as follows for rtbirds.orc & rtbirds.sco:
// csm rtbirds

// Birdsong instrument
instr 1

  vel:i = p5                                        // Velocity
  iamp:i = tablei:i(vel, 3)                         // Convert to amplitude
  fqc1:i = cpsmidinn(p4)                            // Get the note in cps
  fqc:i = fqc1 * 4

  // Amp   Rise, Dec, AtDec
  kamp:k = linenr:k(iamp, 0.05, 0.05, 0.05)         // Declick envelope

  mstrt:i = midictrl:i(50, 0, 50)                   // Mod start
  mend:i = midictrl:i(56, 0, 50)                    // Mod end
  mdur:i = midictrl:i(52, 0, 2)                     // Mod duration
  ipan:i = rnd(1)                                   // Random panning
  mdpth:k = midictrl:k(21, 0, 1)                    // Mod depth

  // Ramp from the start rate to the end rate
  mrate:k = linseg:k(mstrt, mdur, mend, mdur, mend)

  amod:k = oscil:k(mdpth, mrate, 1)                 // Amplitude modulation oscillator
  kfmod:k = oscil:k(mdpth, mrate, 1)                // Frequency modulation oscillator

  aout:a = oscil:a(1 - amod, (1 + kfmod) * fqc, 1)  // Birdcall sound

  outs (aout * kamp * sqrt(ipan)) / 32768, (aout * kamp * sqrt(1 - ipan)) / 32768 // Output

endin
</CsInstruments>
<CsScore>
// Real Time Midi Controlled Csound
// Tested with Maldonado's Csound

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
