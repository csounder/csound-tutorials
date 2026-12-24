<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-grain-delay-modern.csd: Grain Delay with Partikkel
// Øyvind Brandtsegg. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// empty table, live audio input buffer used for granulation
gTablen@global:i = 131072
gLive@global:i = ftgen(0, 0, gTablen, 2, 0)

// sigmoid rise/decay shape for fof2, half cycle from bottom to top
gSigRise@global:i = ftgen(0, 0, 8192, 19, 0.5, 1, 270, 1)

// test sound
gSample@global:i = ftgen(0, 0, 0, 1, "fox.wav", 0, 0, 0)

instr 1
  // test sound, replace with live input
  a1:a loscil 1, 1, gSample, 1
  outch 1, a1
  chnmix a1, "liveAudio"
endin

instr 2
  // write live input to buffer (table)
  a1:a = chnget:a("liveAudio")
  gstart@global:k = tablewa(gLive, a1, 0)
  if gstart < gTablen goto end
  gstart = 0
end:
  a0:a = a(0)
  chnset a0, "liveAudio"
endin

instr 3
  // delay parameters
  DelTim:k = 0.5                                          // delay time in seconds (max 2.8 seconds)
  Feed:k = 0.8
  // delay time random dev
  Tmod:k = 0.2
  Tmod = rnd31:k(Tmod, 1)
  DelTim = DelTim + Tmod
  // delay pitch random dev
  kFmod:k = linseg:k(0, 1, 0, 1, 0.1, 2, 0, 1, 0)
  kFmod = rnd31:k(kFmod, 1)
  // grain delay processing
  amp:k = ampdbfs(-8)
  fund:k = 25                                             // grain rate
  form:k = (1 + kFmod) * (sr / gTablen)                   // grain pitch transposition
  oct:k = 0
  band:k = 0
  dur:k = 2.5 / fund                                      // duration relative to grain rate
  ris:k = 0.5 * dur
  dec:k = 0.5 * dur
  kphs:k = (gstart / gTablen) - (DelTim / (gTablen / sr)) // grain phase
  gliss:k = 0
  a1:a = fof2(1, fund, form, oct, band, ris, dur, dec, 100, gLive, gSigRise, 86400, kphs, gliss)
  outch 2, a1 * amp
  chnset a1 * Feed, "liveAudio"
endin
</CsInstruments>
<CsScore>
i 1 0 20
i 2 0 20
i 3 0 20
</CsScore>
</CsoundSynthesizer>
