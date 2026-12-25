<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-wide-square-pad-modern.csd: Wide Square Pad
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0

gwavea@global:i = vco2init(1, 256)  // the waves for vco2ft: sawtooth, triangle and square
gwaveb@global:i = vco2init(16, gwavea)
gwavec@global:i = vco2init(8, gwaveb)

opcode padoscilst, aa, kkkij
  amp:k, cps:k, width:k, wave:i, ovrlap0:i xin
  ovrlap:i = ovrlap0
  // aL, aR padoscil kamp, kcps, kwidth(0 - 1), iwave(0-4,-5)

  ovrlap = (ovrlap == -1 ? 45 : ovrlap)

  // FM depth in Hz
  fmd1:k = expcurve(width, 15) * 0.25 * cps
  fnum:k = vco2ft(cps, wave)

  // ares oscbnk   kcps, kamd, kfmd, kpmd, iovrlap, iseed, kl1minf, kl1maxf, kl2minf, kl2maxf, ilfomode, keqminf, keqmaxf, keqminl, keqmaxl, keqminq, keqmaxq, ieqmode, kfn [, il1fn] [, il2fn] [, ieqffn] [, ieqlfn] [, ieqqfn] [, itabl] [, ioutfn]
  a1:a = oscbnk(cps, 1.0, fmd1, 0, 45, rnd:i(100), 0.1, 6.7, 0.15, 0.8, 132, 0.1, 0.3, 0, 0, 0, 0, -1, fnum, -1, -1)
  a2:a = oscbnk(cps, 1.0, fmd1, 0, 45, rnd:i(100), 0.1, 6.7, 0.17, 0.8, 132, 0.1, 0.3, 0, 0, 0, 0, -1, fnum, -1, -1)

  if (wave == 0) then
  wvscale:i = 0.08
  elseif (wave == 1) then
  wvscale = 0.17
  elseif (wave == 2) then
  wvscale = 0.0051
  elseif (wave == 3) then
  wvscale = 0.05
  else
  wvscale = 0.1
  endif

  outL:a = a1 * wvscale * amp
  outR:a = a2 * wvscale * amp

  xout outL, outR

endop

instr 1
  icps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4
  width:k init 0.4                  // Width, 0 to 1
  send:k init 0.15                  // Reverb, 0 to 1
  env:k = linen:k(amp, 0.25, p3, 0.4)
  kcps:k init icps
  aL:a, aR:a padoscilst env, kcps, width, 3
  outs aL, aR
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99                            // a hall for all the notes
  aL:a, aR:a reverbsc grvL, grvR, 0.8, 9000
  outs aL, aR
  clear grvL, grvR
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0 4    48 90
i 1  0 4    60 75
i 1  0 2    64 85
i 1  0 4    67 80
i 1  2 2    65 100
i 1  4 4    43 90
i 1  4 2    59 75
i 1  4 4    62 85
i 1  4 4    67 80
i 1  6 2    60 100
i 1  8 5    48 90
i 1  8 5    60 75
i 1  8 5    64 85
i 1  8 5    72 80
i 99 0 15.5
e
</CsScore>
</CsoundSynthesizer>
