<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smd-spectral-delay-bands-modern.csd: Eleven Bands, Eleven Echoes
// Victor Lazzarini. From The Csound Catalog: Spectral Music Design, by Victor Lazzarini. Modern (Csound 7) style.
// From the book Spectral Music Design by Victor Lazzarini (Oxford University Press): https://find.library.upenn.edu/catalog/9978022934003681

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1999  // the end
  event_i "e", 0, 45
endin

instr 1
  SFile:S = "fox.wav"
  sig:a = diskin:a(SFile, 1, 0, 1)
  fs1:f = pvsanal(sig, 2048, 256, 2048, 1)
  gih@global:i, gkt@global:k pvsbuffer fs1, filelen(SFile)
endin

instr 2
  kmin:k = p5
  kmax:k = p6
  del:k = p4 + randi:k(p4, p7)
  fsig:f = pvsbufread(gkt * del, gih, kmin, kmax)
  outall pvsynth(fsig) * 0.8 * linenr:k(1, 0.05, 0.3, 0.01)
endin

dur:i = 24
schedule(1, 0, dur)
imin:i = 400
imax:i = 800
cnt:i = 0
while cnt < 11 do
ntv:i = 2^(cnt / 2)
schedule(2, 0, dur, 1 / (cnt + 1), imin * ntv, imax * ntv, 2 / (cnt + 1))
cnt += 1
od
</CsInstruments>
<CsScore>
i 1999 0 45  // stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
