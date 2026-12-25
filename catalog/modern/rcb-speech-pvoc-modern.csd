<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-speech-pvoc-modern.csd: A Voice in Five Slow Seconds
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2801
  freqscale:i = 1
  specwp:i = 0
  time:k = line:k(0, p3, 1)
  apv:a = pvoc(time, 1, "hamlet.pvc", specwp)
  outall apv * 2.4
endin
</CsInstruments>
<CsScore>
i 2801 0 5
</CsScore>
</CsoundSynthesizer>
