<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-mass-spring-opcode-modern.csd: One Mass, One Spring
// Victor Lazzarini and others. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode Masspring(ad:a, ik:i, idp:i, ims:i):a
  setksmps 1
  av:a init 0
  ax:a init 0
  ih:i = 1 / sr
  ac:a = -(ik * ax + ad) / ims
  av = idp * av + ac * ih
  ax = ax + av * ih
  xout ax
endop
instr 1999  // the end
  event_i "e", 0, 30
endin

instr 1
  sig:a = p4
  ifr:i = p5
  idp:i = p6
  ik:i = 1.9
  im:i = ik * (1 / (2 * 3.1415927 * ifr))^2
  ams:a = Masspring(sig, ik, idp, im)
  outall dcblock(ams)
  sig = 0
endin

schedule(1, 0, 5, 0dbfs / 2, 440, 0.9999)
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
