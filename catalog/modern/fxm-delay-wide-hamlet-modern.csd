<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-delay-wide-hamlet-modern.csd: Mono to Wide Stereo
// Pete Goodeve. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSfname@global:S = "sp_hamlet.aif"

instr 1
  a1:a = diskin:a(gSfname)
  delt:a = a(10)
  amt:k = 0.3
  del:a = vdelayx(a1, delt * 0.001, 0.1, 4)
  aL:a = a1 + (del * amt)
  aR:a = a1 - (del * amt)
  outs aL, aR
endin

instr 2
  a1:a = diskin:a(gSfname)
  outs a1, a1
endin
</CsInstruments>
<CsScore>
i 1 0  9
i 2 10 9
</CsScore>
</CsoundSynthesizer>
