<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-trumpet-keys-modern.csd: Trumpet with Human Errors
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 129, 9, .35, 1, 0)
Tab3@global:i = ftgen(3, 0, 129, 9, .4, 1, 0)
Tab4@global:i = ftgen(4, 0, 129, 9, .25, 1, 0)
Tab5@global:i = ftgen(5, 0, 129, 9, .3875, 1.4142, 0)

instr 1
  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc / 2, 0, 0.2, 0.01)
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
  vfac:k = tablei:k(kphs, 4, 1)
  vibgate:k = vfac * vibwth
  kport:k = envlpx:k(portdev, portatt, 1, portdec, 5, 1, 0.01)
  krand:k = randi:k(randev, freqrand, -1)
  osc:k = oscil:k(vibgate, vibrate, 1)
  vib:k = (krand + 1) * (osc + 1) * (kport + 1)

  gatemod:k = envlpx:k(imax * note, modatt, 1, moddec, 3, 1.2, 0.01, 0.2)
  gatefd:k = envlpx:k(ampfac, fundatt, 1, funddec, 2, 1, 0.01)
  gatefrm:k = envlpx:k(afrmfac, frmatt, 1, frmdec, 2, 1, 0.01)
  mod:a = oscili:a(gatemod, note * vib, 1)
  fund:a = oscili:a(gatefd, note * vib + mod, 1)
  frm:a = oscili:a(gatefrm, (int(1500 / note + 0.5) * note) * vib + mod * ratio, 1)
  outall ((fund + frm) * 0.458) * gate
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
