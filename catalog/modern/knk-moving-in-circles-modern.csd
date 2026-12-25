<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-moving-in-circles-modern.csd: Sound Moving in Circles
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// arate calculation for dbamp
// used in movest
opcode dbamp2(val:a):a
  xout log(abs(val)) / 0.11512925
endop

// stereo pan + distance + doppler
// adist (source distance) and imicsep (microphone separation) in meters.
// aang in degrees (0 - 360)
opcode movest(src:a, dist:a, ang:a, micsep:i):(a, a)
  michalf:i = micsep * 0.5

  srcL:a = src
  srcR:a = src

  distL:a = sqrt(pow(michalf, 2) + pow(dist, 2) - 2 * michalf * dist * cos((ang + 90) * (3.1415927 / 180)))
  distR:a = sqrt(pow(michalf, 2) + pow(dist, 2) - 2 * michalf * dist * cos((180 - (ang + 90)) * (3.1415927 / 180)))
  distL = limit(distL, 0.18, 100)
  distR = limit(distR, 0.18, 100)
  delL:a = 0.008 * distL
  delR:a = 0.008 * distR

  delwing1:a = vdelayx(srcL, abs(delL), 0.8, 64)
  delwing2:a = vdelayx(srcR, abs(delR), 0.8, 64)

  flysigL:a = tone(delwing1, (19000 / (distL * distL * distL) + 1000), 1)
  flysigR:a = tone(delwing2, (19000 / (distR * distR * distR) + 1000), 1)

  distampL:a = ampdbfs(dbamp2(sqrt(1 / (distL^2))))
  distampR:a = ampdbfs(dbamp2(sqrt(1 / (distR^2))))

  left:a = flysigL * distampL
  right:a = flysigR * distampR
  xout left, right
endop

// convenience wrappers
opcode movest(src:a, idist:i, iang:i, micsep:i):(a, a)
  adist:a = a(idist)
  aang:a = a(iang)
  left:a, right:a movest src, adist, aang, micsep
  xout left, right
endop

opcode movest(src:a, idist:i, ang:a, micsep:i):(a, a)
  adist:a = a(idist)
  left:a, right:a movest src, adist, ang, micsep
  xout left, right
endop

opcode movest(src:a, dist:a, iang:i, micsep:i):(a, a)
  aang:a = a(iang)
  left:a, right:a movest src, dist, aang, micsep
  xout left, right
endop

instr 1
  turn:k init 0.15  // Turns per second, -1 to 1
  far:k init 2      // Distance, 0 to 2.2
  ain:a = diskin2:a("drumloop.aif", 1, 0, 1)
  ang:a = phasor:a(turn)
  dist:a = 2.5 + oscili:a(far, turn * 1.7)
  aL:a, aR:a movest ain * 0.6, dist, ang * 360, 0.3
  outs aL * 0.87, aR * 0.87
endin
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
