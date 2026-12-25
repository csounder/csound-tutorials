<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-chowning-trumpet-modern.csd: Chowning's Trumpet as an Opcode
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

opcode CHOWTrumpet(amp:k, note:k, func:i):a

  gtemp2@global:i = ftgen(0, 0, 129, 9, 0.35, 1, 0)
  gtemp3@global:i = ftgen(0, 0, 129, 9, 0.4, 1, 0)
  gtemp4@global:i = ftgen(0, 0, 129, 9, 0.25, 1, 0)
  gtemp5@global:i = ftgen(0, 0, 129, 9, 0.3875, 1.4142, 0)

  gate:k = linenr:k(amp / 2, 0, 0.2, 0.01)
  randev:i = 0.007
  freqrand:i = 125
  vibatt:i = 0.6
  vibdec:i = 0.2
  vibwth:i = 0.007
  vibrate:i = 7
  portdev:i = 0.03
  portatt:i = 0.06
  portdec:i = 0.01
  ampfac:i = 0.833
  afrmfac:i = 1 - ampfac
  imax:i = 2.66
  ratio:i = 1.8 / imax
  fundatt:i = 0.03
  funddec:i = 0.15
  frmatt:i = 0.03
  frmdec:i = 0.3
  modatt:i = 0.03
  moddec:i = 0.01

  kphs:k = linen:k(vibwth, vibatt, 1, vibdec)
  vfac:k = table:k(kphs, gtemp4, func)
  vibgate:k = vfac * vibwth
  kport:k = envlpx:k(portdev, portatt, 1, portdec, gtemp5, 1, 0.01)
  krand:k = randi:k(randev, freqrand, -1)
  osc:k = oscil:k(vibgate, vibrate, func)
  vib:k = (krand + 1) * (osc + 1) * (kport + 1)

  gatemod:k = envlpx:k(imax * note, modatt, 1, moddec, gtemp3, 1.2, 0.01, 0.2)
  gatefd:k = envlpx:k(ampfac, fundatt, 1, funddec, gtemp2, 1, 0.01)
  gatefrm:k = envlpx:k(afrmfac, frmatt, 1, frmdec, gtemp2, 1, 0.01)
  mod:a = oscil:a(gatemod, note * vib, func)
  fund:a = oscil:a(gatefd, note * vib + mod, func)
  frm:a = oscil:a(gatefrm, (int(1500 / note + 0.5) * note) * vib + mod * ratio, func)
  xout fund + frm * gate
endop

instr 1

  iampmidi:i = 10000 * p5 / 127
  freq:i = cpsmidinn(p4)

  a1:a = CHOWTrumpet(iampmidi, freq, 1)

  outs a1 / 2521, a1 / 2521

endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
