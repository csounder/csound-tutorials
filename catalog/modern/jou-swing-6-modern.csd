<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-swing-6-modern.csd: Swing with Arrays
// Jim Hearon. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

gipch@global:i[] = fillarray:i(8.05, 9.02, 8.10, 9.00, 8.08, 8.07, 8.08, 8.10, 8.11, 9.02, 9.01, 9.00, 8.10, 8.09, 8.07, 8.09, 8.10, 9.00, 9.01)
gidurs@global:i[] = fillarray:i(0.35, 0.65, 0.35, 0.65, 0.35, 0.65, 0.35, 0.65, 2.35, 0.65, 0.35, 0.65, 0.35, 0.65, 1.0, 0.35, 0.65, 2.0, 2.0)
giamp@global:i[] = fillarray:i(0.35, 0.65, 0.35, 0.65, 0.35, 0.65, 0.35, 0.65, 1.0, 0.65, 0.35, 0.65, 0.35, 0.65, 1.0, 0.35, 0.65, 1.0, 1.0)

i1:i = lenarray:i(gipch)
iscale:i = 0.425  // tempo scale
cnt:i = 0
istart:i = 0
dur:i = 0
pch:i = 0
amp:i = 0

until cnt > 18 do
// istart = gistart[icnt%i1]
dur = gidurs[cnt % i1]
pch = gipch[cnt % i1]
amp = giamp[cnt % i1]
schedule 1, istart * iscale, dur * iscale, amp, pch
istart = istart + dur
cnt += 1
od
instr 1999        // the end
  event_i "e", 0, 30
endin

instr 1
  sig:a = oscili:a(p4, cpspch(p5))
  outs sig * 0.85, sig * 0.85
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
