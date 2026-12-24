<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-sndloop-modern.csd: Loop What You Hear
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  itrig:i = p4
  sig:a = diskin2:a("drumsMlp.wav", 1, 0, 1)           // get the signal in, loop it
  ktrig:k = line:k(0, itrig, 1)                        // when to trigger signal = p4
  kpitch:k = line:k(1.2, p3, 0.5)                      // vary pitch of recorded signal
  aout:a, rec:k sndloop sig, kpitch, ktrig, 0.4, 0.05  // rec starts at p4 sec, for .4 secs and 0.05 crossfade
  outs aout, aout

endin
</CsInstruments>
<CsScore>
i 1 0 5  .5  // trigger in seconds (=p4)
i 1 + 5  .8
i 1 + 10 1.2

e
</CsScore>
</CsoundSynthesizer>
