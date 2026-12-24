<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-reverse-live-modern.csd: Backward While You Speak
// Victor Lazzarini. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 7, 0, 32768, 0)
Tab2@global:i = ftgen(2, 0, 1024, 9, 0.5, 1, 0)

instr 1
  sig1:a = diskin2:a("fox.wav", 1, 0, 1)   // the live input
  awp:a = phasor:a(sr / ftlen(1))          // just a sample counter
  tablew sig1 / 5, awp, 1, 1               // write to the table

  atb:a = tablei:a(1 - awp, 1, 1, 0, 1)    // read in reverse
  aen:a = tablei:a(awp * 2, 2, 1, 0, 1)    // windowing/enveloping

  tb2:a = tablei:a(1 - awp, 1, 1, 0.5, 1)  // this is a second tap
  en2:a = tablei:a(awp * 2, 2, 1, 0.5, 1)  // used in crossfading
  outall (atb * aen + tb2 * en2) * 4.3
endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
