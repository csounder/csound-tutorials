<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// list-schedwhen-modern.csd: Instruments that Start Instruments
// The Csound mailing list. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1
  // start I13 after .5 sec (not)
  schedule 13, 0.5, 2.33, 550, 0
endin

instr 2
  // start I3 after 1 sec
  // since this doesn't work, it starts after 4.0 instead of 5.0 secs
  // it should be turned off after 2.33 secs, but hangs until next score event
  schedwhen 1, 13, 1, 2.33, 440
endin

instr 13
  // itime is actual start time, p2 is the intended,
  // and p4=p3, p5=p4 if started by schedwhen
  time:i = times:i()
  print time, p2, p3, p4, p5

  // since p4 won't always be correct, we set a start pitch here
  kpitch:k = line:k(440, p3, p4)
  // now we're naughty to rub in the point: this linseg continues beyond p3
  // but the error shows even if you remove the last ", .5, 20000" args
  amp:k = linseg:k(0.763, p3 - 0.1, 0.763, 0.1, 0, 0.5, 0.61)
  ar:a = oscili:a(amp, kpitch, 1)
  outall ar
endin
</CsInstruments>
<CsScore>
i 1 0 3.5
i 2 4 6
f 0 10

e
</CsScore>
</CsoundSynthesizer>
