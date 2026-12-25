<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-gen-34-modern.csd: Three Partials from GEN34
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gPartials@global:i = ftgen(1, 0, -6, -2, 1, 1, 0, 2, 0.5, 0)
gMix@global:i = ftgen(2, 0, 262144, -34, 1, gPartials, 1)

instr 1
  sig:a = poscil:a(0.5, 400, gMix)
  outs sig, sig
endin
</CsInstruments>
<CsScore>
i 1 0 2
</CsScore>
</CsoundSynthesizer>
