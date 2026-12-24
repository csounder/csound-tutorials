<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-firsttest-modern.csd: Simple Pluck Working?
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 10, 2)
Tab3@global:i = ftgen(3, 0, 1024, 10, 3)
Tab4@global:i = ftgen(4, 0, 1024, 10, 4)

// simple pluck working ?
instr 1
  icps:i = p4
  kcps:k = icps
  aout:a = pluck(0.458, kcps, icps, 0, 1)
  outs aout, aout
endin
</CsInstruments>
<CsScore>
// simpletest.sco
// just draw a bunch of gen 10s and pluck for ten seconds
i 1 0 10 100
</CsScore>
</CsoundSynthesizer>
